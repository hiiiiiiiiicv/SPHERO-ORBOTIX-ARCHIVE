/*
 * Bluetooth LE link to a Sphero Mini, through CoreBluetooth: scan, connect,
 * handshake, wake, and a queue that sends one write at a time.
 * Port of MiniLink.java from the Android patch.
 *
 * CoreBluetooth calls back on the mini queue, and everything else here
 * runs there too, so no locking is needed.
 */
#include "mini.h"

#define API_UUID "00010002-574F-4F20-5370-6865726F2121"
#define ANTIDOS_UUID "00020005-574F-4F20-5370-6865726F2121"
#define SUBS_UUID "00020003-574F-4F20-5370-6865726F2121"
static const char HANDSHAKE[] = "usetheforce...band";

#define CB_STATE_POWERED_ON 5
#define PROP_WRITE_NO_RESPONSE 0x04
#define PROP_WRITE 0x08
#define PROP_NOTIFY 0x10
#define PROP_INDICATE 0x20

#define OP_TIMEOUT_MS 1500
/* Flow control. A write without response goes straight into iOS's own
   Bluetooth buffer, and from there it can no longer be replaced by a newer
   joystick or colour update. If commands come faster than the Mini takes
   them, that buffer fills up and the ball runs further and further behind.
   So only a few commands are left waiting for the Mini's reply at once; the
   rest wait in our queue, where a newer one of the same kind replaces them. */
#define REPLY_WINDOW 2
#define REPLY_TIMEOUT_MS 150
#define STATS_EVERY_MS 15000
#define KEEPALIVE_MS 4000
#define CONNECT_TIMEOUT_MS 15000

enum { ST_IDLE, ST_SCANNING, ST_CONNECTING, ST_ONLINE };

dispatch_queue_t mini_queue;

static id delegate_obj;
static id central;
static id peripheral;
static id api_char, anti_char, subs_char;
static char robot_id[64];
static int state = ST_IDLE;
static bool scan_wanted;
static bool ever_online;
static int pending_services;
static long last_write_ms;
static int connect_attempt;

/* ---------------------------------------------------------------- */
/* queue helpers                                                    */
/* ---------------------------------------------------------------- */

typedef struct {
    void (*fn)(void *);
    void *ctx;
} task;

static void run_task(void *p) {
    task *t = (task *)p;
    void *pool = objc_autoreleasePoolPush();
    t->fn(t->ctx);
    objc_autoreleasePoolPop(pool);
    free(t);
}

void mini_async(void (*fn)(void *), void *ctx) {
    task *t = (task *)malloc(sizeof *t);
    t->fn = fn;
    t->ctx = ctx;
    dispatch_async_f(mini_queue, t, run_task);
}

void mini_after(long ms, void (*fn)(void *), void *ctx) {
    task *t = (task *)malloc(sizeof *t);
    t->fn = fn;
    t->ctx = ctx;
    dispatch_after_f(dispatch_time(DISPATCH_TIME_NOW, (int64_t)ms * 1000000ll), mini_queue, t, run_task);
}

const char *link_robot_id(void) {
    return robot_id[0] ? robot_id : NULL;
}

bool link_is_mini(const char *id) {
    return id && robot_id[0] && strcmp(id, robot_id) == 0;
}

/* ---------------------------------------------------------------- */
/* operation queue (one Bluetooth operation in flight at a time)    */
/* ---------------------------------------------------------------- */

enum { OP_WRITE = 1, OP_NOTIFY, OP_DELAY, OP_RUN };

typedef struct op {
    int kind;
    id characteristic;
    uint8_t *bytes;
    int len;
    char tag[8];
    int seq; /* Mini sequence number, or -1 if no reply is expected */
    long delay_ms;
    void (*fn)(void);
    struct op *next;
} op;

static op *ops_head, *ops_tail;
static op *current;
static int op_token;

static struct {
    int seq;
    long sent_ms;
} inflight[REPLY_WINDOW];
static int n_inflight;
static bool retry_pending;

