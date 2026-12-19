/*
 * Pretends to be an original Sphero 2.0 for the game, and translates what
 * the game asks for into Sphero Mini commands. Port of VirtualSphero.java
 * from the Android patch (same replies, same collision tuning).
 *
 * Runs on the mini queue.
 */
#include "mini.h"

#define DID_CORE 0x00
#define DID_SPHERO 0x02
#define OK 0x00
#define ERR_GENERAL 0x01

/* Mini commands */
#define M_DRIVE 0x16
#define M_DRIVE_RAW_MOTORS 0x01
#define M_DRIVE_RESET_YAW 0x06
#define M_DRIVE_WITH_HEADING 0x07
#define M_IO 0x1a
#define M_IO_LEDS 0x0e
#define M_SENSOR 0x18
#define M_SENSOR_STREAM_MASK 0x00
#define M_SENSOR_STREAM_DATA 0x02
#define M_SENSOR_EXT_STREAM_MASK 0x0c
#define M_SENSOR_COLLISION_CONFIG 0x11
#define M_SENSOR_COLLISION_DATA 0x12
#define M_SENSOR_RESET_LOCATOR 0x13
#define M_SENSOR_COLLISION_NOTIFY 0x14

/* async ids the game understands */
#define ASYNC_SENSOR_DATA 3
#define ASYNC_COLLISION 7
#define ASYNC_ORBBASIC_PRINT 8
#define ASYNC_ORBBASIC_ERROR 9

/* original Sphero streaming mask groups (second word in the top 32 bits) */
#define V1_ACCEL 0xE000ull
#define V1_ATTITUDE 0x70000ull
#define V1_GYRO 0x1C00ull
#define V1_ACCEL_RAW 0xE0000000ull
#define V1_GYRO_RAW 0x1C000000ull
#define V1_LOCATION 0x0C00000000000000ull
#define V1_QUAT 0xF000000000000000ull
#define V1_VELOCITY 0x0180000000000000ull

/* Mini streaming mask bits */
#define M_QUAT 0x3C00000
#define M_ATTITUDE 0x70000
#define M_ACCEL 0xE000
#define M_ACCEL_ONE 0x200
#define M_LOCATOR 0x60
#define M_VELOCITY 0x18
#define M_EXT_GYRO 0x3800000
#define M_TRICK_SENSORS (M_ATTITUDE | M_ACCEL | M_ACCEL_ONE | M_LOCATOR | M_VELOCITY)

/*
 * Versioning reply: record 2, model 2 (Sphero 2.0), hardware 1, main app
 * 1.50, bootloader, orbBasic, macro executive, firmware API 1.10. Model 2
 * keeps the game's save data on the phone; 1.50 is above the game's
 * minimum, so it never asks for a firmware update.
 */
static const uint8_t VERSIONING[] = {2, 2, 1, 1, 50, 0x40, 0x20, 0x30, 1, 10};

static int red = 0, green = 0, blue = 255;
static int back_light = 0;
static uint32_t persistent_flags, temporary_flags;
static int autonomy_flags;
static int auto_reconnect, auto_reconnect_time = 5;

static uint64_t stream_mask;
static int mini_mask, mini_ext_mask;
static int stream_packets, stream_mismatches, collision_count;

/* collision filtering (same as the tuned Android build) */
#define COLLISION_MIN_GAP_MS 500
#define STILL_IGNORE_MS 800
static int drive_speed, drive_heading;
static long last_moving_ms, last_collision_ms;
static int collisions_kept, collisions_dropped;

/* latest readings, for tricks */
static volatile float s_yaw, s_pitch, s_roll, s_ax, s_ay, s_az, s_accel_one = 1, s_x, s_y, s_vx, s_vy;

/* stabilisation as the game/tricks set it (the Mini itself always stays stabilised) */
static volatile bool stabilization = true;
static volatile bool raw_active;

/* tricks: storage (on the mini queue) */
static macro_params params;
static uint8_t *temp_macro; /* id 255 as uploaded: [id, flags hi, flags lo, commands...] */
static int temp_macro_len;

