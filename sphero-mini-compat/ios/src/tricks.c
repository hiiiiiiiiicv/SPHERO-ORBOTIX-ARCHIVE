/*
 * Tricks: the original Sphero ran macros (short byte programs) and orbBasic
 * programs inside its firmware. The Mini can't, so they run here, on the
 * phone, and every step that touches the ball goes through the host_*
 * functions in vsphero.c, which turn it into Mini commands.
 *
 * Port of MacroRunner.java and OrbBasic.java from the Android patch, with
 * the same behaviour. One trick runs at a time, on its own thread. Starting
 * or stopping a trick bumps trick_gen; a running trick checks it between
 * steps (and during waits) and ends itself when it has changed.
 */
#include "mini.h"

static volatile int trick_gen;
static volatile int macro_gen = -1;
static volatile int basic_gen = -1;
static int trick_count;

static int gen_now(void) {
    return __atomic_load_n(&trick_gen, __ATOMIC_SEQ_CST);
}

static bool alive(int gen) {
    return gen == gen_now();
}

/* Waits ms milliseconds; false if the trick was stopped meanwhile. */
static bool nap(int gen, long ms) {
    long end = now_ms() + (ms > 0 ? ms : 0);
    while (alive(gen)) {
        long left = end - now_ms();
        if (left <= 0) {
            return true;
        }
        usleep((unsigned)((left > 10 ? 10 : left) * 1000));
    }
    return false;
}

void trick_stop_all(void) {
    __atomic_add_fetch(&trick_gen, 1, __ATOMIC_SEQ_CST);
}

bool trick_macro_running(void) {
    return macro_gen == gen_now();
}

void trick_stop_macro(void) {
    if (trick_macro_running()) trick_stop_all();
}

void trick_stop_basic(void) {
    if (basic_gen == gen_now()) trick_stop_all();
}

static bool start_thread(void *(*fn)(void *), void *ctx) {
    pthread_t t;
    if (pthread_create(&t, NULL, fn, ctx) != 0) {
        mlog("could not start a trick thread");
        return false;
    }
    pthread_detach(t);
    return true;
}

/* ================================================================ */
/* macros                                                           */
/* ================================================================ */

/* Loops made only of zero-delay steps are slowed to at most this many steps per 20 ms. */
#define MAX_STEPS_PER_20MS 5
#define MAX_LOOP_DEPTH 16

typedef struct {
    int gen, num, flags, len;
    macro_params *params;
    uint8_t m[];
} macro_ctx;

static int mu8(const macro_ctx *c, int i) {
    return i >= 0 && i < c->len ? c->m[i] : 0;
}

static int mu16(const macro_ctx *c, int i) {
    return (mu8(c, i) << 8) | mu8(c, i + 1);
}

static int wrap360(int h) {
    return ((h % 360) + 360) % 360;
}

static int op_length(const macro_ctx *c, int op, int pc) {
    switch (op) {
    case 0x00: case 0x1f: return 1;
    case 0x0c: case 0x0d: case 0x0f: case 0x10: case 0x13: case 0x15: case 0x1e: return 2;
    case 0x01: case 0x02: case 0x03: case 0x09: case 0x0b: case 0x0e: case 0x11: case 0x12:
    case 0x19: case 0x21: case 0x22: case 0x25: return 3;
    case 0x04: case 0x06: case 0x08: return 4;
    case 0x05: case 0x07: case 0x1a: return 5;
    case 0x0a: case 0x14: case 0x1d: return 6;
    case 0x20: return pc + 2 < c->len ? 3 + mu16(c, pc + 1) : -1;
    default: return -1;
    }
}

/* Position just after the loop end matching the loop that starts at pc. */
static int skip_loop(const macro_ctx *c, int pc) {
    int depth = 1;
    while (pc < c->len) {
        int op = mu8(c, pc);
        int len = op_length(c, op, pc);
        if (len <= 0) {
            return c->len;
        }
        if (op == 0x1e) {
            depth++;
        } else if (op == 0x1f && --depth == 0) {
            return pc + 1;
        }
        pc += len;
    }
    return c->len;
}

static bool fade(int gen, int r, int g, int b, int time_ms) {
    int r0 = host_red(), g0 = host_green(), b0 = host_blue();
    int steps = time_ms / 40;
    if (steps < 1) steps = 1;
    int step_ms = time_ms / steps;
    if (step_ms < 1) step_ms = 1;
    for (int i = 1; i <= steps; i++) {
        if (!alive(gen)) return false;
        host_rgb(r0 + (r - r0) * i / steps, g0 + (g - g0) * i / steps, b0 + (b - b0) * i / steps);
        if (!nap(gen, step_ms)) return false;
    }
    return true;
}

static bool rotate(int gen, int angle, int time_ms) {
    int start = host_heading();
    int speed = host_speed();
    int a = angle < 0 ? -angle : angle;
    int steps = a / 10 + 1;
    if (time_ms / 40 < steps) steps = time_ms / 40;
    if (steps < 1) steps = 1;
    int step_ms = time_ms / steps;
    if (step_ms < 1) step_ms = 1;
    for (int i = 1; i <= steps; i++) {
        if (!alive(gen)) return false;
        host_roll(speed, wrap360(start + angle * i / steps));
        if (!nap(gen, step_ms)) return false;
    }
    return true;
}

