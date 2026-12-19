/*
 * Logging: NSLog (visible in the Console app on a Mac) and a text file in
 * the app's Documents folder, which the Files app shows under
 * On My iPhone > Sphero (the patch turns on file sharing for the app).
 */
#include "mini.h"

static FILE *log_file;
static pthread_mutex_t log_lock;
static bool log_ready;

static uint8_t hexbufs[4][200];
static int hexnext;

long now_ms(void) {
    static mach_timebase_info_data_t tb;
    if (tb.denom == 0) {
        mach_timebase_info(&tb);
    }
    uint64_t t = mach_absolute_time();
    return (long)(t * tb.numer / tb.denom / 1000000ull);
}

id ns_string(const char *utf8) {
    if (!utf8) {
        return nil;
    }
    return MSG1(id, CLS("NSString"), "stringWithUTF8String:", const char *, utf8);
}

const char *ns_utf8(id string) {
    if (!string) {
        return NULL;
    }
    return MSG0(const char *, string, "UTF8String");
}

id ns_data(const uint8_t *bytes, int len) {
    return MSG2(id, CLS("NSData"), "dataWithBytes:length:", const void *, bytes, unsigned long, (unsigned long)len);
}

void mlog_init(void) {
    if (log_ready) {
        return;
    }
    pthread_mutex_init(&log_lock, NULL);
    log_ready = true;
    const char *home = ns_utf8(NSHomeDirectory());
    if (home) {
        char path[1024];
        snprintf(path, sizeof path, "%s/Documents/sphero-mini-log.txt", home);
        log_file = fopen(path, "a");
    }
    mlog("---- app started ---- log file: %s", log_file ? "yes" : "no");
}

void mlog(const char *fmt, ...) {
    char msg[1024];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(msg, sizeof msg, fmt, ap);
    va_end(ap);
    NSLog(CFSTR("SpheroMini: %s"), msg);
    if (!log_ready || !log_file) {
        return;
    }
    char stamp[32];
    time_t t = time(NULL);
    struct tm tmv;
    localtime_r(&t, &tmv);
    struct timeval tv;
    gettimeofday(&tv, NULL);
    snprintf(stamp, sizeof stamp, "%02d:%02d:%02d.%03d ", tmv.tm_hour, tmv.tm_min, tmv.tm_sec, tv.tv_usec / 1000);
    pthread_mutex_lock(&log_lock);
    fputs(stamp, log_file);
    fputs(msg, log_file);
    fputs("\n", log_file);
    fflush(log_file);
    pthread_mutex_unlock(&log_lock);
}

const char *mhex(const uint8_t *d, int n) {
    char *out = (char *)hexbufs[hexnext++ & 3];
    int max = (int)sizeof hexbufs[0];
    int o = 0;
    if (!d) {
        snprintf(out, max, "(none)");
        return out;
    }
    for (int i = 0; i < n && o + 4 < max; i++) {
        o += snprintf(out + o, max - o, "%02x ", d[i]);
    }
    if (o > 0) {
        out[o - 1] = 0;
    } else {
        out[0] = 0;
    }
    return out;
}