typedef struct {
    uint8_t *b;
    int n, cap;
} buf;

static buf macro_chunks, basic_source;

static void buf_reset(buf *x) {
    x->n = 0;
}

static void buf_add(buf *x, const uint8_t *d, int n) {
    if (n <= 0) return;
    if (x->n + n > 64 * 1024) {
        mlog("trick upload too big; ignored");
        return;
    }
    if (x->n + n > x->cap) {
        int cap = x->cap ? x->cap : 256;
        while (cap < x->n + n) cap *= 2;
        x->b = (uint8_t *)realloc(x->b, cap);
        x->cap = cap;
    }
    memcpy(x->b + x->n, d, n);
    x->n += n;
}

typedef struct {
    int code;
    int len;
    uint8_t data[40];
} reply;

static reply ok(void) {
    reply r;
    r.code = OK;
    r.len = 0;
    return r;
}

static reply ok_data(const uint8_t *d, int n) {
    reply r;
    r.code = OK;
    if (n > (int)sizeof r.data) {
        n = (int)sizeof r.data;
    }
    memcpy(r.data, d, n);
    r.len = n;
    return r;
}

static reply err(void) {
    reply r;
    r.code = ERR_GENERAL;
    r.len = 0;
    return r;
}

static uint32_t int32(const uint8_t *d) {
    return ((uint32_t)d[0] << 24) | ((uint32_t)d[1] << 16) | ((uint32_t)d[2] << 8) | d[3];
}

static reply ok32(uint32_t v) {
    uint8_t b[4] = {(uint8_t)(v >> 24), (uint8_t)(v >> 16), (uint8_t)(v >> 8), (uint8_t)v};
    return ok_data(b, 4);
}

static void send_leds(void) {
    uint8_t d[8] = {0x00, 0x7e, (uint8_t)red, (uint8_t)green, (uint8_t)blue, (uint8_t)red, (uint8_t)green, (uint8_t)blue};
    link_send_mini(M_IO, M_IO_LEDS, d, 8, "led");
}

void vs_on_connected(void) {
    send_leds(); /* the last colour (blue at first) shows the ball is ready */
}

void vs_on_disconnected(void) {
    trick_stop_all();
    buf_reset(&macro_chunks);
    stream_mask = 0;
    mini_mask = 0;
    mini_ext_mask = 0;
}

void vs_keep_alive(void) {
    send_leds(); /* re-sending the colour stops the Mini dozing off */
}

static void bluetooth_info(uint8_t out[32]) {
    /* name padded to 16, 12 hex characters of address, 0, 3 colour-beacon characters */
    memset(out, 0, 32);
    const char *name = "Sphero Mini";
    memcpy(out, name, strlen(name));
    const char *id = link_robot_id();
    int o = 0;
    for (int i = 0; id && id[i] && o < 12; i++) {
        char c = id[i];
        if ((c >= '0' && c <= '9') || (c >= 'A' && c <= 'F') || (c >= 'a' && c <= 'f')) {
            out[16 + o++] = (uint8_t)toupper(c);
        }
    }
    while (o < 12) {
        out[16 + o++] = '0';
    }
    out[28] = 0;
    out[29] = 'B';
    out[30] = 'B';
    out[31] = 'B';
}

static void sleep_later(void *ctx) {
    (void)ctx;
    link_sleep_and_disconnect();
}

