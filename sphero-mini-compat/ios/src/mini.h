/*
 * Sphero Mini support for the iOS Sphero app (3.5.5).
 *
 * Built without Apple's SDK: everything the code needs from the system is
 * declared here by hand, and Objective-C is used through the runtime
 * functions (objc_msgSend and friends) from plain C.
 */
#ifndef MINI_H
#define MINI_H

#include <stdint.h>
#include <stddef.h>
#include <stdarg.h>
#include <stdbool.h>

/* ---- C library ---- */
void *malloc(size_t);
void *calloc(size_t, size_t);
void *realloc(void *, size_t);
void free(void *);
void *memcpy(void *, const void *, size_t);
void *memmove(void *, const void *, size_t);
void *memset(void *, int, size_t);
int memcmp(const void *, const void *, size_t);
size_t strlen(const char *);
char *strstr(const char *, const char *);
char *strchr(const char *, int);
int strcmp(const char *, const char *);
int strncmp(const char *, const char *, size_t);
char *strncpy(char *, const char *, size_t);
int snprintf(char *, size_t, const char *, ...);
int vsnprintf(char *, size_t, const char *, va_list);
int toupper(int);
typedef struct FILE FILE;
FILE *fopen(const char *, const char *);
int fclose(FILE *);
int fputs(const char *, FILE *);
int fflush(FILE *);
double sqrt(double);
float roundf(float);
int usleep(unsigned int);
uint64_t mach_absolute_time(void);
typedef struct { uint32_t numer, denom; } mach_timebase_info_data_t;
int mach_timebase_info(mach_timebase_info_data_t *);
typedef long time_t;
time_t time(time_t *);
struct tm { int tm_sec, tm_min, tm_hour, tm_mday, tm_mon, tm_year, tm_wday, tm_yday, tm_isdst; long tm_gmtoff; char *tm_zone; };
struct tm *localtime_r(const time_t *, struct tm *);
struct timeval { long tv_sec; int tv_usec; };
int gettimeofday(struct timeval *, void *);

/* ---- pthreads ---- */
typedef struct { long sig; char opaque[56]; } pthread_mutex_t;
int pthread_mutex_init(pthread_mutex_t *, const void *);
int pthread_mutex_lock(pthread_mutex_t *);
int pthread_mutex_unlock(pthread_mutex_t *);
typedef struct _opaque_pthread_t *pthread_t;
int pthread_create(pthread_t *, const void *, void *(*)(void *), void *);
int pthread_detach(pthread_t);
uint32_t arc4random_uniform(uint32_t);

/* ---- libdispatch ---- */
typedef struct dispatch_queue_s *dispatch_queue_t;
typedef uint64_t dispatch_time_t;
typedef void (*dispatch_function_t)(void *);
extern struct dispatch_queue_s _dispatch_main_q;
#define MAIN_QUEUE (&_dispatch_main_q)
#define DISPATCH_TIME_NOW 0ull
dispatch_queue_t dispatch_queue_create(const char *, void *);
void dispatch_async_f(dispatch_queue_t, void *, dispatch_function_t);
void dispatch_after_f(dispatch_time_t, dispatch_queue_t, void *, dispatch_function_t);
dispatch_time_t dispatch_time(dispatch_time_t, int64_t);

/* ---- Objective-C runtime ---- */
typedef struct objc_object *id;
typedef struct objc_selector *SEL;
typedef struct objc_class *Class;
typedef struct objc_method *Method;
typedef struct objc_protocol Protocol;
typedef void (*IMP)(void);
typedef signed char BOOL;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
Class objc_getClass(const char *);
Class objc_getMetaClass(const char *);
SEL sel_registerName(const char *);
const char *sel_getName(SEL);
void objc_msgSend(void);
Method class_getInstanceMethod(Class, SEL);
Method class_getClassMethod(Class, SEL);
IMP method_getImplementation(Method);
IMP method_setImplementation(Method, IMP);
const char *method_getTypeEncoding(Method);
BOOL class_addMethod(Class, SEL, IMP, const char *);
Class objc_allocateClassPair(Class, const char *, size_t);
void objc_registerClassPair(Class);
BOOL class_addProtocol(Class, Protocol *);
Protocol *objc_getProtocol(const char *);
Class object_getClass(id);
id objc_retain(id);
void objc_release(id);
void *objc_autoreleasePoolPush(void);
void objc_autoreleasePoolPop(void *);