static bool wait_until_stopped(int gen, int timeout_ms) {
    long end = now_ms() + timeout_ms;
    if (!nap(gen, 150)) return false; /* let a stop command take effect before looking */
    while (alive(gen) && now_ms() < end) {
        if (host_measured_speed_cms() < 5) {
            return true;
        }
        if (!nap(gen, 50)) return false;
    }
    return alive(gen);
}

/* Returns false when the macro ends (end, unknown command, or stopped). */
static bool macro_play(macro_ctx *c) {
    int gen = c->gen;
    macro_params *P = c->params;
    int loop_pc[MAX_LOOP_DEPTH], loop_left[MAX_LOOP_DEPTH];
    int depth = 0;
    int pc = 0;
    long window = now_ms();
    int steps = 0;
#define PAUSE(ms) do { if (!nap(gen, (ms))) return false; } while (0)
    while (alive(gen) && pc < c->len) {
        if (++steps > MAX_STEPS_PER_20MS) {
            long t = now_ms();
            if (t - window < 20) PAUSE(20 - (t - window));
            window = now_ms();
            steps = 0;
        }
        int op = mu8(c, pc);
        switch (op) {
        case 0x00: /* end */
            return true;
        case 0x01: P->sd1 = mu16(c, pc + 1); pc += 3; break;
        case 0x02: P->sd2 = mu16(c, pc + 1); pc += 3; break;
        case 0x03: /* stabilisation [flag, PCD] */
            host_stabilization(mu8(c, pc + 1) != 0);
            PAUSE(mu8(c, pc + 2));
            pc += 3;
            break;
        case 0x04: /* set heading [heading, PCD]: turn to face it */
            host_roll(host_speed(), mu16(c, pc + 1) % 360);
            PAUSE(mu8(c, pc + 3));
            pc += 4;
            break;
        case 0x05: /* roll [speed, heading, PCD] */
            host_roll(mu8(c, pc + 1), mu16(c, pc + 2) % 360);
            PAUSE(mu8(c, pc + 4));
            pc += 5;
            break;
        case 0x06: /* roll, then wait SD1 */
            host_roll(mu8(c, pc + 1), mu16(c, pc + 2) % 360);
            PAUSE(P->sd1);
            pc += 4;
            break;
        case 0x07: /* colour [r, g, b, PCD] */
            host_rgb(mu8(c, pc + 1), mu8(c, pc + 2), mu8(c, pc + 3));
            PAUSE(mu8(c, pc + 4));
            pc += 5;
            break;
        case 0x08: /* colour, then wait SD2 */
            host_rgb(mu8(c, pc + 1), mu8(c, pc + 2), mu8(c, pc + 3));
            PAUSE(P->sd2);
            pc += 4;
            break;
        case 0x09: /* back light [value, PCD] */
            host_back_led(mu8(c, pc + 1));
            PAUSE(mu8(c, pc + 2));
            pc += 3;
            break;
        case 0x0a: /* raw motors [lmode, lspeed, rmode, rspeed, PCD] */
            host_raw(mu8(c, pc + 1), mu8(c, pc + 2), mu8(c, pc + 3), mu8(c, pc + 4));
            PAUSE(mu8(c, pc + 5));
            pc += 6;
            break;
        case 0x0b: /* delay [ms] */
            PAUSE(mu16(c, pc + 1));
            pc += 3;
            break;
        case 0x0c: { /* goto [macro id]: 255 = start of this (temporary) macro again */
            int target = mu8(c, pc + 1);
            if (target != 0xff) {
                mlog("macro goto %d not supported; ending", target);
                return true;
            }
            depth = 0;
            pc = 0;
            PAUSE(1);
            break;
        }
        case 0x0d: /* gosub [macro id]: only the temporary macro exists here */
            mlog("macro gosub %d skipped", mu8(c, pc + 1));
            pc += 2;
            break;
        case 0x0e: /* sleep: never put the Mini to sleep from a trick */
            mlog("macro sleep command skipped");
            pc += 3;
            break;
        case 0x0f: P->spd1 = mu8(c, pc + 1); pc += 2; break;
        case 0x10: P->spd2 = mu8(c, pc + 1); pc += 2; break;
        case 0x11: /* roll at SPD1, wait SD1 [heading] */
            host_roll(P->spd1, mu16(c, pc + 1) % 360);
            PAUSE(P->sd1);
            pc += 3;
            break;
        case 0x12: /* roll at SPD2, wait SD1 [heading] */
            host_roll(P->spd2, mu16(c, pc + 1) % 360);
            PAUSE(P->sd1);
            pc += 3;
            break;
        case 0x13: /* rotation rate: not available on the Mini */
            pc += 2;
            break;
        case 0x14: /* fade to colour [r, g, b, time ms] */
            if (!fade(gen, mu8(c, pc + 1), mu8(c, pc + 2), mu8(c, pc + 3), mu16(c, pc + 4))) return false;
            pc += 6;
            break;
        case 0x15: /* emit marker: nothing in the game listens */
            pc += 2;
            break;
        case 0x19: /* wait until stopped [timeout ms] */
            if (!wait_until_stopped(gen, mu16(c, pc + 1))) return false;
            pc += 3;
            break;
        case 0x1a: /* rotate by angle over time [angle (signed), time ms] */
            if (!rotate(gen, (int16_t)mu16(c, pc + 1), mu16(c, pc + 3))) return false;
            pc += 5;
            break;
        case 0x1d: /* roll with long delay [speed, heading, delay ms] */
            host_roll(mu8(c, pc + 1), mu16(c, pc + 2) % 360);
            PAUSE(mu16(c, pc + 4));
            pc += 6;
            break;
        case 0x1e: { /* loop start [count] (0 = the system loop count) */
            int count = mu8(c, pc + 1);
            if (count == 0) count = P->loop_count;
            pc += 2;
            if (count <= 0) {
                pc = skip_loop(c, pc);
            } else if (depth < MAX_LOOP_DEPTH) {
                loop_pc[depth] = pc;
                loop_left[depth] = count;
                depth++;
            } else {
                mlog("macro loops nested too deep; ending");
                return true;
            }
            break;
        }
        case 0x1f: /* loop end */
            pc += 1;
            if (depth > 0) {
                if (--loop_left[depth - 1] > 0) {
                    pc = loop_pc[depth - 1];
                } else {
                    depth--;
                }
            }
            break;
        case 0x20: /* comment [length (2), text] */
            pc += 3 + mu16(c, pc + 1);
            break;
        case 0x21: /* rotate by angle over SD1 */
            if (!rotate(gen, (int16_t)mu16(c, pc + 1), P->sd1)) return false;
            pc += 3;
            break;
        case 0x22: /* rotate by angle over SD2 */
            if (!rotate(gen, (int16_t)mu16(c, pc + 1), P->sd2)) return false;
            pc += 3;
            break;
        case 0x25: /* set speed, keep heading [speed, PCD] */
            host_roll(mu8(c, pc + 1), host_heading());
            PAUSE(mu8(c, pc + 2));
            pc += 3;
            break;
        default:
            mlog("macro #%d: unknown command 0x%x at byte %d; ending", c->num, op, pc);
            return true;
        }
    }
#undef PAUSE
    return alive(gen);
}