static reply core(int cid, const uint8_t *d, int n) {
    switch (cid) {
    case 0x01: /* ping */
        return ok();
    case 0x02: /* versioning */
        mlog("game asked for versions");
        return ok_data(VERSIONING, sizeof VERSIONING);
    case 0x10: /* set bluetooth name */
        return ok();
    case 0x11: { /* get bluetooth info */
        uint8_t b[32];
        bluetooth_info(b);
        return ok_data(b, 32);
    }
    case 0x12: /* set auto reconnect */
        if (n >= 2) {
            auto_reconnect = d[0] != 0;
            auto_reconnect_time = d[1];
        }
        return ok();
    case 0x13: { /* get auto reconnect */
        uint8_t b[2] = {(uint8_t)(auto_reconnect ? 1 : 0), (uint8_t)auto_reconnect_time};
        return ok_data(b, 2);
    }
    case 0x20: { /* power state: v1, battery OK, 3.90 V, 0 charges, 0 s awake */
        uint8_t b[8] = {1, 2, 390 >> 8, 390 & 0xff, 0, 0, 0, 0};
        return ok_data(b, 8);
    }
    case 0x21: /* power notifications */
    case 0x24: /* voltage trip points */
    case 0x25: /* inactivity timeout */
        return ok();
    case 0x22: /* go to sleep */
        mlog("game asked the ball to sleep");
        mini_after(200, sleep_later, NULL);
        return ok();
    case 0x26: { /* charger state */
        uint8_t b[1] = {0};
        return ok_data(b, 1);
    }
    case 0x27: { /* factory config block CRC */
        uint8_t b[4] = {0};
        return ok_data(b, 4);
    }
    case 0x30: /* jump to bootloader: never */
        mlog("blocked jump-to-bootloader");
        return err();
    case 0x51: { /* poll packet times: echo the app's time */
        uint8_t t[12] = {0};
        for (int i = 0; i < 4; i++) {
            uint8_t b = i < n ? d[i] : 0;
            t[i] = b;
            t[4 + i] = b;
            t[8 + i] = b;
        }
        return ok_data(t, 12);
    }
    default:
        return ok();
    }
}

static void note_drive(int speed, int heading);
static void raw_motors(const uint8_t *d, int n);

/* ---- tricks: storing and starting them (mini queue) ---- */

static void save_macro(const uint8_t *d, int n) {
    if (n < 3) {
        return;
    }
    if (d[0] != 0xff) {
        mlog("saving macro %d not supported (only the temporary macro)", d[0]);
        return;
    }
    free(temp_macro);
    temp_macro = (uint8_t *)malloc(n);
    memcpy(temp_macro, d, n);
    temp_macro_len = n;
    buf_reset(&macro_chunks);
}

static void run_macro(int id) {
    if (id != 0xff) {
        mlog("run macro %d not supported (only the temporary macro)", id);
        return;
    }
    if (macro_chunks.n > 0) {
        /* a long macro arrived in chunks; together they form [id, flags, commands] */
        free(temp_macro);
        temp_macro = (uint8_t *)malloc(macro_chunks.n);
        memcpy(temp_macro, macro_chunks.b, macro_chunks.n);
        temp_macro_len = macro_chunks.n;
        buf_reset(&macro_chunks);
    }
    if (!temp_macro || temp_macro_len < 3) {
        mlog("run macro: nothing saved");
        return;
    }
    int flags = (temp_macro[1] << 8) | temp_macro[2];
    trick_run_macro(temp_macro + 3, temp_macro_len - 3, flags, &params);
}

static void set_macro_param(const uint8_t *d, int n) {
    if (n < 3) {
        return;
    }
    int value = (d[1] << 8) | d[2];
    switch (d[0]) {
    case 0: params.sd1 = value; break;
    case 1: params.sd2 = value; break;
    case 2: params.spd1 = d[1]; break;
    case 3: params.spd2 = d[1]; break;
    case 4: params.loop_count = d[1]; break;
    default: break;
    }
}

/* ---- what tricks do to the ball (called from trick threads) ---- */

enum { H_LEDS, H_BACK, H_ROLL, H_RAW };

typedef struct {
    int kind, a, b, c, d;
} host_op;

static void run_host_op(void *p) {
    host_op *o = (host_op *)p;
    switch (o->kind) {
    case H_LEDS:
        send_leds();
        break;
    case H_BACK: {
        uint8_t b[3] = {0x00, 0x01, (uint8_t)o->a};
        link_send_mini(M_IO, M_IO_LEDS, b, 3, "back");
        break;
    }
    case H_ROLL: {
        uint8_t m[4] = {(uint8_t)o->a, (uint8_t)(o->b >> 8), (uint8_t)o->b, 0};
        link_send_mini(M_DRIVE, M_DRIVE_WITH_HEADING, m, 4, "drive");
        break;
    }
    case H_RAW: {
        uint8_t m[4] = {(uint8_t)o->a, (uint8_t)o->b, (uint8_t)o->c, (uint8_t)o->d};
        raw_motors(m, 4);
        break;
    }
    }
    free(o);
}

