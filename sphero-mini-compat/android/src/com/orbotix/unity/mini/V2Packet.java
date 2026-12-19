package com.orbotix.unity.mini;

import java.io.ByteArrayOutputStream;

/**
 * Sphero Mini ("v2") packet format.
 *
 *   [SOP, flags, deviceId, commandId, seq, ...data, checksum, EOP]
 *
 * Bytes between SOP and EOP that equal SOP, EOP or ESC are escaped.
 * This matches sphero_bullet_hell_bluetooth.html, which has been confirmed
 * working on a real Mini.
 */
final class V2Packet {
    static final int SOP = 0x8d;
    static final int EOP = 0xd8;
    static final int ESC = 0xab;

    /** Asks for a reply and resets the Mini's sleep timer. */
    static final int FLAGS_DEFAULT = 0x0a;

    private static int seq = 0;

    private V2Packet() {
    }

    static synchronized byte[] build(int did, int cid, byte[] data) {
        if (data == null) {
            data = new byte[0];
        }
        int[] body = new int[4 + data.length];
        body[0] = FLAGS_DEFAULT;
        body[1] = did & 0xff;
        body[2] = cid & 0xff;
        body[3] = (seq++) & 0xff;
        for (int i = 0; i < data.length; i++) {
            body[4 + i] = data[i] & 0xff;
        }
        int sum = 0;
        for (int b : body) {
            sum += b;
        }
        int checksum = (~sum) & 0xff;

        ByteArrayOutputStream out = new ByteArrayOutputStream(body.length + 8);
        out.write(SOP);
        for (int b : body) {
            writeEscaped(out, b);
        }
        writeEscaped(out, checksum);
        out.write(EOP);
        return out.toByteArray();
    }

    private static void writeEscaped(ByteArrayOutputStream out, int b) {
        if (b == ESC) {
            out.write(ESC);
            out.write(0x23);
        } else if (b == SOP) {
            out.write(ESC);
            out.write(0x05);
        } else if (b == EOP) {
            out.write(ESC);
            out.write(0x50);
        } else {
            out.write(b);
        }
    }

    /** One decoded packet coming back from the Mini. */
    static final class Incoming {
        final int flags;
        final int did;
        final int cid;
        final int seq;
        final int error;
        final byte[] payload;

        Incoming(int flags, int did, int cid, int seq, int error, byte[] payload) {
            this.flags = flags;
            this.did = did;
            this.cid = cid;
            this.seq = seq;
            this.error = error;
            this.payload = payload;
        }

        boolean isResponse() {
            return (flags & 0x01) != 0;
        }
    }

    interface Listener {
        void onPacket(Incoming packet);
    }

    /** Turns the stream of notification bytes into whole packets. */
    static final class Parser {
        private final Listener listener;
        private final ByteArrayOutputStream buf = new ByteArrayOutputStream(64);
        private boolean active;
        private boolean escaped;

        Parser(Listener listener) {
            this.listener = listener;
        }

        void reset() {
            buf.reset();
            active = false;
            escaped = false;
        }

        void push(byte[] bytes) {
            if (bytes == null) {
                return;
            }
            for (byte raw : bytes) {
                int b = raw & 0xff;
                if (b == SOP) {
                    buf.reset();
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
                        buf.write(ESC);
                    } else if (b == 0x05) {
                        buf.write(SOP);
                    } else if (b == 0x50) {
                        buf.write(EOP);
                    } else {
                        buf.write(b);
                    }
                    continue;
                }
                if (b == ESC) {
                    escaped = true;
                    continue;
                }
                buf.write(b);
            }
        }

        private void finish() {
            byte[] p = buf.toByteArray();
            buf.reset();
            if (p.length < 5) {
                return;
            }
            int flags = p[0] & 0xff;
            int i = 1;
            if ((flags & 0x10) != 0) {
                i++; // target id
            }
            if ((flags & 0x20) != 0) {
                i++; // source id
            }
            if (i + 3 > p.length - 1) {
                return;
            }
            int did = p[i++] & 0xff;
            int cid = p[i++] & 0xff;
            int seq = p[i++] & 0xff;
            int error = 0;
            if ((flags & 0x01) != 0 && i < p.length - 1) {
                error = p[i++] & 0xff; // replies carry an error code
            }
            int len = Math.max(0, p.length - 1 - i);
            byte[] payload = new byte[len];
            System.arraycopy(p, i, payload, 0, len);
            listener.onPacket(new Incoming(flags, did, cid, seq, error, payload));
        }
    }
}
