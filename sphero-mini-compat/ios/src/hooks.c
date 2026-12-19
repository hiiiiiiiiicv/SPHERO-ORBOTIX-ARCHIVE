/*
 * Hooks into the iOS Sphero app's native bridge (RKUNBridge / FKUnityBridge
 * and RobotKit's discovery agents). Objective-C methods are swapped at load
 * time; the app's own code is not changed.
 *
 *  - Discovery (start/stop) also scans for a Sphero Mini. RKRobotDiscoveryAgentLE
 *    is a proxy, so the agent class behind it (RKRobotDiscoveryAgent) is hooked.
 *  - -[RKUNBridge getRobotForId:] returns a stand-in robot object for the
 *    Mini. Every bridge function the game calls (send command, disconnect,
 *    serial number, sleep) looks the robot up this way first, so the
 *    stand-in receives them and passes them to the virtual Sphero.
 *  - The firmware bridge says "up to date" for the Mini and does nothing
 *    else: nothing is ever flashed to it.
 *  - Sphero's soul server (developer.gosphero.com/api/v1/spheros/...) is
 *    shut down. The app's soul download is pointed at a local address that
 *    refuses at once, so the game gets an error straight away and uses its
 *    built-in default soul, instead of waiting on a dead server.
 *  - Redeem codes are answered offline (redeem.c), because Sphero's code
 *    server is gone too.
 *  - Replies go back through the callbacks the game registered with
 *    RKUNBridge / FKUnityBridge, on the main thread.
 */
#include "mini.h"

static id mini_robot; /* the stand-in robot object */

/* diagnostics: the first commands and replies are logged in full */
#define TRACE_LIMIT 120
static int traced_cmds, traced_replies, traced_misses;

typedef void (*notify_fn)(const char *id, int id_len, int model, uint8_t type);
typedef void (*response_fn)(const char *id, int id_len, uint8_t code, uint8_t did, uint8_t cid, const uint8_t *data, int len);
typedef void (*async_fn)(const char *id, int id_len, uint8_t did, uint8_t cid, const uint8_t *data, int len);
typedef void (*fw_notify_fn)(const char *id, int id_len, uint8_t notification);

/* ---------------------------------------------------------------- */
/* back to the game, on the main thread                             */
/* ---------------------------------------------------------------- */

enum { G_NOTIFY, G_RESPONSE, G_ASYNC, G_FIRMWARE };

typedef struct {
    int kind;
    char id[64];
    int a, b, c, d;
    int len;
    uint8_t data[];
} game_msg;

static id rk_bridge(void) {
    return MSG0(id, CLS("RKUNBridge"), "sharedBridge");
}

static void deliver(void *p) {
    game_msg *m = (game_msg *)p;
    void *pool = objc_autoreleasePoolPush();
    int idlen = (int)strlen(m->id);
    switch (m->kind) {
    case G_NOTIFY: {
        notify_fn f = MSG0(notify_fn, rk_bridge(), "receiveNotificationCallback");
        mlog("-> game: state %d for %s%s", m->b, m->id, f ? "" : " (NO CALLBACK REGISTERED)");
        if (f) f(m->id, idlen, m->a, (uint8_t)m->b);
        break;
    }
    case G_RESPONSE: {
        response_fn f = MSG0(response_fn, rk_bridge(), "receiveResponseCallback");
        if (!f) mlog("-> game: reply %02x/%02x dropped, NO CALLBACK REGISTERED", m->b, m->c);
        else if (traced_replies++ < TRACE_LIMIT)
            mlog("-> game: reply %02x/%02x code %d, %d bytes: %s", m->b, m->c, m->a, m->len, mhex(m->data, m->len));
        if (f) f(m->id, idlen, (uint8_t)m->a, (uint8_t)m->b, (uint8_t)m->c, m->data, m->len);
        break;
    }
    case G_ASYNC: {
        async_fn f = MSG0(async_fn, rk_bridge(), "receiveAsyncMessageCallback");
        if (!f) mlog("-> game: async %02x dropped, NO CALLBACK REGISTERED", m->a);
        if (f) f(m->id, idlen, (uint8_t)m->a, (uint8_t)m->b, m->data, m->len);
        break;
    }
    case G_FIRMWARE: {
        id fk = MSG0(id, CLS("FKUnityBridge"), "sharedBridge");
        fw_notify_fn f = MSG0(fw_notify_fn, fk, "firmwareBridgeNotificationCallback");
        mlog("-> game: firmware notification %d for %s%s", m->a, m->id, f ? "" : " (NO CALLBACK REGISTERED)");
        if (f) f(m->id, idlen, (uint8_t)m->a);
        break;
    }
    }
    objc_autoreleasePoolPop(pool);
    free(m);
}