static void post(int kind, int a, int b, int c, int d) {
    host_op *o = (host_op *)malloc(sizeof *o);
    o->kind = kind;
    o->a = a;
    o->b = b;
    o->c = c;
    o->d = d;
    mini_async(run_host_op, o);
}

void host_rgb(int r, int g, int b) {
    red = r;
    green = g;
    blue = b;
    post(H_LEDS, 0, 0, 0, 0);
}

void host_back_led(int value) {
    back_light = value;
    post(H_BACK, value, 0, 0, 0);
}

void host_roll(int speed, int heading) {
    heading = ((heading % 360) + 360) % 360;
    note_drive(speed, heading);
    raw_active = false;
    post(H_ROLL, speed, heading, 0, 0);
}

void host_raw(int left_mode, int left_speed, int right_mode, int right_speed) {
    raw_active = true;
    post(H_RAW, left_mode, left_speed, right_mode, right_speed);
}

void host_stabilization(bool on) {
    stabilization = on;
    if (on && raw_active) {
        /* after raw motors, a normal drive command hands control back to the Mini */
        host_roll(0, drive_heading);
    }
}

void host_print(const char *text) {
    mlog("orbBasic print: %s", text);
    game_async(link_robot_id(), DID_CORE, ASYNC_ORBBASIC_PRINT, (const uint8_t *)text, (int)strlen(text));
}

void host_error(const char *text) {
    game_async(link_robot_id(), DID_CORE, ASYNC_ORBBASIC_ERROR, (const uint8_t *)text, (int)strlen(text));
}

static int round_i(float v) {
    return (int)roundf(v);
}

int host_red(void) { return red; }
int host_green(void) { return green; }
int host_blue(void) { return blue; }
int host_speed(void) { return drive_speed; }
int host_heading(void) { return drive_heading; }
bool host_stabilized(void) { return stabilization; }

int host_measured_speed_cms(void) {
    float vx = s_vx, vy = s_vy;
    return round_i((float)sqrt((double)(vx * vx + vy * vy)) * 100.f);
}

int host_yaw(void) {
    int y = round_i(s_yaw);
    return ((y % 360) + 360) % 360;
}

int host_pitch(void) { return round_i(s_pitch); }
int host_roll_deg(void) { return round_i(s_roll); }

int host_accel_mg(int axis) {
    float v = axis == 0 ? s_ax : (axis == 1 ? s_ay : s_az);
    return round_i(v * 1000.f);
}

int host_accel_one_mg(void) { return round_i(s_accel_one * 1000.f); }

int host_pos_cm(int axis) { return round_i((axis == 0 ? s_x : s_y) * 100.f); }

static void note_drive(int speed, int heading) {
    long t = now_ms();
    if (speed > 0) {
        last_moving_ms = t;
    }
    drive_speed = speed;
    drive_heading = heading;
}

static void roll(const uint8_t *d, int n) {
    if (n < 3) {
        return;
    }
    int speed = d[0];
    int heading = (d[1] << 8) | d[2];
    int state = n >= 4 ? d[3] : 1;
    if (state == 0) {
        speed = 0;
    }
    heading = ((heading % 360) + 360) % 360;
    note_drive(speed, heading);
    raw_active = false;
    uint8_t m[4] = {(uint8_t)speed, (uint8_t)(heading >> 8), (uint8_t)heading, 0};
    link_send_mini(M_DRIVE, M_DRIVE_WITH_HEADING, m, 4, "drive");
}