/* numbers for the log, so lag can be told apart from a slow game */
static long stats_since_ms;
static int stat_sent, stat_replaced, stat_waits, stat_timeouts;
static long stat_slowest_reply_ms;

static void op_free(op *o) {
    if (o->characteristic) {
        objc_release(o->characteristic);
    }
    free(o->bytes);
    free(o);
}

static void ops_clear(void) {
    while (ops_head) {
        op *n = ops_head->next;
        op_free(ops_head);
        ops_head = n;
    }
    ops_tail = NULL;
    if (current) {
        op_free(current);
        current = NULL;
    }
    op_token++;
    n_inflight = 0;
}

static void pump(void);

static void enqueue(op *o) {
    if (o->tag[0]) {
        op **pp = &ops_head;
        ops_tail = NULL;
        while (*pp) {
            if (strcmp((*pp)->tag, o->tag) == 0) {
                op *dead = *pp;
                *pp = dead->next;
                op_free(dead);
                stat_replaced++;
            } else {
                ops_tail = *pp;
                pp = &(*pp)->next;
            }
        }
    }
    o->next = NULL;
    if (ops_tail) {
        ops_tail->next = o;
    } else {
        ops_head = o;
    }
    ops_tail = o;
    pump();
}

static op *new_op(int kind) {
    op *o = (op *)calloc(1, sizeof *o);
    o->kind = kind;
    o->seq = -1;
    return o;
}

static void enqueue_write(id ch, const uint8_t *bytes, int len, const char *tag, int seq) {
    op *o = new_op(OP_WRITE);
    o->seq = seq;
    o->characteristic = objc_retain(ch);
    o->bytes = (uint8_t *)malloc(len > 0 ? len : 1);
    memcpy(o->bytes, bytes, len);
    o->len = len;
    if (tag) {
        strncpy(o->tag, tag, sizeof o->tag - 1);
    }
    enqueue(o);
}

static void enqueue_notify(id ch) {
    op *o = new_op(OP_NOTIFY);
    o->characteristic = objc_retain(ch);
    enqueue(o);
}

static void enqueue_delay(long ms) {
    op *o = new_op(OP_DELAY);
    o->delay_ms = ms;
    enqueue(o);
}

static void enqueue_run(void (*fn)(void)) {
    op *o = new_op(OP_RUN);
    o->fn = fn;
    enqueue(o);
}

typedef struct {
    int token;
    bool is_timeout;
} timeout_ctx;

static void on_op_timer(void *p) {
    timeout_ctx *t = (timeout_ctx *)p;
    if (t->token == op_token && current) {
        if (t->is_timeout) {
            mlog("Bluetooth operation timed out; continuing");
        }
        op_free(current);
        current = NULL;
        pump();
    }
    free(t);
}

static void arm_timer(long ms, bool is_timeout) {
    timeout_ctx *t = (timeout_ctx *)malloc(sizeof *t);
    t->token = ++op_token;
    t->is_timeout = is_timeout;
    mini_after(ms, on_op_timer, t);
}

static void op_done(void) {
    if (!current) {
        return;
    }
    op_token++;
    op_free(current);
    current = NULL;
    pump();
}

static void retry_pump(void *ctx) {
    (void)ctx;
    retry_pending = false;
    if (!current) {
        pump();
    }
}

/* one retry timer at a time, however often pump() finds it has to wait */
static void retry_later(long ms) {
    if (retry_pending) {
        return;
    }
    retry_pending = true;
    mini_after(ms < 1 ? 1 : ms, retry_pump, NULL);
}

static void inflight_remove(int i) {
    inflight[i] = inflight[--n_inflight];
}

/* forget commands the Mini never answered, so they do not block the queue */
static void inflight_expire(long now) {
    for (int i = n_inflight - 1; i >= 0; i--) {
        if (now - inflight[i].sent_ms >= REPLY_TIMEOUT_MS) {
            inflight_remove(i);
            stat_timeouts++;
        }
    }
}

