/*
 * Offline redeem codes (personal use). iOS version of OfflineCodes.cs.
 *
 * The game sends a redeem code to Sphero's server as
 *   <server>/codes.php?action=redeem&code=<code>&app=1&mac=<mac>
 * and reads a small JSON answer. That server is gone. This file registers
 * a URL handler (an NSURLProtocol class made at runtime) that answers those
 * requests here, with the same JSON the server used to send. The game's
 * own download, parsing and reward code then runs unchanged.
 *
 * Codes (not case-sensitive, spaces and dashes ignored):
 *   ALLTRICKS        every trick, including ones normally bought with cores
 *   CORES / CORES500 cores (default 100, max 9999)
 *   XP / XP120       experience minutes (default 60, max 9999)
 *   TOKENS / TOKENS3 supply drop tokens (default 1, max 254)
 *   <a trick id>     that one trick (e.g. FART, MOONWALK, CHARIOTSPIN)
 *   anything else    (e.g. a code from a product box) the next trick that
 *                    could only be got with a code; the game takes one
 *                    trick per answer, so each code gives the next one
 *
 * The trick ids come from the trick list built into the app
 * (Data/resources.assets).
 */
#include "mini.h"

typedef struct {
    const char *id;   /* the game's trick id */
    const char *name; /* shown in the success message */
} trick_info;

static const trick_info tricks[] = {
    {"air", "Air"},
    {"boo", "Boo"},
    {"chariot spin", "Chariot Spin"},
    {"chariot whinny", "Chariot Whinny"},
    {"chariotClop", "Chariot Clop"},
    {"chromodrive", "Chromo Drive"},
    {"code3", "Code 3"},
    {"dance", "Dance"},
    {"discoball", "Disco Ball"},
    {"electroball", "Electroball"},
    {"fart", "Fart"},
    {"fireball", "Fireball"},
    {"flamenco", "Flamenco"},
    {"frog", "Frog"},
    {"hokeypokey", "Hokey Pokey"},
    {"jig", "Jig"},
    {"jingleBells", "Jingle Bells"},
    {"jump", "Jump"},
    {"lantern", "Lantern"},
    {"moonwalk", "Moonwalk"},
    {"ninja", "Ninja"},
    {"nutcracker", "Nutcracker"},
    {"raverdude", "Raver Dude"},
    {"rocket", "Rocket"},
    {"shamrock", "Shamrock"},
    {"sing", "Sing"},
    {"sneeze", "Sneeze"},
    {"spin", "Spin"},
    {"spiralin", "Spiral In"},
    {"strobe", "Strobe"},
    {"t-work", "T-Work"},
    {"twerk1", "T-Work 2"},
    {"ultraboost", "Ultraboost"},
    {"ColorLantern", "Color Lantern"},
    {"Football", "Football"},
    {"Robot", "Robot"},
    {"Turkey", "Turkey"},
    {"Zombie", "Zombie"},
};
#define N_TRICKS ((int)(sizeof tricks / sizeof tricks[0]))

/* tricks the game marks "unlocked by code redemption" */
static const char *const code_only[] = {"air", "chariot spin", "chariot whinny", "chariotClop"};
#define N_CODE_ONLY ((int)(sizeof code_only / sizeof code_only[0]))
#define NEXT_CODE_TRICK_KEY "SpheroMiniNextCodeTrick"

/* ---------------------------------------------------------------- */
/* working out the answer                                           */
/* ---------------------------------------------------------------- */

/* upper case, without spaces and dashes */
static void normalize(const char *in, char *out, int max) {
    int o = 0;
    for (int i = 0; in[i] && o < max - 1; i++) {
        unsigned char c = (unsigned char)in[i];
        if (c == ' ' || c == '-' || c == '\t' || c == '\r' || c == '\n') continue;
        out[o++] = (char)toupper(c);
    }
    out[o] = 0;
}

/* the game's JSON reader has no escapes: swap double quotes for single */
static void json_text(char *dst, int max, const char *src) {
    int o = 0;
    for (int i = 0; src[i] && o < max - 1; i++) {
        dst[o++] = src[i] == '"' ? '\'' : src[i];
    }
    dst[o] = 0;
}