static void raw_motors(const uint8_t *d, int n) {
    if (n < 4) {
        return;
    }
    /* v1 modes: 0 off, 1 forward, 2 reverse, 3 brake, 4 ignore. Mini: 0 off, 1 forward, 2 reverse. */
    int lm = d[0], lp = d[1], rm = d[2], rp = d[3];
    if (lm > 2) {
        lm = 0;
        lp = 0;
    }
    if (rm > 2) {
        rm = 0;
        rp = 0;
    }
    raw_active = true;
    if (lp > 0 || rp > 0) {
        last_moving_ms = now_ms();
    }
    uint8_t m[4] = {(uint8_t)lm, (uint8_t)lp, (uint8_t)rm, (uint8_t)rp};
    link_send_mini(M_DRIVE, M_DRIVE_RAW_MOTORS, m, 4, "drive");
}

static void stream_mask_bytes(int interval_ms, int mask, uint8_t out[7]) {
    out[0] = (uint8_t)(interval_ms >> 8);
    out[1] = (uint8_t)interval_ms;
    out[2] = 0;
    out[3] = (uint8_t)(mask >> 24);
    out[4] = (uint8_t)(mask >> 16);
    out[5] = (uint8_t)(mask >> 8);
    out[6] = (uint8_t)mask;
}

/* v1 "set data streaming": [N(2), M(2), mask low 32 (4), packet count, mask high 32 (4)] */
static void set_data_streaming(const uint8_t *d, int n) {
    if (n < 9) {
        return;
    }
    int div = (d[0] << 8) | d[1];
    uint64_t low = int32(d + 4);
    uint64_t high = n >= 13 ? int32(d + 9) : 0;
    uint64_t mask = (high << 32) | low;

    int mm = 0, ext = 0;
    if (mask & V1_QUAT) mm |= M_QUAT;
    if (mask & V1_ATTITUDE) mm |= M_ATTITUDE;
    if (mask & (V1_ACCEL | V1_ACCEL_RAW)) mm |= M_ACCEL;
    if (mask & V1_LOCATION) mm |= M_LOCATOR;
    if (mask & V1_VELOCITY) mm |= M_VELOCITY;
    if (mask & (V1_GYRO | V1_GYRO_RAW)) ext |= M_EXT_GYRO;

    int interval = div * 1000 / 400;
    if (interval < 50) interval = 50;
    if (interval > 2000) interval = 2000;
    if (mm == 0 && ext == 0) {
        interval = 200; /* the game wants nothing, but tricks still need readings */
    }
    mm |= M_TRICK_SENSORS;
    mlog("streaming: game mask=%llx every %d ms -> Mini mask=%x ext=%x", (unsigned long long)mask, interval, mm, ext);

    /* stop, set the extended mask, then start (same order as spherov2) */
    stream_mask = 0;
    mini_mask = 0;
    uint8_t b[7];
    stream_mask_bytes(0, mm, b);
    link_send_mini(M_SENSOR, M_SENSOR_STREAM_MASK, b, 7, NULL);
    uint8_t e[4] = {(uint8_t)(ext >> 24), (uint8_t)(ext >> 16), (uint8_t)(ext >> 8), (uint8_t)ext};
    link_send_mini(M_SENSOR, M_SENSOR_EXT_STREAM_MASK, e, 4, NULL);
    stream_mask_bytes(interval, mm, b);
    link_send_mini(M_SENSOR, M_SENSOR_STREAM_MASK, b, 7, NULL);
    mini_mask = mm;
    mini_ext_mask = ext;
    stream_mask = mask;
    stream_packets = 0;
}

/*
 * v1 collision config [method, Xt, Xspd, Yt, Yspd, dead time]. The game's
 * own values were tuned for the heavy original ball, so these are the
 * values tested on your Mini: thresholds 60/90, speed terms 50/75, and the
 * game's quiet time.
 */
static void configure_collisions(const uint8_t *d, int n) {
    if (n < 6) {
        return;
    }
    if (d[0] == 0) {
        mlog("collisions off");
        uint8_t z[6] = {0};
        link_send_mini(M_SENSOR, M_SENSOR_COLLISION_CONFIG, z, 6, NULL);
        uint8_t off[1] = {0};
        link_send_mini(M_SENSOR, M_SENSOR_COLLISION_NOTIFY, off, 1, NULL);
        return;
    }
    uint8_t cfg[6] = {1, 60, 90, 50, 75, d[5]};
    mlog("game asked for collisions: %s", mhex(d, n));
    mlog("collisions on: %s", mhex(cfg, 6));
    link_send_mini(M_SENSOR, M_SENSOR_COLLISION_CONFIG, cfg, 6, NULL);
    uint8_t on[1] = {1};
    link_send_mini(M_SENSOR, M_SENSOR_COLLISION_NOTIFY, on, 1, NULL);
}

