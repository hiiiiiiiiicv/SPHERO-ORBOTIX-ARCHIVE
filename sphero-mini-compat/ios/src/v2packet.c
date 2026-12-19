/*
 * Sphero Mini ("v2") packets:
 *   [SOP, flags, deviceId, commandId, seq, ...data, checksum, EOP]
 * Bytes between SOP and EOP that equal SOP, EOP or ESC are escaped.
 * Same as V2Packet.java in the Android patch.
 */
#include "mini.h"

#define SOP 0x8d
#define EOP 0xd8
#define ESC 0xab
#define FLAGS_DEFAULT 0x0a /* asks for a reply and resets the Mini's sleep timer */

static int seqno;
static int last_seq;

int v2_last_seq(void) {
    return last_seq;
}

static int put_escaped(uint8_t *out, int o, int b) {
    if (b == ESC) {
        out[o++] = ESC;
        out[o++] = 0x23;
    } else if (b == SOP) {
        out[o++] = ESC;
        out[o++] = 0x05;
    } else if (b == EOP) {
        out[o++] = ESC;
        out[o++] = 0x50;
    } else {
        out[o++] = (uint8_t)b;
    }
    return o;
}

int v2_build(int did, int cid, const uint8_t *data, int len, uint8_t *out) {
    int body[4];
    body[0] = FLAGS_DEFAULT;
    body[1] = did & 0xff;
    body[2] = cid & 0xff;
    body[3] = (seqno++) & 0xff;
    last_seq = body[3];
    int sum = body[0] + body[1] + body[2] + body[3];
    for (int i = 0; i < len; i++) {
        sum += data[i];
    }
    int o = 0;
    out[o++] = SOP;
    for (int i = 0; i < 4; i++) {
        o = put_escaped(out, o, body[i]);
    }
    for (int i = 0; i < len; i++) {
        o = put_escaped(out, o, data[i]);
    }
    o = put_escaped(out, o, (~sum) & 0xff);
    out[o++] = EOP;
    return o;
}

/* ---- parser ---- */

static uint8_t pbuf[600];
static int plen;
static bool active, escaped;

void v2_parser_reset(void) {
    plen = 0;
    active = false;
    escaped = false;
}

static void finish(void) {
    const uint8_t *p = pbuf;
    int n = plen;
    plen = 0;
    if (n < 5) {
        return;
    }
    v2_in in;
    in.flags = p[0];
    int i = 1;
    if (in.flags & 0x10) {
        i++; /* target id */
    }
    if (in.flags & 0x20) {
        i++; /* source id */
    }
    if (i + 3 > n - 1) {
        return;
    }
    in.did = p[i++];
    in.cid = p[i++];
    in.seq = p[i++];
    in.error = 0;
    if ((in.flags & 0x01) && i < n - 1) {
        in.error = p[i++]; /* replies carry an error code */
    }
    int len = n - 1 - i;
    if (len < 0) {
        len = 0;
    }
    if (len > (int)sizeof in.payload) {
        len = (int)sizeof in.payload;
    }
    memcpy(in.payload, p + i, len);
    in.plen = len;
    if (in.flags & 0x01) {
        link_on_mini_reply(in.seq); /* lets the next queued command go */
    }
    vs_on_mini_packet(&in);
}

static void add(int b) {
    if (plen < (int)sizeof pbuf) {
        pbuf[plen++] = (uint8_t)b;
    }
}

void v2_parser_push(const uint8_t *bytes, int n) {
    for (int k = 0; k < n; k++) {
        int b = bytes[k];
        if (b == SOP) {
            plen = 0;
            active = true;
            escaped = false;
            continue;
        }
        if (!active) {
            continue;
        }
        if (b == EOP) {
            active = false;
            finish();
            continue;
        }
        if (escaped) {
            escaped = false;
            if (b == 0x23) {
                add(ESC);
            } else if (b == 0x05) {
                add(SOP);
            } else if (b == 0x50) {
                add(EOP);
            } else {
                add(b);
            }
            continue;
        }
        if (b == ESC) {
            escaped = true;
            continue;
        }
        add(b);
    }
}