/* ms until the oldest command waiting for a reply times out */
static long inflight_wait_ms(long now) {
    long wait = REPLY_TIMEOUT_MS;
    for (int i = 0; i < n_inflight; i++) {
        long left = REPLY_TIMEOUT_MS - (now - inflight[i].sent_ms);
        if (left < wait) wait = left;
    }
    return wait;
}

void link_on_mini_reply(int seq) {
    for (int i = 0; i < n_inflight; i++) {
        if (inflight[i].seq == seq) {
            long took = now_ms() - inflight[i].sent_ms;
            if (took > stat_slowest_reply_ms) stat_slowest_reply_ms = took;
            inflight_remove(i);
            if (!current) {
                pump();
            }
            return;
        }
    }
}

static void put_back(op *o) {
    o->next = ops_head;
    ops_head = o;
    if (!ops_tail) {
        ops_tail = o;
    }
}

static void pump(void) {
    while (!current && ops_head) {
        op *o = ops_head;
        ops_head = o->next;
        if (!ops_head) {
            ops_tail = NULL;
        }
        if (!peripheral) {
            op_free(o);
            ops_clear();
            return;
        }
        switch (o->kind) {
        case OP_RUN:
            o->fn();
            op_free(o);
            continue;
        case OP_DELAY:
            current = o;
            arm_timer(o->delay_ms, false);
            return;
        case OP_WRITE: {
            unsigned long props = MSG0(unsigned long, o->characteristic, "properties");
            /* Same as Android: write without response whenever the Mini allows it.
               Waiting for each write to be confirmed made driving lag. */
            bool with_response = (props & PROP_WRITE_NO_RESPONSE) == 0;
            if (!with_response && o->seq >= 0) {
                long now = now_ms();
                inflight_expire(now);
                if (n_inflight >= REPLY_WINDOW) {
                    /* the Mini is still busy: wait for its reply (or the timeout) */
                    put_back(o);
                    stat_waits++;
                    retry_later(inflight_wait_ms(now));
                    return;
                }
            }
            if (!with_response && MSG1(BOOL, peripheral, "respondsToSelector:", SEL, S("canSendWriteWithoutResponse")) &&
                !MSG0(BOOL, peripheral, "canSendWriteWithoutResponse")) {
                /* iOS's outgoing buffer is full: put it back and try again shortly
                   (or sooner, on peripheralIsReadyToSendWriteWithoutResponse:) */
                put_back(o);
                retry_later(20);
                return;
            }
            MSG3(void, peripheral, "writeValue:forCharacteristic:type:", id, ns_data(o->bytes, o->len), id,
                 o->characteristic, long, with_response ? 0 : 1);
            last_write_ms = now_ms();
            stat_sent++;
            if (!with_response && o->seq >= 0) {
                inflight[n_inflight].seq = o->seq;
                inflight[n_inflight].sent_ms = last_write_ms;
                n_inflight++;
            }
            if (with_response) {
                current = o;
                arm_timer(OP_TIMEOUT_MS, true);
                return;
            }
            op_free(o);
            continue;
        }
        case OP_NOTIFY:
            MSG2(void, peripheral, "setNotifyValue:forCharacteristic:", BOOL, YES, id, o->characteristic);
            current = o;
            arm_timer(OP_TIMEOUT_MS, true);
            return;
        default:
            op_free(o);
            continue;
        }
    }
}

void link_send_mini(int did, int cid, const uint8_t *data, int len, const char *tag) {
    if (!api_char || !peripheral) {
        return;
    }
    uint8_t pkt[2 * 64 + 16];
    if (len > 64) {
        len = 64;
    }
    int n = v2_build(did, cid, data, len, pkt);
    enqueue_write(api_char, pkt, n, tag, v2_last_seq());
}

/* ---------------------------------------------------------------- */
/* scanning                                                         */
/* ---------------------------------------------------------------- */

static void create_central(void);