/* Typed objc_msgSend: arm64 needs the exact prototype (never a varargs cast). */
#define S(name) sel_registerName(name)
#define MSG0(R, o, s) ((R(*)(id, SEL))objc_msgSend)((id)(o), S(s))
#define MSG1(R, o, s, T1, a) ((R(*)(id, SEL, T1))objc_msgSend)((id)(o), S(s), a)
#define MSG2(R, o, s, T1, a, T2, b) ((R(*)(id, SEL, T1, T2))objc_msgSend)((id)(o), S(s), a, b)
#define MSG3(R, o, s, T1, a, T2, b, T3, c) ((R(*)(id, SEL, T1, T2, T3))objc_msgSend)((id)(o), S(s), a, b, c)
#define CLS(name) ((id)objc_getClass(name))

/* ---- Foundation / CoreFoundation ---- */
typedef const struct __CFString *CFStringRef;
#define CFSTR(s) ((id)__builtin___CFStringMakeConstantString(s))
void NSLog(id format, ...);
id NSHomeDirectory(void);
extern id CBAdvertisementDataLocalNameKey;

id ns_string(const char *utf8);            /* autoreleased NSString */
const char *ns_utf8(id string);            /* NULL-safe */
id ns_data(const uint8_t *bytes, int len); /* autoreleased NSData */

/* ---- logging (log.c) ---- */
void mlog(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void mlog_init(void);
const char *mhex(const uint8_t *d, int n); /* small rotating buffers, for logging only */

/* ---- time ---- */
long now_ms(void);

/* ---- Sphero Mini packets (v2packet.c) ---- */
typedef struct {
    int flags, did, cid, seq, error;
    int plen;
    uint8_t payload[512];
} v2_in;
int v2_build(int did, int cid, const uint8_t *data, int len, uint8_t *out); /* out: 2*len+16 bytes */
int v2_last_seq(void); /* sequence number of the packet v2_build made last */
void v2_parser_reset(void);
void v2_parser_push(const uint8_t *bytes, int n);

/* ---- Bluetooth link to the Mini (link.c). All on the mini queue. ---- */
extern dispatch_queue_t mini_queue;
enum { N_CONNECTING = 0, N_CONNECTED = 1, N_ONLINE = 2, N_OFFLINE = 3, N_DISCONNECTED = 4, N_FAILED_CONNECT = 5 };
#define GAME_MODEL_SPHERO 3
void mini_async(void (*fn)(void *), void *ctx);
void mini_after(long ms, void (*fn)(void *), void *ctx);
void link_start_scan(void);
void link_stop_scan(void);
void link_disconnect(void);
void link_sleep_and_disconnect(void);
void link_send_mini(int did, int cid, const uint8_t *data, int len, const char *tag);
void link_on_mini_reply(int seq); /* the Mini answered the command with this sequence number */
const char *link_robot_id(void); /* NULL when no Mini */
bool link_is_mini(const char *robot_id);

/* ---- virtual Sphero 2.0 (vsphero.c). On the mini queue. ---- */
void vs_handle_game_command(int flags, int did, int cid, const uint8_t *data, int len);
void vs_on_mini_packet(const v2_in *p);
void vs_on_connected(void);
void vs_on_disconnected(void);
void vs_keep_alive(void);

/* ---- tricks: macros and orbBasic (tricks.c). Started/stopped on the mini queue. ---- */
typedef struct {
    volatile int sd1, sd2, spd1, spd2, loop_count; /* v1 macro system values */
} macro_params;
void trick_run_macro(const uint8_t *body, int len, int flags, macro_params *params);
void trick_run_basic(const char *src, int len, int start_line);
void trick_stop_all(void);
void trick_stop_macro(void);
void trick_stop_basic(void);
bool trick_macro_running(void);

/* What tricks do to the ball and read from it (vsphero.c). Safe from trick threads.
   Headings 0-359 degrees, speeds 0-255. */
void host_rgb(int r, int g, int b);
void host_back_led(int value);
void host_roll(int speed, int heading); /* speed 0 just turns to face heading */
void host_raw(int left_mode, int left_speed, int right_mode, int right_speed);
void host_stabilization(bool on);
void host_print(const char *text);
void host_error(const char *text);
int host_red(void);
int host_green(void);
int host_blue(void);
int host_speed(void);   /* commanded */
int host_heading(void); /* commanded */
bool host_stabilized(void);
int host_measured_speed_cms(void);
int host_yaw(void);      /* 0-359 */
int host_pitch(void);    /* -180..180 */
int host_roll_deg(void); /* -180..180 */
int host_accel_mg(int axis);
int host_accel_one_mg(void);
int host_pos_cm(int axis);

/* ---- offline redeem codes (redeem.c) ---- */
void redeem_install(void);

/* ---- back to the game (hooks.c). Safe from any thread. ---- */
void game_notify(const char *robot_id, uint8_t state);
void game_respond(const char *robot_id, int code, int did, int cid, const uint8_t *data, int len);
void game_async(const char *robot_id, int did, int cid, const uint8_t *data, int len);

#endif
