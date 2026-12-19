package com.orbotix.unity.mini;

import java.util.ArrayDeque;
import java.util.Deque;

/**
 * Plays an original Sphero macro on the tablet.
 *
 * The original Sphero ran macros (short byte programs: roll, colour, delay,
 * loop...) inside its firmware. The Mini can't, so this walks the macro and
 * sends each step to the Mini through a TrickHost, keeping the timing here.
 *
 * Supports every command used by the game's tricks and built-in moves; an
 * unknown command ends the macro (and is logged).
 */
final class MacroRunner implements Runnable {

    /** System values the game can change while a macro runs (v1 "set macro parameter"). */
    static final class Params {
        volatile int sd1 = 0;      // system delay 1, ms
        volatile int sd2 = 0;      // system delay 2, ms
        volatile int spd1 = 0;     // system speed 1, 0-255
        volatile int spd2 = 0;     // system speed 2, 0-255
        volatile int loopCount = 0;
    }

    // Loops made only of zero-delay steps (e.g. a colour flash with SD2 = 0)
    // are slowed to at most this many steps per 20 ms.
    private static final int MAX_STEPS_PER_20MS = 5;

    private final byte[] m;
    private final int flags;
    private final TrickHost host;
    private final Params params;
    private final String name;
    private volatile boolean stopped;
    private Thread thread;

    /**
     * @param body  macro commands (without the id/flags header)
     * @param flags the 16-bit macro flags from the header
     */
    MacroRunner(byte[] body, int flags, TrickHost host, Params params, String name) {
        this.m = body;
        this.flags = flags;
        this.host = host;
        this.params = params;
        this.name = name;
    }

    synchronized void start() {
        thread = new Thread(this, "SpheroMini-macro");
        thread.setDaemon(true);
        thread.start();
    }

    /** Stops the macro; returns at once. */
    void abort() {
        stopped = true;
        Thread t = thread;
        if (t != null) {
            t.interrupt();
        }
    }

    boolean isRunning() {
        Thread t = thread;
        return t != null && t.isAlive() && !stopped;
    }

    @Override
    public void run() {
        MiniLog.i("macro " + name + " started (" + m.length + " bytes, flags " + Integer.toHexString(flags) + ")");
        try {
            play();
            if (!stopped) {
                MiniLog.i("macro " + name + " finished");
                // Flag 0x0100 ("motor control"): stop the motors when the macro ends.
                if ((flags & 0x0100) != 0) {
                    host.trickRoll(0, host.commandedHeading());
                }
            }
        } catch (InterruptedException e) {
            MiniLog.i("macro " + name + " aborted");
        } catch (Throwable t) {
            MiniLog.e("macro " + name + " failed", t);
        }
    }