static void begin_scan(void) {
    create_central();
    if (MSG0(long, central, "state") != CB_STATE_POWERED_ON) {
        mlog("Bluetooth not ready yet (state %ld); will scan when it is", MSG0(long, central, "state"));
        return;
    }
    MSG2(void, central, "scanForPeripheralsWithServices:options:", id, nil, id, nil);
    state = ST_SCANNING;
    mlog("scanning for Sphero Mini");
}

static void end_scan(void) {
    if (central) {
        MSG0(void, central, "stopScan");
    }
}

static void do_start_scan(void *ctx) {
    (void)ctx;
    scan_wanted = true;
    if (state == ST_IDLE) {
        begin_scan();
    }
}

static void do_stop_scan(void *ctx) {
    (void)ctx;
    scan_wanted = false;
    if (state == ST_SCANNING) {
        end_scan();
        state = ST_IDLE;
    }
}

void link_start_scan(void) {
    mini_async(do_start_scan, NULL);
}

void link_stop_scan(void) {
    mini_async(do_stop_scan, NULL);
}

/* ---------------------------------------------------------------- */
/* connecting                                                       */
/* ---------------------------------------------------------------- */

static void close_quietly(void) {
    ops_clear();
    if (api_char) objc_release(api_char);
    if (anti_char) objc_release(anti_char);
    if (subs_char) objc_release(subs_char);
    api_char = anti_char = subs_char = nil;
    if (peripheral) {
        if (central) {
            MSG1(void, central, "cancelPeripheralConnection:", id, peripheral);
        }
        MSG1(void, peripheral, "setDelegate:", id, nil);
        objc_release(peripheral);
        peripheral = nil;
    }
}

static void rescan_later(void *ctx) {
    (void)ctx;
    if (state == ST_IDLE && scan_wanted) {
        begin_scan();
    }
}

static void fail_connect(const char *why) {
    mlog("connect failed: %s", why);
    close_quietly();
    state = ST_IDLE;
    if (robot_id[0]) {
        game_notify(robot_id, N_FAILED_CONNECT);
    }
    if (scan_wanted) {
        mini_after(1500, rescan_later, NULL);
    }
}

static void close_link(bool notify_game) {
    bool was = state == ST_ONLINE || state == ST_CONNECTING;
    close_quietly();
    state = ST_IDLE;
    if (notify_game && was && robot_id[0]) {
        game_notify(robot_id, N_OFFLINE);
        game_notify(robot_id, N_DISCONNECTED);
    }
    vs_on_disconnected();
    if (scan_wanted) {
        mini_after(1500, rescan_later, NULL);
    }
}

static void connect_timeout(void *ctx) {
    int attempt = (int)(long)ctx;
    if (attempt == connect_attempt && state == ST_CONNECTING) {
        fail_connect("connection timed out");
    }
}

static void begin_connect(id p, const char *name) {
    state = ST_CONNECTING;
    ever_online = false;
    connect_attempt++;
    peripheral = objc_retain(p);
    MSG1(void, peripheral, "setDelegate:", id, delegate_obj);
    game_notify(robot_id, N_CONNECTING);
    mlog("connecting to %s (%s)", name, robot_id);
    MSG2(void, central, "connectPeripheral:options:", id, peripheral, id, nil);
    mini_after(CONNECT_TIMEOUT_MS, connect_timeout, (void *)(long)connect_attempt);
}

static void keep_alive(void *ctx);

static int queued_count(void) {
    int n = 0;
    for (op *o = ops_head; o; o = o->next) n++;
    return n;
}

static void schedule_keep_alive(void) {
    mini_after(KEEPALIVE_MS, keep_alive, NULL);
}