static game_msg *new_msg(int kind, const char *robot, const uint8_t *data, int len) {
    if (len < 0) len = 0;
    game_msg *m = (game_msg *)calloc(1, sizeof *m + len + 1);
    m->kind = kind;
    snprintf(m->id, sizeof m->id, "%s", robot ? robot : "");
    if (data && len) memcpy(m->data, data, len);
    m->len = len;
    return m;
}

void game_notify(const char *robot, uint8_t st) {
    game_msg *m = new_msg(G_NOTIFY, robot, NULL, 0);
    m->a = GAME_MODEL_SPHERO;
    m->b = st;
    dispatch_async_f(MAIN_QUEUE, m, deliver);
}

void game_respond(const char *robot, int code, int did, int cid, const uint8_t *data, int len) {
    game_msg *m = new_msg(G_RESPONSE, robot, data, len);
    m->a = code;
    m->b = did;
    m->c = cid;
    dispatch_async_f(MAIN_QUEUE, m, deliver);
}

void game_async(const char *robot, int did, int cid, const uint8_t *data, int len) {
    game_msg *m = new_msg(G_ASYNC, robot, data, len);
    m->a = did;
    m->b = cid;
    dispatch_async_f(MAIN_QUEUE, m, deliver);
}

static void game_firmware_notify(const char *robot, int notification) {
    game_msg *m = new_msg(G_FIRMWARE, robot, NULL, 0);
    m->a = notification;
    dispatch_async_f(MAIN_QUEUE, m, deliver);
}

/* ---------------------------------------------------------------- */
/* the stand-in robot                                               */
/* ---------------------------------------------------------------- */

typedef struct {
    int flags, did, cid, len;
    uint8_t data[];
} cmd_msg;

static void run_cmd(void *p) {
    cmd_msg *c = (cmd_msg *)p;
    vs_handle_game_command(c->flags, c->did, c->cid, c->data, c->len);
    free(c);
}

static void r_send_command(id self, SEL cmd, id command) {
    (void)self; (void)cmd;
    if (!command) return;
    int did = MSG0(uint8_t, command, "deviceId");
    int cid = MSG0(uint8_t, command, "commandId");
    BOOL rr = MSG0(BOOL, command, "requestsResponse");
    id data = MSG0(id, command, "data");
    int len = data ? (int)MSG0(unsigned long, data, "length") : 0;
    const uint8_t *bytes = data ? MSG0(const uint8_t *, data, "bytes") : NULL;
    cmd_msg *c = (cmd_msg *)malloc(sizeof *c + len + 1);
    c->flags = rr ? 1 : 0;
    c->did = did;
    c->cid = cid;
    c->len = len;
    if (bytes && len) memcpy(c->data, bytes, len);
    if (traced_cmds++ < TRACE_LIMIT)
        mlog("game -> %02x/%02x%s, %d bytes: %s", did, cid, rr ? " (wants reply)" : "", len, mhex(c->data, len));
    mini_async(run_cmd, c);
}

static void r_disconnect(id self, SEL cmd) {
    (void)self; (void)cmd;
    link_disconnect();
}

static void r_sleep(id self, SEL cmd, long arg) {
    (void)self; (void)cmd; (void)arg;
    link_sleep_and_disconnect();
}

static id r_serial(id self, SEL cmd) {
    (void)self; (void)cmd;
    return ns_string(link_robot_id() ? link_robot_id() : "SpheroMini");
}

static id r_name(id self, SEL cmd) {
    (void)self; (void)cmd;
    return CFSTR("Sphero Mini");
}

/* Anything else the app asks the stand-in robot is logged and answered
 * with 0 / nil, instead of crashing on an unknown selector. */
static id r_method_sig(id self, SEL cmd, SEL sel) {
    (void)self; (void)cmd; (void)sel;
    return MSG1(id, CLS("NSMethodSignature"), "signatureWithObjCTypes:", const char *, "@@:");
}

static void r_forward(id self, SEL cmd, id invocation) {
    (void)self; (void)cmd;
    SEL sel = MSG0(SEL, invocation, "selector");
    mlog("stand-in robot ignored -%s", sel_getName(sel));
}