static void answer_ok(char *out, int max, const char *description, const char *type_code, int quantity) {
    char d[200], t[64];
    json_text(d, sizeof d, description);
    json_text(t, sizeof t, type_code);
    if (quantity > 0)
        snprintf(out, max, "{\"success\":\"1\",\"description\":\"%s\",\"type_code\":\"%s\",\"quantity\":\"%d\"}", d, t, quantity);
    else
        snprintf(out, max, "{\"success\":\"1\",\"description\":\"%s\",\"type_code\":\"%s\"}", d, t);
}

static void answer_error(char *out, int max, const char *message) {
    char m[200];
    json_text(m, sizeof m, message);
    snprintf(out, max, "{\"success\":\"0\",\"error\":\"%s\"}", m);
}

/* PREFIX or PREFIX<digits>: the amount (default when no digits), else -1 */
static int amount(const char *code, const char *prefix, int dflt, int max) {
    int pl = (int)strlen(prefix);
    if (strncmp(code, prefix, pl) != 0) return -1;
    const char *rest = code + pl;
    if (!rest[0]) return dflt;
    int n = 0, digits = 0;
    for (; *rest; rest++) {
        if (*rest < '0' || *rest > '9') return -1;
        if (++digits > 6) return -1;
        n = n * 10 + (*rest - '0');
    }
    if (n < 1) n = 1;
    if (n > max) n = max;
    return n;
}

static const trick_info *trick_by_id(const char *id) {
    for (int i = 0; i < N_TRICKS; i++) {
        if (strcmp(tricks[i].id, id) == 0) return &tricks[i];
    }
    return NULL;
}

static id user_defaults(void) {
    return MSG0(id, CLS("NSUserDefaults"), "standardUserDefaults");
}

static void work_out_answer(const char *typed, char *out, int max) {
    char code[64];
    normalize(typed, code, sizeof code);
    if (!code[0]) {
        answer_error(out, max, "Type a code first.");
        return;
    }
    if (strcmp(code, "ALLTRICKS") == 0) {
        answer_ok(out, max, "All tricks unlocked!", "allTricks", 0);
        return;
    }
    char msg[160];
    int n;
    if ((n = amount(code, "CORES", 100, 9999)) > 0) {
        snprintf(msg, sizeof msg, "%d cores!", n);
        answer_ok(out, max, msg, "cores", n);
        return;
    }
    if ((n = amount(code, "XP", 60, 9999)) > 0) {
        snprintf(msg, sizeof msg, "%d minutes of experience!", n);
        answer_ok(out, max, msg, "xp", n);
        return;
    }
    if ((n = amount(code, "TOKENS", 1, 254)) > 0) {
        snprintf(msg, sizeof msg, "%d supply drop token%s!", n, n == 1 ? "" : "s");
        answer_ok(out, max, msg, "sdtoken", n);
        return;
    }
    for (int i = 0; i < N_TRICKS; i++) {
        char id[64];
        normalize(tricks[i].id, id, sizeof id);
        if (strcmp(id, code) == 0) {
            snprintf(msg, sizeof msg, "Unlocked %s!", tricks[i].name);
            answer_ok(out, max, msg, tricks[i].id, 0);
            return;
        }
    }

    /* any other code: the next code-only trick, as a product code would have given */
    id defaults = user_defaults();
    id key = CFSTR(NEXT_CODE_TRICK_KEY);
    long next = defaults ? MSG1(long, defaults, "integerForKey:", id, key) : 0;
    if (next < 0) next = 0;
    if (next >= N_CODE_ONLY) {
        answer_error(out, max, "You already have every code trick. Try ALLTRICKS, CORES500, XP120 or TOKENS3.");
        return;
    }
    const trick_info *t = trick_by_id(code_only[next]);
    if (defaults) {
        MSG2(void, defaults, "setInteger:forKey:", long, next + 1, id, key);
    }
    long left = N_CODE_ONLY - (next + 1);
    if (left > 0)
        snprintf(msg, sizeof msg, "Unlocked %s! Redeem another code for the next code trick (%ld left).", t->name, left);
    else
        snprintf(msg, sizeof msg, "Unlocked %s! That was the last code trick.", t->name);
    answer_ok(out, max, msg, t->id, 0);
}

/* ---------------------------------------------------------------- */
/* reading the code out of the address                              */
/* ---------------------------------------------------------------- */