static void *macro_thread(void *arg) {
    macro_ctx *c = (macro_ctx *)arg;
    mlog("macro #%d started (%d bytes, flags %x)", c->num, c->len, c->flags);
    bool finished = macro_play(c);
    if (finished && alive(c->gen)) {
        mlog("macro #%d finished", c->num);
        /* flag 0x0100 ("motor control"): stop the motors when the macro ends */
        if (c->flags & 0x0100) {
            host_roll(0, host_heading());
        }
    } else {
        mlog("macro #%d stopped", c->num);
    }
    if (macro_gen == c->gen) {
        macro_gen = -1;
    }
    free(c);
    return NULL;
}

void trick_run_macro(const uint8_t *body, int len, int flags, macro_params *params) {
    trick_stop_all();
    macro_ctx *c = (macro_ctx *)malloc(sizeof *c + (len > 0 ? len : 1));
    c->gen = gen_now();
    c->num = ++trick_count;
    c->flags = flags;
    c->len = len;
    c->params = params;
    if (len > 0) memcpy(c->m, body, len);
    macro_gen = c->gen;
    if (!start_thread(macro_thread, c)) {
        macro_gen = -1;
        free(c);
    }
}

/* ================================================================ */
/* orbBasic                                                         */
/* ================================================================ */

enum { SIG_NONE, SIG_JUMP, SIG_END, SIG_ERR, SIG_STOP };

typedef struct {
    int number;
    int ntok;
    char **tok;
} bline;

typedef struct {
    int var, limit, step, body;
} for_loop;

typedef struct {
    int gen, num, start_line;
    bline *lines;
    int nlines;
    int *data;
    int ndata, data_cap, data_pos;
    int vars[26];
    long timers[3];
    int gosub[72];
    int ngosub;
    for_loop fors[32];
    int nfor;
    int basflg;
    /* per statement */
    char **tk;
    int ntk, p, cur;
    int sig, jump_to;
    char err[120];
} basic;

static const int LEDC[8][3] = {
    {0, 0, 0}, {255, 0, 0}, {0, 255, 0}, {0, 0, 255},
    {255, 128, 0}, {255, 0, 255}, {255, 255, 255}, {255, 255, 0},
};