static Class robot_class(void) {
    Class c = objc_allocateClassPair(objc_getClass("NSObject"), "SMMiniRobot", 0);
    class_addMethod(c, S("sendCommand:"), (IMP)r_send_command, "v@:@");
    class_addMethod(c, S("disconnect"), (IMP)r_disconnect, "v@:");
    class_addMethod(c, S("sleep:"), (IMP)r_sleep, "v@:q");
    class_addMethod(c, S("sleep"), (IMP)r_disconnect, "v@:");
    class_addMethod(c, S("serialNumber"), (IMP)r_serial, "@@:");
    class_addMethod(c, S("identifier"), (IMP)r_serial, "@@:");
    class_addMethod(c, S("name"), (IMP)r_name, "@@:");
    class_addMethod(c, S("methodSignatureForSelector:"), (IMP)r_method_sig, "@@::");
    class_addMethod(c, S("forwardInvocation:"), (IMP)r_forward, "v@:@");
    objc_registerClassPair(c);
    return c;
}

/* ---------------------------------------------------------------- */
/* hooks                                                            */
/* ---------------------------------------------------------------- */

static IMP hook(const char *cls, const char *sel, IMP repl) {
    Class c = objc_getClass(cls);
    if (!c) {
        mlog("hook: class %s not found", cls);
        return NULL;
    }
    Method m = class_getInstanceMethod(c, S(sel));
    if (!m) {
        mlog("hook: %s %s not found", cls, sel);
        return NULL;
    }
    IMP orig = method_getImplementation(m);
    /* add to this class (it may only inherit the method), else replace */
    if (!class_addMethod(c, S(sel), repl, method_getTypeEncoding(m))) {
        method_setImplementation(m, repl);
    }
    mlog("hooked %s %s", cls, sel);
    return orig;
}

static IMP orig_get_robot;
static id h_get_robot(id self, SEL cmd, id rid) {
    const char *r = rid ? ns_utf8(rid) : NULL;
    if (r && link_is_mini(r)) {
        return mini_robot;
    }
    if (link_robot_id() && traced_misses++ < 20)
        mlog("lookup for robot '%s' is not the Mini ('%s')", r ? r : "(nil)", link_robot_id());
    return ((id(*)(id, SEL, id))orig_get_robot)(self, cmd, rid);
}

static IMP orig_le_start, orig_le_stop, orig_classic_start, orig_classic_stop;

static BOOL h_le_start(id self, SEL cmd) {
    link_start_scan();
    return orig_le_start ? ((BOOL(*)(id, SEL))orig_le_start)(self, cmd) : YES;
}

static void h_le_stop(id self, SEL cmd) {
    link_stop_scan();
    if (orig_le_stop) ((void (*)(id, SEL))orig_le_stop)(self, cmd);
}

static BOOL h_classic_start(id self, SEL cmd) {
    link_start_scan();
    return orig_classic_start ? ((BOOL(*)(id, SEL))orig_classic_start)(self, cmd) : YES;
}

static void h_classic_stop(id self, SEL cmd) {
    link_stop_scan();
    if (orig_classic_stop) ((void (*)(id, SEL))orig_classic_stop)(self, cmd);
}

/* firmware: never touch the Mini */
static IMP orig_fw_check, orig_fw_flash, orig_fw_code, orig_fw_path, orig_fw_version;

static void h_fw_check(id self, SEL cmd, id rid, BOOL remote) {
    const char *r = ns_utf8(rid);
    if (link_is_mini(r)) {
        mlog("firmware check for Mini -> up to date");
        game_firmware_notify(r, 1); /* 1 = up to date */
        return;
    }
    ((void (*)(id, SEL, id, BOOL))orig_fw_check)(self, cmd, rid, remote);
}

static void h_fw_flash(id self, SEL cmd, id rid, BOOL remote) {
    if (link_is_mini(ns_utf8(rid))) {
        mlog("blocked a firmware flash for the Mini");
        return;
    }
    ((void (*)(id, SEL, id, BOOL))orig_fw_flash)(self, cmd, rid, remote);
}

static void h_fw_code(id self, SEL cmd, id code, id rid) {
    if (link_is_mini(ns_utf8(rid))) return;
    ((void (*)(id, SEL, id, id))orig_fw_code)(self, cmd, code, rid);
}