static void keep_alive(void *ctx) {
    (void)ctx;
    if (state != ST_ONLINE) {
        return;
    }
    long now = now_ms();
    if (now - last_write_ms > KEEPALIVE_MS - 500) {
        vs_keep_alive();
    }
    if (now - stats_since_ms >= STATS_EVERY_MS) {
        if (stat_waits || stat_timeouts || stat_slowest_reply_ms > 100) {
            mlog("link: %d sent, %d replaced by newer, %d waited for the Mini, %d unanswered, slowest reply %ld ms, %d queued",
                 stat_sent, stat_replaced, stat_waits, stat_timeouts, stat_slowest_reply_ms, queued_count());
        }
        stats_since_ms = now;
        stat_sent = stat_replaced = stat_waits = stat_timeouts = 0;
        stat_slowest_reply_ms = 0;
    }
    schedule_keep_alive();
}

static void go_online(void) {
    if (state != ST_CONNECTING) {
        return;
    }
    state = ST_ONLINE;
    ever_online = true;
    stats_since_ms = now_ms();
    stat_sent = stat_replaced = stat_waits = stat_timeouts = 0;
    stat_slowest_reply_ms = 0;
    vs_on_connected();
    mlog("connected");
    game_notify(robot_id, N_CONNECTED);
    game_notify(robot_id, N_ONLINE);
    schedule_keep_alive();
}

static bool uuid_is(id cbuuid, const char *want) {
    const char *s = ns_utf8(MSG0(id, cbuuid, "UUIDString"));
    if (!s) {
        return false;
    }
    for (int i = 0;; i++) {
        int a = toupper((unsigned char)s[i]), b = toupper((unsigned char)want[i]);
        if (a != b) {
            return false;
        }
        if (!a) {
            return true;
        }
    }
}

static void all_characteristics_found(void) {
    id services = MSG0(id, peripheral, "services");
    unsigned long ns = MSG0(unsigned long, services, "count");
    for (unsigned long i = 0; i < ns; i++) {
        id svc = MSG1(id, services, "objectAtIndex:", unsigned long, i);
        id chars = MSG0(id, svc, "characteristics");
        unsigned long nc = chars ? MSG0(unsigned long, chars, "count") : 0;
        for (unsigned long j = 0; j < nc; j++) {
            id c = MSG1(id, chars, "objectAtIndex:", unsigned long, j);
            id u = MSG0(id, c, "UUID");
            if (uuid_is(u, API_UUID) && !api_char) api_char = objc_retain(c);
            else if (uuid_is(u, ANTIDOS_UUID) && !anti_char) anti_char = objc_retain(c);
            else if (uuid_is(u, SUBS_UUID) && !subs_char) subs_char = objc_retain(c);
        }
    }
    if (!api_char || !anti_char) {
        fail_connect("this does not look like a Sphero Mini (missing characteristics)");
        return;
    }
    v2_parser_reset();
    /* 1. handshake, so the Mini does not hang up on us */
    enqueue_write(anti_char, (const uint8_t *)HANDSHAKE, (int)strlen(HANDSHAKE), NULL, -1);
    /* 2. listen for data coming back */
    enqueue_notify(api_char);
    if (subs_char) {
        unsigned long props = MSG0(unsigned long, subs_char, "properties");
        if (props & (PROP_NOTIFY | PROP_INDICATE)) {
            enqueue_notify(subs_char);
        }
    }
    /* 3. wake the ball (LED and balance system on) */
    enqueue_delay(250);
    uint8_t pkt[32];
    int n = v2_build(0x13, 0x0d, NULL, 0, pkt);
    enqueue_write(api_char, pkt, n, NULL, -1);
    enqueue_delay(400);
    enqueue_run(go_online);
}

/* ---------------------------------------------------------------- */
/* CoreBluetooth delegate (a class made at runtime)                 */
/* ---------------------------------------------------------------- */

#define POOL_BEGIN void *pool_ = objc_autoreleasePoolPush();
#define POOL_END objc_autoreleasePoolPop(pool_);

static void d_update_state(id self, SEL cmd, id c) {
    (void)self; (void)cmd;
    POOL_BEGIN
    long st = MSG0(long, c, "state");
    mlog("Bluetooth state %ld", st);
    if (st == CB_STATE_POWERED_ON && scan_wanted && state == ST_IDLE) {
        begin_scan();
    } else if (st != CB_STATE_POWERED_ON && state != ST_IDLE) {
        close_link(true);
    }
    POOL_END
}