static bool is_digit(int c) { return c >= '0' && c <= '9'; }
static bool is_alpha(int c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z'); }
static bool is_space(int c) { return c == ' ' || c == '\t' || c == '\v' || c == '\f'; }
static int lower(int c) { return c >= 'A' && c <= 'Z' ? c - 'A' + 'a' : c; }

static int clamp255(int v) { return v < 0 ? 0 : (v > 255 ? 255 : v); }

static void berr(basic *b, const char *fmt, const char *arg) {
    if (b->sig == SIG_NONE || b->sig == SIG_JUMP) {
        b->sig = SIG_ERR;
        snprintf(b->err, sizeof b->err, fmt, arg ? arg : "");
    }
}

static char *dup_n(const char *s, int n) {
    char *o = (char *)malloc(n + 1);
    memcpy(o, s, n);
    o[n] = 0;
    return o;
}

/* ---- tokenizer ---- */

typedef struct {
    char **v;
    int n, cap;
} tok_list;

static void tl_add(tok_list *t, char *s) {
    if (t->n == t->cap) {
        t->cap = t->cap ? t->cap * 2 : 16;
        t->v = (char **)realloc(t->v, sizeof(char *) * t->cap);
    }
    t->v[t->n++] = s;
}

static void tokenize(const char *s, int n, tok_list *out) {
    int i = 0;
    while (i < n) {
        int c = (unsigned char)s[i];
        if (is_space(c)) {
            i++;
        } else if (is_digit(c)) {
            int j = i;
            while (j < n && is_digit((unsigned char)s[j])) j++;
            tl_add(out, dup_n(s + i, j - i));
            i = j;
        } else if (is_alpha(c)) {
            int j = i;
            while (j < n && (is_alpha((unsigned char)s[j]) || is_digit((unsigned char)s[j]))) j++;
            char *w = dup_n(s + i, j - i);
            for (char *q = w; *q; q++) *q = (char)lower((unsigned char)*q);
            tl_add(out, w);
            i = j;
            if (strcmp(w, "rem") == 0) {
                return; /* rest of the line is a comment */
            }
        } else if (c == '"') {
            int j = i + 1;
            while (j < n && s[j] != '"') j++;
            char *w = (char *)malloc(j - i + 1);
            w[0] = '"';
            memcpy(w + 1, s + i + 1, j - i - 1);
            w[j - i] = 0;
            tl_add(out, w);
            i = j < n ? j + 1 : n;
        } else if (c == '\'') {
            return; /* comment */
        } else if ((c == '<' || c == '>') && i + 1 < n && (s[i + 1] == '=' || (c == '<' && s[i + 1] == '>'))) {
            tl_add(out, dup_n(s + i, 2));
            i += 2;
        } else if (strchr("+-*/%()=<>,;:", c)) {
            tl_add(out, dup_n(s + i, 1));
            i++;
        } else {
            /* unknown character (e.g. binary data): kept, so the line errors if it is run */
            char w[3] = {'?', (char)c, 0};
            tl_add(out, dup_n(w, 2));
            i++;
        }
    }
}

/* ---- helpers on the current statement ---- */

static bool at(basic *b, const char *s) {
    return b->p < b->ntk && strcmp(b->tk[b->p], s) == 0;
}

static const char *take(basic *b) {
    if (b->p >= b->ntk) {
        berr(b, "unexpected end of line%s", NULL);
        return "";
    }
    return b->tk[b->p++];
}

static void expect(basic *b, const char *s) {
    const char *t = take(b);
    if (b->sig) return;
    if (strcmp(t, s) != 0) {
        char m[100];
        snprintf(m, sizeof m, "expected '%s' but found '%s'", s, t);
        berr(b, "%s", m);
    }
}

static bool is_var(const char *t) {
    return t[0] >= 'a' && t[0] <= 'z' && t[1] == 0;
}

static bool is_number(const char *t) {
    return is_digit((unsigned char)t[0]);
}

static int parse_int(basic *b, const char *t) {
    long long v = 0;
    for (const char *q = t; *q; q++) {
        v = v * 10 + (*q - '0');
        if (v > 2147483647LL) {
            berr(b, "number too big%s", NULL);
            return 0;
        }
    }
    return (int)v;
}

static int line_index(basic *b, int number) {
    int lo = 0, hi = b->nlines - 1;
    while (lo <= hi) {
        int mid = (lo + hi) / 2;
        if (b->lines[mid].number == number) return mid;
        if (b->lines[mid].number < number) lo = mid + 1;
        else hi = mid - 1;
    }
    char m[32];
    snprintf(m, sizeof m, "%d", number);
    berr(b, "no line %s", m);
    return -1;
}

static void jump(basic *b, int index) {
    if (b->sig || index < 0) return;
    b->sig = SIG_JUMP;
    b->jump_to = index;
}

static long timer_left(basic *b, int i) {
    long left = b->timers[i] - now_ms();
    return left > 0 ? left : 0;
}

static int read_system(basic *b, const char *n) {
    if (!strcmp(n, "redval")) return host_red();
    if (!strcmp(n, "grnval")) return host_green();
    if (!strcmp(n, "bluval")) return host_blue();
    if (!strcmp(n, "hdgval")) return host_heading();
    if (!strcmp(n, "spdval") || !strcmp(n, "speedval")) return host_speed();
    if (!strcmp(n, "speed")) return host_measured_speed_cms();
    if (!strcmp(n, "yaw")) return host_yaw();
    if (!strcmp(n, "pitch")) return host_pitch();
    if (!strcmp(n, "roll")) return host_roll_deg();
    if (!strcmp(n, "accelx")) return host_accel_mg(0);
    if (!strcmp(n, "accely")) return host_accel_mg(1);
    if (!strcmp(n, "accelz")) return host_accel_mg(2);
    if (!strcmp(n, "accelone")) return host_accel_one_mg();
    if (!strcmp(n, "xpos")) return host_pos_cm(0);
    if (!strcmp(n, "ypos")) return host_pos_cm(1);
    if (!strcmp(n, "ctrl")) return host_stabilized() ? 1 : 0;
    if (!strcmp(n, "timera")) return (int)timer_left(b, 0);
    if (!strcmp(n, "timerb")) return (int)timer_left(b, 1);
    if (!strcmp(n, "timerc")) return (int)timer_left(b, 2);
    if (!strcmp(n, "basflg")) return b->basflg;
    if (!strcmp(n, "vbatt")) return 390; /* 3.90 V */
    if (!strcmp(n, "sbatt")) return 2;   /* battery OK */
    if (!strcmp(n, "isconn")) return 1;
    if (!strcmp(n, "cmdroll") || !strcmp(n, "gyrox") || !strcmp(n, "gyroy") || !strcmp(n, "gyroz") ||
        !strcmp(n, "dshake"))
        return 0;
    berr(b, "unknown name '%s'", n);
    return 0;
}

static void write_system(basic *b, const char *n, int value) {
    if (!strcmp(n, "ctrl")) {
        host_stabilization(value != 0);
    } else if (!strcmp(n, "timera") || !strcmp(n, "timerb") || !strcmp(n, "timerc")) {
        b->timers[n[5] - 'a'] = now_ms() + (value > 0 ? value : 0);
    } else if (!strcmp(n, "basflg")) {
        b->basflg = value;
    } else {
        berr(b, "can't set '%s'", n);
    }
}

/* ---- expressions ---- */

static int expr(basic *b);

static int primary(basic *b) {
    const char *t = take(b);
    if (b->sig) return 0;
    if (!strcmp(t, "(")) {
        int v = expr(b);
        expect(b, ")");
        return v;
    }
    if (is_number(t)) return parse_int(b, t);
    if (is_var(t)) return b->vars[t[0] - 'a'];
    return read_system(b, t);
}

static int unary(basic *b) {
    if (b->sig) return 0;
    if (b->p >= b->ntk) {
        berr(b, "missing value%s", NULL);
        return 0;
    }
    const char *t = b->tk[b->p];
    if (!strcmp(t, "-")) { b->p++; return -unary(b); }
    if (!strcmp(t, "+")) { b->p++; return unary(b); }
    if (!strcmp(t, "not")) { b->p++; return unary(b) == 0 ? 1 : 0; }
    if (!strcmp(t, "rnd")) {
        b->p++;
        int n = unary(b);
        return n <= 0 ? 0 : 1 + (int)arc4random_uniform((uint32_t)n); /* 1..n */
    }
    if (!strcmp(t, "abs")) {
        b->p++;
        int v = unary(b);
        return v < 0 ? -v : v;
    }
    if (!strcmp(t, "sqrt")) {
        b->p++;
        int n = unary(b);
        return n <= 0 ? 0 : (int)sqrt((double)n);
    }
    return primary(b);
}

static int term(basic *b) {
    int v = unary(b);
    while (!b->sig && b->p < b->ntk) {
        const char *op = b->tk[b->p];
        if (!strcmp(op, "*")) {
            b->p++;
            v *= unary(b);
        } else if (!strcmp(op, "/") || !strcmp(op, "%")) {
            b->p++;
            int r = unary(b);
            if (b->sig) return 0;
            if (r == 0) {
                berr(b, "divide by zero%s", NULL);
                return 0;
            }
            v = op[0] == '/' ? v / r : v % r;
        } else {
            break;
        }
    }
    return v;
}

static int additive(basic *b) {
    int v = term(b);
    while (!b->sig && b->p < b->ntk) {
        const char *op = b->tk[b->p];
        if (!strcmp(op, "+")) {
            b->p++;
            v += term(b);
        } else if (!strcmp(op, "-")) {
            b->p++;
            v -= term(b);
        } else {
            break;
        }
    }
    return v;
}

static int compare(basic *b) {
    int v = additive(b);
    while (!b->sig && b->p < b->ntk) {
        const char *op = b->tk[b->p];
        int r;
        if (!strcmp(op, "=")) { b->p++; r = additive(b); v = v == r; }
        else if (!strcmp(op, "<>")) { b->p++; r = additive(b); v = v != r; }
        else if (!strcmp(op, "<")) { b->p++; r = additive(b); v = v < r; }
        else if (!strcmp(op, ">")) { b->p++; r = additive(b); v = v > r; }
        else if (!strcmp(op, "<=")) { b->p++; r = additive(b); v = v <= r; }
        else if (!strcmp(op, ">=")) { b->p++; r = additive(b); v = v >= r; }
        else break;
    }
    return v;
}

static int and_expr(basic *b) {
    int v = compare(b);
    while (!b->sig && at(b, "and")) {
        b->p++;
        int r = compare(b);
        v = (v != 0 && r != 0);
    }
    return v;
}

static int expr(basic *b) {
    int v = and_expr(b);
    while (!b->sig && at(b, "or")) {
        b->p++;
        int r = and_expr(b);
        v = (v != 0 || r != 0);
    }
    return b->sig ? 0 : v;
}

/* ---- statements ---- */

static void statement(basic *b);

static void comma(basic *b) {
    expect(b, ",");
}

static void assignment(basic *b) {
    const char *target = take(b);
    if (b->sig) return;
    expect(b, "=");
    int value = expr(b);
    if (b->sig) return;
    if (is_var(target)) {
        b->vars[target[0] - 'a'] = value;
    } else {
        write_system(b, target, value);
    }
}

/* After then/else: a bare line number means goto. */
static void branch(basic *b) {
    if (b->p < b->ntk && is_number(b->tk[b->p])) {
        int n = parse_int(b, b->tk[b->p]);
        if (b->sig) return;
        jump(b, line_index(b, n));
        return;
    }
    statement(b);
}

static void if_statement(basic *b) {
    int cond = expr(b);
    expect(b, "then");
    if (b->sig) return;
    if (cond != 0) {
        branch(b);
        if (!b->sig) b->p = b->ntk; /* skip an else branch on the same line */
        return;
    }
    int depth = 0;
    while (b->p < b->ntk) {
        const char *t = b->tk[b->p];
        if (!strcmp(t, "if")) {
            depth++;
        } else if (!strcmp(t, "else")) {
            if (depth == 0) {
                b->p++;
                branch(b);
                if (!b->sig) b->p = b->ntk;
                return;
            }
            depth--;
        }
        b->p++;
    }
}

static void do_gosub(basic *b, int line_no) {
    if (b->ngosub >= 64) {
        berr(b, "gosub nested too deep%s", NULL);
        return;
    }
    int target = line_index(b, line_no);
    if (b->sig) return;
    b->gosub[b->ngosub++] = b->cur + 1;
    jump(b, target);
}

static void on_statement(basic *b) {
    int k = expr(b);
    const char *kind = take(b);
    if (b->sig) return;
    bool is_goto = !strcmp(kind, "goto");
    if (!is_goto && strcmp(kind, "gosub") != 0) {
        berr(b, "expected goto or gosub%s", NULL);
        return;
    }
    int targets[32];
    int n = 0;
    targets[n++] = expr(b);
    while (!b->sig && at(b, ",")) {
        b->p++;
        int t = expr(b);
        if (n < 32) targets[n++] = t;
    }
    if (b->sig || k < 1 || k > n) {
        return; /* out of range: carry on with the next line */
    }
    if (is_goto) {
        jump(b, line_index(b, targets[k - 1]));
    } else {
        do_gosub(b, targets[k - 1]);
    }
}

static void for_statement(basic *b) {
    const char *v = take(b);
    if (b->sig) return;
    if (!is_var(v)) {
        berr(b, "bad for variable%s", NULL);
        return;
    }
    expect(b, "=");
    int from = expr(b);
    expect(b, "to");
    int to = expr(b);
    int step = 1;
    if (!b->sig && at(b, "step")) {
        b->p++;
        step = expr(b);
    }
    if (b->sig) return;
    int var = v[0] - 'a';
    b->vars[var] = from;
    /* drop any older loop on the same variable (re-entering a loop) */
    int w = 0;
    for (int i = 0; i < b->nfor; i++) {
        if (b->fors[i].var != var) b->fors[w++] = b->fors[i];
    }
    b->nfor = w;
    if (b->nfor >= 32) {
        berr(b, "for loops nested too deep%s", NULL);
        return;
    }
    for_loop f = {var, to, step, b->cur + 1};
    b->fors[b->nfor++] = f;
}

static void next_statement(basic *b) {
    int var = -1;
    if (b->p < b->ntk && is_var(b->tk[b->p])) {
        var = b->tk[b->p][0] - 'a';
        b->p++;
    }
    while (b->nfor > 0 && var >= 0 && b->fors[b->nfor - 1].var != var) {
        b->nfor--; /* leaving inner loops */
    }
    if (b->nfor == 0) {
        berr(b, "next without for%s", NULL);
        return;
    }
    for_loop *f = &b->fors[b->nfor - 1];
    b->vars[f->var] += f->step;
    bool more = f->step >= 0 ? b->vars[f->var] <= f->limit : b->vars[f->var] >= f->limit;
    if (more) {
        jump(b, f->body);
    } else {
        b->nfor--;
    }
}

static void print_statement(basic *b) {
    char out[256];
    int o = 0;
    out[0] = 0;
    while (!b->sig && b->p < b->ntk && !at(b, ":") && !at(b, "else")) {
        const char *t = b->tk[b->p];
        if (t[0] == '"') {
            o += snprintf(out + o, sizeof out - o, "%s", t + 1);
            b->p++;
        } else if (!strcmp(t, ",") || !strcmp(t, ";")) {
            b->p++;
        } else {
            int v = expr(b);
            if (b->sig) return;
            o += snprintf(out + o, sizeof out - o, "%d", v);
        }
        if (o >= (int)sizeof out) o = (int)sizeof out - 1;
    }
    if (!b->sig) host_print(out);
}

static void read_statement(basic *b) {
    do {
        const char *v = take(b);
        if (b->sig) return;
        if (!is_var(v)) {
            berr(b, "bad read variable%s", NULL);
            return;
        }
        if (b->data_pos >= b->ndata) {
            berr(b, "out of data%s", NULL);
            return;
        }
        b->vars[v[0] - 'a'] = b->data[b->data_pos++];
    } while (at(b, ",") && ++b->p > 0);
}

static void statement(basic *b) {
    if (b->sig || b->p >= b->ntk) return;
    const char *w = b->tk[b->p];
#define IS(s) (!strcmp(w, s))
    if (IS("let")) { b->p++; assignment(b); }
    else if (IS("if")) { b->p++; if_statement(b); }
    else if (IS("goto")) { b->p++; int n = expr(b); if (!b->sig) jump(b, line_index(b, n)); }
    else if (IS("gosub")) { b->p++; int n = expr(b); if (!b->sig) do_gosub(b, n); }
    else if (IS("return")) {
        b->p++;
        if (b->ngosub == 0) berr(b, "return without gosub%s", NULL);
        else jump(b, b->gosub[--b->ngosub]);
    }
    else if (IS("on")) { b->p++; on_statement(b); }
    else if (IS("for")) { b->p++; for_statement(b); }
    else if (IS("next")) { b->p++; next_statement(b); }
    else if (IS("end") || IS("stop")) { b->sig = SIG_END; }
    else if (IS("delay")) {
        b->p++;
        int ms = expr(b);
        if (!b->sig && ms > 0 && !nap(b->gen, ms)) b->sig = SIG_STOP;
    }
    else if (IS("rgb")) {
        b->p++;
        int r = expr(b); comma(b);
        int g = expr(b); comma(b);
        int bl = expr(b);
        if (!b->sig) host_rgb(clamp255(r), clamp255(g), clamp255(bl));
    }
    else if (IS("ledc")) {
        b->p++;
        int c = expr(b);
        if (!b->sig) {
            const int *col = c >= 0 && c < 8 ? LEDC[c] : LEDC[0];
            host_rgb(col[0], col[1], col[2]);
        }
    }
    else if (IS("backled")) { b->p++; int v = expr(b); if (!b->sig) host_back_led(clamp255(v)); }
    else if (IS("goroll")) {
        b->p++;
        int h = expr(b); comma(b);
        int s = expr(b); comma(b);
        int f = expr(b);
        if (!b->sig) host_roll(f == 0 ? 0 : clamp255(s), wrap360(h)); /* flag 0 = stop */
    }
    else if (IS("raw")) {
        b->p++;
        int lm = expr(b); comma(b);
        int ls = expr(b); comma(b);
        int rm = expr(b); comma(b);
        int rs = expr(b);
        if (!b->sig) host_raw(lm, clamp255(ls), rm, clamp255(rs));
    }
    else if (IS("heading")) {
        b->p++;
        int h = expr(b);
        if (!b->sig) host_roll(host_speed(), wrap360(h)); /* turn to face it */
    }
    else if (IS("basflg")) { b->p++; int v = expr(b); if (!b->sig) b->basflg = v; }
    else if (IS("print")) { b->p++; print_statement(b); }
    else if (IS("data") || IS("rem")) { b->p = b->ntk; } /* data is collected at load time */
    else if (IS("read")) { b->p++; read_statement(b); }
    else if (IS("rstr")) { b->p++; b->data_pos = 0; }
    else if (IS("sleep") || IS("tron") || IS("troff") || IS("reset") || IS("input")) {
        mlog("orbBasic #%d: '%s' ignored", b->num, w);
        b->p = b->ntk;
    }
    else assignment(b);
#undef IS
}

static void exec_line(basic *b, bline *l) {
    b->tk = l->tok;
    b->ntk = l->ntok;
    b->p = 0;
    if (b->ntk == 0) return;
    statement(b);
    while (!b->sig && at(b, ":")) {
        b->p++;
        statement(b);
    }
    if (!b->sig && b->p < b->ntk && !at(b, "else")) {
        berr(b, "syntax error near '%s'", b->tk[b->p]);
    }
}

/* ---- loading ---- */

static void basic_free(basic *b) {
    for (int i = 0; i < b->nlines; i++) {
        for (int j = 0; j < b->lines[i].ntok; j++) free(b->lines[i].tok[j]);
        free(b->lines[i].tok);
    }
    free(b->lines);
    free(b->data);
    free(b);
}

static void add_data(basic *b, int v) {
    if (b->ndata == b->data_cap) {
        b->data_cap = b->data_cap ? b->data_cap * 2 : 32;
        b->data = (int *)realloc(b->data, sizeof(int) * b->data_cap);
    }
    b->data[b->ndata++] = v;
}

static bool basic_load(basic *b, const char *src, int len) {
    int cap = 0;
    int i = 0;
    while (i < len) {
        int j = i;
        while (j < len && src[j] != '\n' && src[j] != '\r') j++;
        /* trim */
        int s = i, e = j;
        while (s < e && (is_space((unsigned char)src[s]) || src[s] == 0)) s++;
        while (e > s && (is_space((unsigned char)src[e - 1]) || src[e - 1] == 0)) e--;
        i = j + 1;
        if (s == e) continue;
        int k = s;
        while (k < e && is_digit((unsigned char)src[k])) k++;
        if (k == s) {
            char tmp[60];
            snprintf(tmp, sizeof tmp, "%.*s", (int)(e - s > 50 ? 50 : e - s), src + s);
            mlog("orbBasic #%d: line without a number skipped: %s", b->num, tmp);
            continue;
        }
        int number = 0;
        for (int q = s; q < k && number < 100000000; q++) number = number * 10 + (src[q] - '0');
        tok_list t = {0};
        tokenize(src + k, e - k, &t);
        /* a later line with the same number replaces the earlier one */
        int found = -1;
        for (int q = 0; q < b->nlines; q++) {
            if (b->lines[q].number == number) { found = q; break; }
        }
        if (found >= 0) {
            for (int q = 0; q < b->lines[found].ntok; q++) free(b->lines[found].tok[q]);
            free(b->lines[found].tok);
            b->lines[found].tok = t.v;
            b->lines[found].ntok = t.n;
        } else {
            if (b->nlines == cap) {
                cap = cap ? cap * 2 : 64;
                b->lines = (bline *)realloc(b->lines, sizeof(bline) * cap);
            }
            bline nl = {number, t.n, t.v};
            b->lines[b->nlines++] = nl;
        }
    }
    /* keep lines in number order */
    for (int a = 1; a < b->nlines; a++) {
        bline x = b->lines[a];
        int q = a - 1;
        while (q >= 0 && b->lines[q].number > x.number) {
            b->lines[q + 1] = b->lines[q];
            q--;
        }
        b->lines[q + 1] = x;
    }
    /* collect data statements in line order */
    for (int a = 0; a < b->nlines && !b->sig; a++) {
        bline *l = &b->lines[a];
        if (l->ntok > 0 && !strcmp(l->tok[0], "data")) {
            b->tk = l->tok;
            b->ntk = l->ntok;
            b->p = 1;
            b->cur = a;
            while (b->p < b->ntk && !b->sig) {
                int v = expr(b);
                if (b->sig) break;
                add_data(b, v);
                if (at(b, ",")) b->p++;
                else break;
            }
        }
    }
    return b->sig == SIG_NONE;
}

static void *basic_thread(void *arg) {
    basic *b = (basic *)arg;
    mlog("orbBasic #%d started (%d lines, from line %d)", b->num, b->nlines, b->start_line);
    int idx = 0;
    if (b->start_line > 0) {
        idx = b->nlines;
        for (int i = 0; i < b->nlines; i++) {
            if (b->lines[i].number >= b->start_line) { idx = i; break; }
        }
    }
    int since_yield = 0;
    while (alive(b->gen) && idx < b->nlines) {
        b->cur = idx;
        exec_line(b, &b->lines[idx]);
        if (b->sig == SIG_JUMP) {
            b->sig = SIG_NONE;
            idx = b->jump_to;
        } else if (b->sig != SIG_NONE) {
            break;
        } else {
            idx++;
        }
        /* busy loops (e.g. waiting for a jump) must not hog the phone or the radio */
        if (++since_yield >= 8) {
            since_yield = 0;
            usleep(1000);
        }
    }
    if (b->sig == SIG_ERR) {
        char msg[160];
        int line_no = b->cur < b->nlines ? b->lines[b->cur].number : 0;
        snprintf(msg, sizeof msg, "%s in line %d", b->err, line_no);
        mlog("orbBasic #%d: %s", b->num, msg);
        if (alive(b->gen)) host_error(msg);
    } else if (b->sig == SIG_END) {
        mlog("orbBasic #%d ended", b->num);
    } else if (!alive(b->gen) || b->sig == SIG_STOP) {
        mlog("orbBasic #%d stopped", b->num);
    } else {
        mlog("orbBasic #%d finished", b->num);
    }
    if (basic_gen == b->gen) {
        basic_gen = -1;
    }
    basic_free(b);
    return NULL;
}

void trick_run_basic(const char *src, int len, int start_line) {
    trick_stop_all();
    basic *b = (basic *)calloc(1, sizeof *b);
    b->gen = gen_now();
    b->num = ++trick_count;
    b->start_line = start_line;
    if (!basic_load(b, src, len)) {
        mlog("orbBasic #%d could not be loaded: %s", b->num, b->err);
        host_error("syntax error");
        basic_free(b);
        return;
    }
    basic_gen = b->gen;
    if (!start_thread(basic_thread, b)) {
        basic_gen = -1;
        basic_free(b);
    }
}