static void h_fw_path(id self, SEL cmd, id path, id rid) {
    if (link_is_mini(ns_utf8(rid))) return;
    ((void (*)(id, SEL, id, id))orig_fw_path)(self, cmd, path, rid);
}

static id h_fw_version(id self, SEL cmd, id rid) {
    if (link_is_mini(ns_utf8(rid))) return CFSTR("");
    return ((id(*)(id, SEL, id))orig_fw_version)(self, cmd, rid);
}

/* ---------------------------------------------------------------- */
/* web requests (Unity WWW)                                         */
/* ---------------------------------------------------------------- */

#define DEAD_SOUL_SERVER "://developer.gosphero.com/api/v1/spheros/"
#define FAIL_FAST_URL "https://127.0.0.1:1/sphero-soul-server-is-offline"

static IMP orig_www_request;
static int traced_urls;

static id h_www_request(id self, SEL cmd, id method, id url, id headers) {
    id str = nil;
    if (url && MSG1(BOOL, url, "isKindOfClass:", id, CLS("NSURL"))) {
        str = MSG0(id, url, "absoluteString");
    } else if (url && MSG1(BOOL, url, "isKindOfClass:", id, CLS("NSString"))) {
        str = url;
    }
    const char *u = str ? ns_utf8(str) : NULL;
    if (u && strstr(u, DEAD_SOUL_SERVER)) {
        mlog("web: soul server request (%s) -> fails at once; the game uses its default soul", ns_utf8(method));
        id fail = ns_string(FAIL_FAST_URL);
        if (str == url) {
            url = fail;
        } else {
            url = MSG1(id, CLS("NSURL"), "URLWithString:", id, fail);
        }
    } else if (u && traced_urls++ < 20) {
        /* host and path only: query strings are cut off */
        char buf[200];
        snprintf(buf, sizeof buf, "%s", u);
        char *q = strchr(buf, '?');
        if (q) *q = 0;
        mlog("web: %s %s", ns_utf8(method), buf);
    }
    return ((id(*)(id, SEL, id, id, id))orig_www_request)(self, cmd, method, url, headers);
}

static IMP hook_class_method(const char *cls, const char *sel, IMP repl) {
    Class meta = objc_getMetaClass(cls);
    Method m = meta ? class_getClassMethod(objc_getClass(cls), S(sel)) : NULL;
    if (!m) {
        mlog("hook: +[%s %s] not found", cls, sel);
        return NULL;
    }
    IMP orig = method_getImplementation(m);
    if (!class_addMethod(meta, S(sel), repl, method_getTypeEncoding(m))) {
        method_setImplementation(m, repl);
    }
    mlog("hooked +%s %s", cls, sel);
    return orig;
}

__attribute__((constructor)) static void mini_init(void) {
    void *pool = objc_autoreleasePoolPush();
    mlog_init();
    mini_queue = dispatch_queue_create("sphero.mini", NULL);
    mini_robot = MSG0(id, MSG0(id, (id)robot_class(), "alloc"), "init");

    orig_get_robot = hook("RKUNBridge", "getRobotForId:", (IMP)h_get_robot);
    orig_le_start = hook("RKRobotDiscoveryAgent", "startDiscovery", (IMP)h_le_start);
    orig_le_stop = hook("RKRobotDiscoveryAgent", "stopDiscovery", (IMP)h_le_stop);
    orig_classic_start = hook("RKDiscoveryAgentClassic", "startDiscovery", (IMP)h_classic_start);
    orig_classic_stop = hook("RKDiscoveryAgentClassic", "stopDiscovery", (IMP)h_classic_stop);
    orig_fw_check = hook("FKUnityBridge", "checkForUpdate:useRemote:", (IMP)h_fw_check);
    orig_fw_flash = hook("FKUnityBridge", "flashLatestImage:useRemote:", (IMP)h_fw_flash);
    orig_fw_code = hook("FKUnityBridge", "setAccessCode:forRobot:", (IMP)h_fw_code);
    orig_fw_path = hook("FKUnityBridge", "setLocalFirmwareVersioningPath:forRobot:", (IMP)h_fw_path);
    orig_fw_version = hook("FKUnityBridge", "getUpdateVersionForRobot:", (IMP)h_fw_version);
    orig_www_request = hook_class_method("UnityWWWRequestDefaultProvider", "allocRequestForHTTPMethod:url:headers:", (IMP)h_www_request);
    redeem_install();
    mlog("Sphero Mini support ready (iOS)");
    objc_autoreleasePoolPop(pool);
}