static const char *peripheral_name(id p, id adv) {
    const char *name = ns_utf8(MSG0(id, p, "name"));
    if (!name && adv && CBAdvertisementDataLocalNameKey) {
        name = ns_utf8(MSG1(id, adv, "objectForKey:", id, CBAdvertisementDataLocalNameKey));
    }
    return name;
}

static void d_discover(id self, SEL cmd, id c, id p, id adv, id rssi) {
    (void)self; (void)cmd; (void)c;
    POOL_BEGIN
    if (state == ST_SCANNING) {
        const char *name = peripheral_name(p, adv);
        if (name && strncmp(name, "SM-", 3) == 0) {
            const char *uuid = ns_utf8(MSG0(id, MSG0(id, p, "identifier"), "UUIDString"));
            mlog("found %s %s rssi=%ld", name, uuid ? uuid : "?", rssi ? MSG0(long, rssi, "longValue") : 0);
            end_scan();
            snprintf(robot_id, sizeof robot_id, "%s", uuid ? uuid : "SpheroMini");
            begin_connect(p, name);
        }
    }
    POOL_END
}

static void d_connect(id self, SEL cmd, id c, id p) {
    (void)self; (void)cmd; (void)c;
    POOL_BEGIN
    if (p == peripheral) {
        mlog("Bluetooth connected; looking for services");
        MSG1(void, p, "discoverServices:", id, nil);
    }
    POOL_END
}

static void d_fail(id self, SEL cmd, id c, id p, id error) {
    (void)self; (void)cmd; (void)c; (void)error;
    POOL_BEGIN
    if (p == peripheral) {
        fail_connect("could not connect");
    }
    POOL_END
}

static void d_disconnect(id self, SEL cmd, id c, id p, id error) {
    (void)self; (void)cmd; (void)c; (void)error;
    POOL_BEGIN
    if (p == peripheral) {
        if (state == ST_CONNECTING && !ever_online) {
            fail_connect("Mini dropped the connection");
        } else {
            mlog("disconnected");
            close_link(true);
        }
    }
    POOL_END
}

static void d_services(id self, SEL cmd, id p, id error) {
    (void)self; (void)cmd;
    POOL_BEGIN
    if (p == peripheral) {
        if (error) {
            fail_connect("service discovery failed");
        } else {
            id services = MSG0(id, p, "services");
            unsigned long n = services ? MSG0(unsigned long, services, "count") : 0;
            pending_services = (int)n;
            mlog("%lu services; looking for characteristics", n);
            if (n == 0) {
                fail_connect("no services");
            }
            for (unsigned long i = 0; i < n; i++) {
                id svc = MSG1(id, services, "objectAtIndex:", unsigned long, i);
                MSG2(void, p, "discoverCharacteristics:forService:", id, nil, id, svc);
            }
        }
    }
    POOL_END
}

static void d_chars(id self, SEL cmd, id p, id svc, id error) {
    (void)self; (void)cmd; (void)svc; (void)error;
    POOL_BEGIN
    if (p == peripheral && pending_services > 0 && --pending_services == 0) {
        all_characteristics_found();
    }
    POOL_END
}

static void d_value(id self, SEL cmd, id p, id ch, id error) {
    (void)self; (void)cmd;
    POOL_BEGIN
    if (p == peripheral && !error) {
        id data = MSG0(id, ch, "value");
        if (data) {
            const uint8_t *b = MSG0(const uint8_t *, data, "bytes");
            unsigned long n = MSG0(unsigned long, data, "length");
            if (b && n) {
                v2_parser_push(b, (int)n);
            }
        }
    }
    POOL_END
}