static int hexval(int c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

static bool is_redeem_url(const char *u) {
    return u && strstr(u, "/codes.php?") && strstr(u, "action=redeem");
}

/* the "code" query value, %-decoded ('+' = space) */
static void code_from_url(const char *u, char *out, int max) {
    out[0] = 0;
    const char *q = strchr(u, '?');
    if (!q) return;
    const char *p = q;
    while (p) {
        p++;
        if (strncmp(p, "code=", 5) == 0) break;
        p = strchr(p, '&');
    }
    if (!p) return;
    p += 5;
    int o = 0;
    while (*p && *p != '&' && *p != '#' && o < max - 1) {
        int c = (unsigned char)*p;
        if (c == '%' && hexval(p[1]) >= 0 && hexval(p[2]) >= 0) {
            c = hexval(p[1]) * 16 + hexval(p[2]);
            p += 3;
        } else {
            if (c == '+') c = ' ';
            p++;
        }
        out[o++] = (char)c;
    }
    out[o] = 0;
}

static const char *request_url(id request) {
    id url = request ? MSG0(id, request, "URL") : nil;
    id str = url ? MSG0(id, url, "absoluteString") : nil;
    return str ? ns_utf8(str) : NULL;
}

/* ---------------------------------------------------------------- */
/* the URL handler (NSURLProtocol subclass)                         */
/* ---------------------------------------------------------------- */

static BOOL p_can_init(id self, SEL cmd, id request) {
    (void)self; (void)cmd;
    return is_redeem_url(request_url(request)) ? YES : NO;
}

static id p_canonical(id self, SEL cmd, id request) {
    (void)self; (void)cmd;
    return request;
}

static void p_start(id self, SEL cmd) {
    (void)cmd;
    void *pool = objc_autoreleasePoolPush();
    id request = MSG0(id, self, "request");
    id url = MSG0(id, request, "URL");
    const char *u = request_url(request);
    char code[128];
    code_from_url(u ? u : "", code, sizeof code);
    char json[512];
    work_out_answer(code, json, sizeof json);
    mlog("redeem: code '%s' -> %s", code, json);

    id client = MSG0(id, self, "client");
    id resp = MSG0(id, CLS("NSHTTPURLResponse"), "alloc");
    resp = ((id(*)(id, SEL, id, long, id, id))objc_msgSend)(resp, S("initWithURL:statusCode:HTTPVersion:headerFields:"), url, 200L,
                                                          CFSTR("HTTP/1.1"),
                                                          MSG2(id, CLS("NSDictionary"), "dictionaryWithObject:forKey:", id,
                                                               CFSTR("application/json"), id, CFSTR("Content-Type")));
    /* 2 = NSURLCacheStorageNotAllowed */
    MSG3(void, client, "URLProtocol:didReceiveResponse:cacheStoragePolicy:", id, self, id, resp, unsigned long, 2UL);
    MSG2(void, client, "URLProtocol:didLoadData:", id, self, id, ns_data((const uint8_t *)json, (int)strlen(json)));
    MSG1(void, client, "URLProtocolDidFinishLoading:", id, self);
    objc_release(resp);
    objc_autoreleasePoolPop(pool);
}

static void p_stop(id self, SEL cmd) {
    (void)self; (void)cmd;
}

void redeem_install(void) {
    Class base = objc_getClass("NSURLProtocol");
    if (!base) {
        mlog("redeem: NSURLProtocol not found; offline codes are off");
        return;
    }
    Class c = objc_allocateClassPair(base, "SMMiniRedeemProtocol", 0);
    if (!c) {
        return;
    }
    Class meta = object_getClass((id)c);
    class_addMethod(meta, S("canInitWithRequest:"), (IMP)p_can_init, "c@:@");
    class_addMethod(meta, S("canonicalRequestForRequest:"), (IMP)p_canonical, "@@:@");
    class_addMethod(c, S("startLoading"), (IMP)p_start, "v@:");
    class_addMethod(c, S("stopLoading"), (IMP)p_stop, "v@:");
    objc_registerClassPair(c);
    BOOL ok = MSG1(BOOL, CLS("NSURLProtocol"), "registerClass:", id, (id)c);
    mlog("redeem: offline codes %s", ok ? "ready" : "could not be turned on");
}