    private void play() throws InterruptedException {
        Deque<int[]> loops = new ArrayDeque<int[]>(); // {start position, remaining}
        int pc = 0;
        long stepWindowStart = System.currentTimeMillis();
        int stepsInWindow = 0;
        while (!stopped && pc < m.length) {
            if (++stepsInWindow > MAX_STEPS_PER_20MS) {
                long now = System.currentTimeMillis();
                if (now - stepWindowStart < 20) {
                    Thread.sleep(20 - (now - stepWindowStart));
                }
                stepWindowStart = System.currentTimeMillis();
                stepsInWindow = 0;
            }
            int op = u8(pc);
            switch (op) {
                case 0x00: // end
                    return;
                case 0x01: // set SD1
                    params.sd1 = u16(pc + 1);
                    pc += 3;
                    break;
                case 0x02: // set SD2
                    params.sd2 = u16(pc + 1);
                    pc += 3;
                    break;
                case 0x03: // stabilisation [flag, PCD]
                    host.trickStabilization(u8(pc + 1) != 0);
                    pause(u8(pc + 2));
                    pc += 3;
                    break;
                case 0x04: // set heading [heading, PCD]: turn to face it
                    host.trickRoll(host.commandedSpeed(), u16(pc + 1) % 360);
                    pause(u8(pc + 3));
                    pc += 4;
                    break;
                case 0x05: // roll [speed, heading, PCD]
                    host.trickRoll(u8(pc + 1), u16(pc + 2) % 360);
                    pause(u8(pc + 4));
                    pc += 5;
                    break;
                case 0x06: // roll, then wait SD1 [speed, heading]
                    host.trickRoll(u8(pc + 1), u16(pc + 2) % 360);
                    pause(params.sd1);
                    pc += 4;
                    break;
                case 0x07: // colour [r, g, b, PCD]
                    host.trickRgb(u8(pc + 1), u8(pc + 2), u8(pc + 3));
                    pause(u8(pc + 4));
                    pc += 5;
                    break;
                case 0x08: // colour, then wait SD2 [r, g, b]
                    host.trickRgb(u8(pc + 1), u8(pc + 2), u8(pc + 3));
                    pause(params.sd2);
                    pc += 4;
                    break;
                case 0x09: // back light [value, PCD]
                    host.trickBackLed(u8(pc + 1));
                    pause(u8(pc + 2));
                    pc += 3;
                    break;
                case 0x0a: // raw motors [lmode, lspeed, rmode, rspeed, PCD]
                    host.trickRaw(u8(pc + 1), u8(pc + 2), u8(pc + 3), u8(pc + 4));
                    pause(u8(pc + 5));
                    pc += 6;
                    break;
                case 0x0b: // delay [ms]
                    pause(u16(pc + 1));
                    pc += 3;
                    break;
                case 0x0c: { // goto [macro id]: 255 = start of this (temporary) macro again
                    int target = u8(pc + 1);
                    if (target == 0xff) {
                        loops.clear();
                        pc = 0;
                        Thread.sleep(1);
                    } else {
                        MiniLog.w("macro goto " + target + " not supported; ending");
                        return;
                    }
                    break;
                }
                case 0x0d: // gosub [macro id]: only the temporary macro exists here
                    MiniLog.w("macro gosub " + u8(pc + 1) + " skipped");
                    pc += 2;
                    break;
                case 0x0e: // sleep [ms]: never put the Mini to sleep from a trick
                    MiniLog.w("macro sleep command skipped");
                    pc += 3;
                    break;
                case 0x0f: // set SPD1
                    params.spd1 = u8(pc + 1);
                    pc += 2;
                    break;
                case 0x10: // set SPD2
                    params.spd2 = u8(pc + 1);
                    pc += 2;
                    break;
                case 0x11: // roll at SPD1, wait SD1 [heading]
                    host.trickRoll(params.spd1, u16(pc + 1) % 360);
                    pause(params.sd1);
                    pc += 3;
                    break;
                case 0x12: // roll at SPD2, wait SD1 [heading]
                    host.trickRoll(params.spd2, u16(pc + 1) % 360);
                    pause(params.sd1);
                    pc += 3;
                    break;
                case 0x13: // rotation rate [rate]: not available on the Mini
                    pc += 2;
                    break;
                case 0x14: // fade to colour [r, g, b, time ms]
                    fade(u8(pc + 1), u8(pc + 2), u8(pc + 3), u16(pc + 4));
                    pc += 6;
                    break;
                case 0x15: // emit marker [marker]: nothing in the game listens
                    pc += 2;
                    break;
                case 0x19: // wait until stopped [timeout ms]
                    waitUntilStopped(u16(pc + 1));
                    pc += 3;
                    break;
                case 0x1a: // rotate by angle over time [angle (signed), time ms]
                    rotate((short) u16(pc + 1), u16(pc + 3));
                    pc += 5;
                    break;
                case 0x1d: // roll with long delay [speed, heading, delay ms]
                    host.trickRoll(u8(pc + 1), u16(pc + 2) % 360);
                    pause(u16(pc + 4));
                    pc += 6;
                    break;
                case 0x1e: { // loop start [count] (0 = the system loop count)
                    int count = u8(pc + 1);
                    if (count == 0) {
                        count = params.loopCount;
                    }
                    pc += 2;
                    if (count <= 0) {
                        pc = skipLoop(pc);
                    } else {
                        loops.push(new int[]{pc, count});
                    }
                    break;
                }
                case 0x1f: { // loop end
                    pc += 1;
                    int[] top = loops.peek();
                    if (top != null) {
                        top[1]--;
                        if (top[1] > 0) {
                            pc = top[0];
                        } else {
                            loops.pop();
                        }
                    }
                    break;
                }
                case 0x20: // comment [length (2), text]
                    pc += 3 + u16(pc + 1);
                    break;
                case 0x21: // rotate by angle over SD1 [angle]
                    rotate((short) u16(pc + 1), params.sd1);
                    pc += 3;
                    break;
                case 0x22: // rotate by angle over SD2 [angle]
                    rotate((short) u16(pc + 1), params.sd2);
                    pc += 3;
                    break;
                case 0x25: // set speed, keep heading [speed, PCD]
                    host.trickRoll(u8(pc + 1), host.commandedHeading());
                    pause(u8(pc + 2));
                    pc += 3;
                    break;
                default:
                    MiniLog.w("macro " + name + ": unknown command 0x" + Integer.toHexString(op)
                            + " at byte " + pc + "; ending");
                    return;
            }
        }
    }