static void d_write(id self, SEL cmd, id p, id ch, id error) {
    (void)self; (void)cmd; (void)ch;
    POOL_BEGIN
    if (p == peripheral) {
        if (error) {
            mlog("a write to the Mini failed");
        }
        op_done();
    }
    POOL_END
}

static void d_notify(id self, SEL cmd, id p, id ch, id error) {
    (void)self; (void)cmd; (void)ch;
    POOL_BEGIN
    if (p == peripheral) {
        if (error) {
            mlog("could not turn on notifications");
        }
        op_done();
    }
    POOL_END
}

static void d_ready(id self, SEL cmd, id p) {
    (void)self; (void)cmd;
    POOL_BEGIN
    if (p == peripheral && !current) {
        pump();
    }
    POOL_END
}

static Class delegate_class(void) {
    Class existing = objc_getClass("SMMiniBluetoothDelegate");
    if (existing) {
        return existing;
    }
    Class c = objc_allocateClassPair(objc_getClass("NSObject"), "SMMiniBluetoothDelegate", 0);
    class_addMethod(c, S("centralManagerDidUpdateState:"), (IMP)d_update_state, "v@:@");
    class_addMethod(c, S("centralManager:didDiscoverPeripheral:advertisementData:RSSI:"), (IMP)d_discover, "v@:@@@@");
    class_addMethod(c, S("centralManager:didConnectPeripheral:"), (IMP)d_connect, "v@:@@");
    class_addMethod(c, S("centralManager:didFailToConnectPeripheral:error:"), (IMP)d_fail, "v@:@@@");
    class_addMethod(c, S("centralManager:didDisconnectPeripheral:error:"), (IMP)d_disconnect, "v@:@@@");
    class_addMethod(c, S("peripheral:didDiscoverServices:"), (IMP)d_services, "v@:@@");
    class_addMethod(c, S("peripheral:didDiscoverCharacteristicsForService:error:"), (IMP)d_chars, "v@:@@@");
    class_addMethod(c, S("peripheral:didUpdateValueForCharacteristic:error:"), (IMP)d_value, "v@:@@@");
    class_addMethod(c, S("peripheral:didWriteValueForCharacteristic:error:"), (IMP)d_write, "v@:@@@");
    class_addMethod(c, S("peripheral:didUpdateNotificationStateForCharacteristic:error:"), (IMP)d_notify, "v@:@@@");
    class_addMethod(c, S("peripheralIsReadyToSendWriteWithoutResponse:"), (IMP)d_ready, "v@:@");
    Protocol *pc = objc_getProtocol("CBCentralManagerDelegate");
    if (pc) class_addProtocol(c, pc);
    Protocol *pp = objc_getProtocol("CBPeripheralDelegate");
    if (pp) class_addProtocol(c, pp);
    objc_registerClassPair(c);
    return c;
}

static void create_central(void) {
    if (central) {
        return;
    }
    delegate_obj = MSG0(id, MSG0(id, (id)delegate_class(), "alloc"), "init");
    id alloc = MSG0(id, CLS("CBCentralManager"), "alloc");
    central = MSG3(id, alloc, "initWithDelegate:queue:options:", id, delegate_obj, void *, mini_queue, id, nil);
    mlog("Bluetooth manager created");
}

/* ---------------------------------------------------------------- */
/* called from the game (via hooks.c)                               */
/* ---------------------------------------------------------------- */

static void do_disconnect(void *ctx) {
    (void)ctx;
    mlog("disconnect requested by game");
    close_link(true);
}

void link_disconnect(void) {
    mini_async(do_disconnect, NULL);
}

static void sleep_then_close(void *ctx) {
    (void)ctx;
    close_link(true);
}

static void do_sleep(void *ctx) {
    (void)ctx;
    if (state != ST_ONLINE) {
        return;
    }
    mlog("sleep: sending sleep to Mini");
    link_send_mini(0x13, 0x01, NULL, 0, NULL);
    mini_after(800, sleep_then_close, NULL);
}

void link_sleep_and_disconnect(void) {
    mini_async(do_sleep, NULL);
}