static reply sphero(int cid, const uint8_t *d, int n) {
    switch (cid) {
    case 0x01: /* set heading: the way the ball faces now becomes forward */
        link_send_mini(M_DRIVE, M_DRIVE_RESET_YAW, NULL, 0, NULL);
        return ok();
    case 0x02: /* stabilisation: the Mini rejects this command, so it is only acknowledged */
        stabilization = n > 0 && d[0] != 0;
        return ok();
    case 0x03: /* rotation rate */
        return ok();
    case 0x07: { /* chassis id */
        uint8_t b[2] = {0, 1};
        return ok_data(b, 2);
    }
    case 0x11:
        set_data_streaming(d, n);
        return ok();
    case 0x12:
        configure_collisions(d, n);
        return ok();
    case 0x13: /* configure locator: the Mini can only reset to 0,0 */
        mlog("locator reset");
        link_send_mini(M_SENSOR, M_SENSOR_RESET_LOCATOR, NULL, 0, NULL);
        return ok();
    case 0x16: { /* temperature */
        uint8_t b[2] = {25, 25};
        return ok_data(b, 2);
    }
    case 0x20: /* main LED colour */
        if (n >= 3) {
            red = d[0];
            green = d[1];
            blue = d[2];
            send_leds();
        }
        return ok();
    case 0x21: /* back (aim) light */
        if (n >= 1) {
            back_light = d[0];
            uint8_t b[3] = {0x00, 0x01, (uint8_t)back_light};
            link_send_mini(M_IO, M_IO_LEDS, b, 3, "back");
        }
        return ok();
    case 0x22: { /* get LED colour */
        uint8_t b[3] = {(uint8_t)red, (uint8_t)green, (uint8_t)blue};
        return ok_data(b, 3);
    }
    case 0x30:
        roll(d, n);
        return ok();
    case 0x31: /* boost */
        return ok();
    case 0x33:
        raw_motors(d, n);
        return ok();
    case 0x34: /* motion timeout */
        return ok();
    case 0x35:
        if (n >= 4) persistent_flags = int32(d);
        return ok();
    case 0x36:
        return ok32(persistent_flags);
    case 0x37:
        if (n >= 4) temporary_flags = int32(d);
        return ok();
    case 0x38:
        return ok32(temporary_flags);
    case 0x3a: { /* SKU, 3 characters in reverse order */
        uint8_t b[3] = {'2', '0', 'S'};
        return ok_data(b, 3);
    }
    case 0x3e:
        if (n >= 1) autonomy_flags = d[0];
        return ok();
    case 0x3f: {
        uint8_t b[1] = {(uint8_t)autonomy_flags};
        return ok_data(b, 1);
    }
    case 0x44: { /* device mode */
        uint8_t b[1] = {0};
        return ok_data(b, 1);
    }
    case 0x50: /* run macro [id] */
        run_macro(n > 0 ? d[0] : 0xff);
        return ok();
    case 0x51: /* save temporary macro [id 255, flags (2), commands] */
    case 0x52: /* save macro [id, flags (2), commands] */
        save_macro(d, n);
        return ok();
    case 0x54: /* reinitialise macro executive */
        trick_stop_all();
        return ok();
    case 0x55: { /* abort macro (the game also sends it before a long, chunked upload) */
        trick_stop_macro();
        buf_reset(&macro_chunks);
        uint8_t b[3] = {0, 0, 0};
        return ok_data(b, 3);
    }
    case 0x56: { /* macro status: [running macro id (0 = none), command number (2)] */
        uint8_t b[3] = {(uint8_t)(trick_macro_running() ? 0xff : 0), 0, 0};
        return ok_data(b, 3);
    }
    case 0x57: /* set macro parameter [which, value hi, value lo] */
        set_macro_param(d, n);
        return ok();
    case 0x58: /* chunk of a long macro */
        buf_add(&macro_chunks, d, n);
        return ok();
    case 0x60: /* orbBasic: erase program [area] */
        buf_reset(&basic_source);
        return ok();
    case 0x61: /* orbBasic: append fragment [area, text] */
        if (n > 1) buf_add(&basic_source, d + 1, n - 1);
        return ok();
    case 0x62: /* orbBasic: run [area, start line (2)] */
        trick_run_basic((const char *)basic_source.b, basic_source.n, n >= 3 ? (d[1] << 8) | d[2] : 0);
        return ok();
    case 0x63: /* orbBasic: abort */
        trick_stop_basic();
        return ok();
    case 0x64: /* orbBasic: input */
        return ok();
    case 0x4e: /* soul seed */
    case 0x75: /* odometer */
    case 0x91: { /* persistent page CRC */
        uint8_t b[4] = {0};
        return ok_data(b, 4);
    }
    default:
        return ok();
    }
}