    /** Position just after the loop end that matches the loop starting at pc. */
    private int skipLoop(int pc) {
        int depth = 1;
        while (pc < m.length) {
            int op = u8(pc);
            int len = length(op, pc);
            if (len <= 0) {
                return m.length;
            }
            if (op == 0x1e) {
                depth++;
            } else if (op == 0x1f && --depth == 0) {
                return pc + 1;
            }
            pc += len;
        }
        return m.length;
    }

    private int length(int op, int pc) {
        switch (op) {
            case 0x00: case 0x1f: return 1;
            case 0x0c: case 0x0d: case 0x0f: case 0x10: case 0x13: case 0x15: case 0x1e: return 2;
            case 0x01: case 0x02: case 0x03: case 0x09: case 0x0b: case 0x0e: case 0x11: case 0x12:
            case 0x19: case 0x21: case 0x22: case 0x25: return 3;
            case 0x04: case 0x06: case 0x08: return 4;
            case 0x05: case 0x07: case 0x1a: return 5;
            case 0x0a: case 0x14: case 0x1d: return 6;
            case 0x20: return pc + 2 < m.length ? 3 + u16(pc + 1) : -1;
            default: return -1;
        }
    }

    private void fade(int r, int g, int b, int timeMs) throws InterruptedException {
        int r0 = host.red(), g0 = host.green(), b0 = host.blue();
        int steps = Math.max(1, timeMs / 40);
        for (int i = 1; i <= steps && !stopped; i++) {
            host.trickRgb(r0 + (r - r0) * i / steps, g0 + (g - g0) * i / steps, b0 + (b - b0) * i / steps);
            Thread.sleep(Math.max(1, timeMs / steps));
        }
    }

    private void rotate(int angle, int timeMs) throws InterruptedException {
        int start = host.commandedHeading();
        int speed = host.commandedSpeed();
        int steps = Math.max(1, Math.min(Math.abs(angle) / 10 + 1, timeMs / 40));
        for (int i = 1; i <= steps && !stopped; i++) {
            int h = start + angle * i / steps;
            host.trickRoll(speed, ((h % 360) + 360) % 360);
            Thread.sleep(Math.max(1, timeMs / steps));
        }
    }

    private void waitUntilStopped(int timeoutMs) throws InterruptedException {
        long end = System.currentTimeMillis() + timeoutMs;
        Thread.sleep(150); // let a stop command take effect before looking
        while (!stopped && System.currentTimeMillis() < end) {
            if (host.measuredSpeedCms() < 5) {
                return;
            }
            Thread.sleep(50);
        }
    }

    private void pause(int ms) throws InterruptedException {
        if (ms > 0) {
            Thread.sleep(ms);
        }
    }

    private int u8(int i) {
        return i < m.length ? m[i] & 0xff : 0;
    }

    private int u16(int i) {
        return (u8(i) << 8) | u8(i + 1);
    }
}