void vs_handle_game_command(int flags, int did, int cid, const uint8_t *data, int len) {
    bool wants_reply = (flags & 0x01) != 0;
    reply r;
    if (did == DID_CORE) {
        r = core(cid, data, len);
    } else if (did == DID_SPHERO) {
        r = sphero(cid, data, len);
    } else {
        mlog("unknown device %d cmd %d; refused", did, cid);
        r = err();
    }
    if (wants_reply) {
        game_respond(link_robot_id(), r.code, did, cid, r.data, r.len);
    }
}

/* ---- from the Mini ---- */

static float get_float(const uint8_t *p) {
    uint32_t v = ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
    float f;
    memcpy(&f, &v, 4);
    return f;
}

static int16_t clamp16(float v) {
    float r = roundf(v);
    if (r > 32767.f) r = 32767.f;
    if (r < -32768.f) r = -32768.f;
    return (int16_t)r;
}

static int popcount64(uint64_t v) {
    int c = 0;
    while (v) {
        v &= v - 1;
        c++;
    }
    return c;
}

/* Mini sensor packet (big-endian floats) -> original Sphero sensor message (big-endian int16s) */
static void on_sensor_data(const uint8_t *raw, int n) {
    uint64_t mask = stream_mask;
    int mm = mini_mask, ext = mini_ext_mask;
    if (mm == 0) {
        return;
    }
    int expected = popcount64((uint32_t)mm) + popcount64((uint32_t)ext);
    if (n != expected * 4) {
        if (stream_mismatches++ < 10) {
            mlog("sensor packet is %d bytes, expected %d (skipped)", n, expected * 4);
        }
        return;
    }
    const uint8_t *p = raw;
#define F() (p += 4, get_float(p - 4))
    float qx = 0, qy = 0, qz = 0, qw = 1, pitch = 0, rollv = 0, yaw = 0;
    float ax = 0, ay = 0, az = 0, lx = 0, ly = 0, vx = 0, vy = 0, gx = 0, gy = 0, gz = 0, accel_one = 0;
    if (mm & M_QUAT) { qx = F(); qy = F(); qz = F(); qw = F(); }
    if (mm & M_ATTITUDE) { pitch = F(); rollv = F(); yaw = F(); }
    if (mm & M_ACCEL) { ax = F(); ay = F(); az = F(); }
    if (mm & M_ACCEL_ONE) { accel_one = F(); }
    if (mm & M_LOCATOR) { lx = F(); ly = F(); }
    if (mm & M_VELOCITY) { vx = F(); vy = F(); }
    if (ext & M_EXT_GYRO) { gx = F(); gy = F(); gz = F(); }
#undef F
    s_yaw = yaw; s_pitch = pitch; s_roll = rollv;
    s_ax = ax; s_ay = ay; s_az = az;
    s_accel_one = accel_one > 20.f ? accel_one / 1000.f : accel_one; /* G or milli-G depending on firmware */
    s_x = lx; s_y = ly; s_vx = vx; s_vy = vy;
    if (mask == 0) {
        return;
    }
    /* one int16 per bit the game asked for: first word from the top bit down, then the second word */
    float v[64] = {0};
    v[31] = ax * 4096.f; v[30] = ay * 4096.f; v[29] = az * 4096.f;
    v[28] = gx; v[27] = gy; v[26] = gz;
    v[18] = pitch; v[17] = rollv; v[16] = yaw;
    v[15] = ax * 4096.f; v[14] = ay * 4096.f; v[13] = az * 4096.f;
    v[12] = gx; v[11] = gy; v[10] = gz;
    v[63] = qw * 10000.f; v[62] = qx * 10000.f; v[61] = qy * 10000.f; v[60] = qz * 10000.f;
    v[59] = lx * 100.f; v[58] = ly * 100.f;
    v[57] = s_accel_one * 1000.f;
    v[56] = vx * 1000.f; v[55] = vy * 1000.f;
    uint8_t out[128];
    int o = 0;
    for (int bit = 31; bit >= 0; bit--) {
        if (mask & (1ull << bit)) {
            int16_t s = clamp16(v[bit]);
            out[o++] = (uint8_t)(s >> 8);
            out[o++] = (uint8_t)s;
        }
    }
    for (int bit = 63; bit >= 32; bit--) {
        if (mask & (1ull << bit)) {
            int16_t s = clamp16(v[bit]);
            out[o++] = (uint8_t)(s >> 8);
            out[o++] = (uint8_t)s;
        }
    }
    if (stream_packets++ == 0) {
        mlog("first sensor packet: pitch=%.1f roll=%.1f yaw=%.1f pos=%.2f,%.2f m vel=%.2f,%.2f m/s",
             pitch, rollv, yaw, lx, ly, vx, vy);
    }
    game_async(link_robot_id(), DID_CORE, ASYNC_SENSOR_DATA, out, o);
}

/*
 * Mini collision: accel x,y,z (int16), axis, power x,y,z (int16), speed, time (uint32).
 * Original:       accel x,y,z (int16), axis, power x,y (int16),   speed, time (uint32).
 */
static void on_collision(const uint8_t *p, int n) {
    if (n < 18) {
        mlog("short collision packet: %s", mhex(p, n));
        return;
    }
    long t = now_ms();
    int ax = (int16_t)((p[0] << 8) | p[1]);
    int ay = (int16_t)((p[2] << 8) | p[3]);
    float hit = (float)sqrt((double)ax * ax + (double)ay * ay) / 4096.f;
    const char *why = NULL;
    if (t - last_collision_ms < COLLISION_MIN_GAP_MS) {
        why = "too soon after the last hit";
    } else if (drive_speed == 0 && t - last_moving_ms > STILL_IGNORE_MS) {
        why = "ball is parked";
    }
    if (why) {
        if (collisions_dropped++ < 200) {
            mlog("collision ignored (%s), hit=%.2f G: %s", why, hit, mhex(p, n));
        }
        return;
    }
    last_collision_ms = t;
    uint8_t out[16];
    memcpy(out, p, 7);       /* accel + axis */
    memcpy(out + 7, p + 7, 4); /* power x, y (drop z) */
    out[11] = p[13];         /* speed */
    memcpy(out + 12, p + 14, 4); /* time */
    collision_count++;
    if (collisions_kept++ < 200) {
        mlog("collision #%d sent to game, hit=%.2f G", collision_count, hit);
    }
    game_async(link_robot_id(), DID_CORE, ASYNC_COLLISION, out, 16);
}

void vs_on_mini_packet(const v2_in *p) {
    if ((p->flags & 0x01) && p->error != 0) {
        mlog("Mini reported error %d for %x/%x", p->error, p->did, p->cid);
    }
    if ((p->flags & 0x01) || p->did != M_SENSOR) {
        return;
    }
    if (p->cid == M_SENSOR_STREAM_DATA) {
        on_sensor_data(p->payload, p->plen);
    } else if (p->cid == M_SENSOR_COLLISION_DATA) {
        on_collision(p->payload, p->plen);
    }
}
