package com.orbotix.unity.mini;

import java.nio.charset.Charset;

/**
 * Pretends to be an original Sphero 2.0 for the game.
 *
 * The game sends old-style ("v1") commands. Each one is either translated
 * into a Sphero Mini command, answered with a made-up reply, or simply
 * acknowledged. Nothing the game sends is ever passed to the Mini as-is,
 * so firmware/bootloader commands can never reach it.
 *
 * Phase 1: info replies, driving, colour, back light, aim, stabilisation,
 * raw motors, sleep.
 * Phase 2: sensor streaming (tilt, accelerometer, gyro, quaternion,
 * position, speed) and collisions, turned into the old-style async messages
 * the game listens for.
 * Phase 3: tricks. The original ball ran macros and orbBasic programs in its
 * firmware; here they are stored when the game uploads them and played on the
 * tablet by MacroRunner / OrbBasic, which drive the Mini through TrickHost.
 */
final class VirtualSphero implements TrickHost {
    // v1 device ids
    private static final int DID_CORE = 0x00;
    private static final int DID_SPHERO = 0x02;

    // v1 response codes
    private static final int OK = 0x00;
    private static final int ERR_GENERAL = 0x01;

    // Mini (v2) commands we use
    private static final int M_POWER = 0x13;
    private static final int M_POWER_SLEEP = 0x01;
    private static final int M_POWER_WAKE = 0x0d;
    private static final int M_DRIVE = 0x16;
    private static final int M_DRIVE_RAW_MOTORS = 0x01;
    private static final int M_DRIVE_RESET_YAW = 0x06;
    private static final int M_DRIVE_WITH_HEADING = 0x07;
    private static final int M_DRIVE_STABILIZATION = 0x0c;
    private static final int M_IO = 0x1a;
    private static final int M_IO_LEDS = 0x0e;
    private static final int M_SENSOR = 0x18;
    private static final int M_SENSOR_STREAM_MASK = 0x00;
    private static final int M_SENSOR_STREAM_DATA = 0x02;
    private static final int M_SENSOR_EXT_STREAM_MASK = 0x0c;
    private static final int M_SENSOR_COLLISION_CONFIG = 0x11;
    private static final int M_SENSOR_COLLISION_DATA = 0x12;
    private static final int M_SENSOR_RESET_LOCATOR = 0x13;
    private static final int M_SENSOR_COLLISION_NOTIFY = 0x14;
    private static final int M_ACCEL_ONE = 0x200;    // overall acceleration (single float)

    // v1 async message ids
    private static final int ASYNC_SENSOR_DATA = 3;
    private static final int ASYNC_COLLISION = 7;
    private static final int ASYNC_ORBBASIC_PRINT = 8;
    private static final int ASYNC_ORBBASIC_ERROR = 9;

    // v1 streaming mask groups, exactly as the game builds them
    private static final long V1_ACCEL = 0xE000L;
    private static final long V1_ATTITUDE = 0x70000L;
    private static final long V1_GYRO = 0x1C00L;
    private static final long V1_LOCATION = 0x0C00000000000000L;
    private static final long V1_QUAT = 0xF000000000000000L;
    private static final long V1_VELOCITY = 0x0180000000000000L;
    private static final long V1_ACCEL_RAW = 0xE0000000L;
    private static final long V1_GYRO_RAW = 0x1C000000L;

    // Mini streaming mask bits (one float per bit, sent in this order)
    private static final int M_QUAT = 0x3C00000;     // x, y, z, w
    private static final int M_ATTITUDE = 0x70000;   // pitch, roll, yaw (degrees)
    private static final int M_ACCEL = 0xE000;       // x, y, z (G)
    private static final int M_LOCATOR = 0x60;       // x, y (metres)
    private static final int M_VELOCITY = 0x18;      // x, y (metres/second)
    private static final int M_EXT_GYRO = 0x3800000; // x, y, z (extended mask)
    // Always streamed so tricks can read tilt, motion and position.
    private static final int M_TRICK_SENSORS = M_ATTITUDE | M_ACCEL | M_ACCEL_ONE | M_LOCATOR | M_VELOCITY;

    /**
     * Versioning reply: record 2, model 2 (Sphero 2.0), hardware 1,
     * main app 1.50, bootloader, orbBasic, macro executive, firmware API 1.10.
     * Model 2 makes the game keep its save data (level, cores...) on the
     * tablet instead of on the robot. 1.50 is above the game's minimum (1.45)
     * so it never asks for a firmware update.
     */
    private static final byte[] VERSIONING = {2, 2, 1, 1, 50, 0x40, 0x20, 0x30, 1, 10};

    private final MiniLink link;
    private final GameSink game;

    private volatile int red = 0, green = 0, blue = 255;
    private volatile int backLight = 0;
    private int persistentFlags = 0;
    private int temporaryFlags = 0;
    private int autonomyFlags = 0;
    private boolean autoReconnect = false;
    private int autoReconnectTime = 5;
    private volatile boolean stabilization = true;

    // What the game last asked to stream (0 = nothing).
    private volatile long streamMask = 0;
    private volatile int miniMask = 0;
    private volatile int miniExtMask = 0;
    private int streamPackets = 0;
    private int streamMismatches = 0;
    private int collisionCount = 0;

    // Collision filtering, kept light: only hits closer together than the
    // gap below, and hits while the ball is parked (picked up, handled), are
    // dropped. The earlier "just steered/started" rule was removed because it
    // threw away real wall hits.
    private static final long COLLISION_MIN_GAP_MS = 500;    // the Mini already waits the game's quiet time
    private static final long STILL_IGNORE_MS = 800;         // ignore "hits" while parked (picking it up, etc.)
    private volatile int driveSpeed = 0;
    private volatile int driveHeading = 0;
    private volatile long lastDriveChangeMs = 0;
    private volatile long lastMovingMs = 0;
    private long lastCollisionMs = 0;
    private int collisionsKept = 0;
    private int collisionsDropped = 0;

    // Latest sensor values, for tricks.
    private volatile float sYaw, sPitch, sRoll, sAx, sAy, sAz, sAccelOne = 1, sX, sY, sVx, sVy;
    private volatile boolean rawActive = false;

    // Exile: the ball is held in the hand with stabilisation off. The Mini
    // refuses the stabilisation command, so "off" sends raw motors off
    // instead, and "on" hands control back with a stop.
    private volatile boolean stabOffTurnsMotorsOff = false;

    // Tricks
    private final MacroRunner.Params macroParams = new MacroRunner.Params();
    private final java.io.ByteArrayOutputStream macroChunks = new java.io.ByteArrayOutputStream();
    private byte[] tempMacro;               // id 255 as uploaded: [id, flags hi, flags lo, commands...]
    private final java.io.ByteArrayOutputStream orbBasicSource = new java.io.ByteArrayOutputStream();
    private MacroRunner macro;
    private OrbBasic program;
    private int trickCount = 0;

    VirtualSphero(MiniLink link, GameSink game) {
        this.link = link;
        this.game = game;
    }

    void onConnected() {
        // Show the last colour (blue at first) so the ball is visibly ready.
        sendLeds();
    }

    void onDisconnected() {
        stopTricks();
        handTiltActive = false;
        // The Mini forgets its streaming setup when the link drops; the game
        // asks again after reconnecting.
        streamMask = 0;
        miniMask = 0;
        miniExtMask = 0;
    }

    void keepAlive() {
        // Re-sending the colour stops the Mini dozing off (same trick as the web pages).
        sendLeds();
    }

    // ------------------------------------------------------------------
    // From the game
    // ------------------------------------------------------------------

    void setStabilizationOffTurnsMotorsOff(boolean on) {
        stabOffTurnsMotorsOff = on;
    }

    void handleGameCommand(int flags, int did, int cid, int seq, byte[] data) {
        boolean wantsReply = (flags & 0x01) != 0;
        Reply r;
        try {
            if (did == DID_CORE) {
                r = core(cid, data);
            } else if (did == DID_SPHERO) {
                r = sphero(cid, data);
            } else {
                MiniLog.w("unknown device " + did + " cmd " + cid + "; refused");
                r = new Reply(ERR_GENERAL, null);
            }
        } catch (Throwable t) {
            MiniLog.e("error handling " + did + "/" + cid + " data=" + MiniLog.hex(data), t);
            r = new Reply(ERR_GENERAL, null);
        }
        if (wantsReply) {
            game.respond(link.getRobotId(), r.code, did, cid, seq, r.data);
        }
    }

    private Reply core(int cid, byte[] d) {
        switch (cid) {
            case 0x01: // ping
                return ok();
            case 0x02: // versioning
                MiniLog.i("game asked for versions");
                return ok(VERSIONING);
            case 0x10: // set bluetooth name
                return ok();
            case 0x11: // get bluetooth info
                return ok(bluetoothInfo());
            case 0x12: // set auto reconnect
                if (d.length >= 2) {
                    autoReconnect = d[0] != 0;
                    autoReconnectTime = d[1] & 0xff;
                }
                return ok();
            case 0x13: // get auto reconnect
                return ok(new byte[]{(byte) (autoReconnect ? 1 : 0), (byte) autoReconnectTime});
            case 0x20: // get power state: v1, battery OK, 3.90 V, 0 charges, 0 s awake
                return ok(new byte[]{1, 2, (byte) (390 >> 8), (byte) (390 & 0xff), 0, 0, 0, 0});
            case 0x21: // set power notifications
            case 0x24: // voltage trip points
            case 0x25: // inactivity timeout
                return ok();
            case 0x22: // go to sleep
                MiniLog.i("game asked the ball to sleep");
                link.post(new Runnable() {
                    @Override
                    public void run() {
                        link.sleepAndDisconnect();
                    }
                }, 200);
                return ok();
            case 0x26: // charger state
                return ok(new byte[]{0});
            case 0x27: // factory config block CRC
                return ok(new byte[4]);
            case 0x51: { // poll packet times [app time (4)]: echo it as the robot's receive and send times
                byte[] t = new byte[12];
                for (int i = 0; i < 4; i++) {
                    byte b = i < d.length ? d[i] : 0;
                    t[i] = b;
                    t[4 + i] = b;
                    t[8 + i] = b;
                }
                return ok(t);
            }
            case 0x30: // jump to bootloader: never
                MiniLog.w("blocked jump-to-bootloader");
                return new Reply(ERR_GENERAL, null);
            default:
                return ok();
        }
    }

    private Reply sphero(int cid, byte[] d) {
        switch (cid) {
            case 0x01: // set heading: the way the ball faces now becomes "forward"
                link.sendMini(M_DRIVE, M_DRIVE_RESET_YAW, null, null);
                return ok();
            case 0x02: // stabilisation on/off
                // The Mini's firmware rejects the stabilisation command
                // (error 2, "bad command id", seen in testing), so it is only
                // acknowledged. The Mini stays stabilised.
                stabilization = d.length > 0 && d[0] != 0;
                if (stabOffTurnsMotorsOff) {
                    if (!stabilization) {
                        MiniLog.i("stabilisation off -> motors off, forward/back tilt worked out from the wheels");
                        rawMotors(new byte[]{0, 0, 0, 0});
                        startHandTilt();
                    } else if (rawActive) {
                        handTiltActive = false;
                        MiniLog.i("stabilisation on -> motors back to normal");
                        trickRoll(0, driveHeading);
                    }
                }
                return ok();
            case 0x03: // rotation rate
                return ok();
            case 0x07: // chassis id
                return ok(new byte[]{0, 1});
            case 0x11: // data streaming
                setDataStreaming(d);
                return ok();
            case 0x12: // collision detection
                configureCollisions(d);
                return ok();
            case 0x13: // configure locator: the Mini can only reset to 0,0
                MiniLog.i("locator reset");
                link.sendMini(M_SENSOR, M_SENSOR_RESET_LOCATOR, null, null);
                return ok();
            case 0x16: // temperature
                return ok(new byte[]{25, 25});
            case 0x20: // main LED colour
                if (d.length >= 3) {
                    red = d[0] & 0xff;
                    green = d[1] & 0xff;
                    blue = d[2] & 0xff;
                    sendLeds();
                }
                return ok();
            case 0x21: // back (aim) light
                if (d.length >= 1) {
                    backLight = d[0] & 0xff;
                    link.sendMini(M_IO, M_IO_LEDS, new byte[]{0x00, 0x01, (byte) backLight}, "back");
                }
                return ok();
            case 0x22: // get LED colour
                return ok(new byte[]{(byte) red, (byte) green, (byte) blue});
            case 0x30: // roll
                roll(d);
                return ok();
            case 0x31: // boost (only used by robots that keep the soul on board)
                return ok();
            case 0x33: // raw motors
                rawMotors(d);
                return ok();
            case 0x34: // motion timeout
                return ok();
            case 0x35: // set persistent option flags
                if (d.length >= 4) {
                    persistentFlags = int32(d, 0);
                }
                return ok();
            case 0x36: // get persistent option flags
                return ok(bytes32(persistentFlags));
            case 0x37: // set temporary option flags
                if (d.length >= 4) {
                    temporaryFlags = int32(d, 0);
                }
                return ok();
            case 0x38: // get temporary option flags
                return ok(bytes32(temporaryFlags));
            case 0x3a: // SKU, sent as 3 characters in reverse order
                return ok(new byte[]{'2', '0', 'S'});
            case 0x3e: // set autonomy flags
                if (d.length >= 1) {
                    autonomyFlags = d[0] & 0xff;
                }
                return ok();
            case 0x3f: // get autonomy flags
                return ok(new byte[]{(byte) autonomyFlags});
            case 0x44: // get device mode
                return ok(new byte[]{0});
            case 0x50: // run macro [id]
                runMacro(d.length > 0 ? d[0] & 0xff : 0xff);
                return ok();
            case 0x51: // save temporary macro [id 255, flags (2), commands]
            case 0x52: // save macro [id, flags (2), commands]
                saveMacro(d);
                return ok();
            case 0x54: // reinitialise macro executive
                stopTricks();
                return ok();
            case 0x55: // abort macro (the game also sends it before a long, chunked upload)
                stopMacro();
                macroChunks.reset();
                return ok(new byte[]{0, 0, 0});
            case 0x57: // set macro parameter [which, value hi, value lo]
                setMacroParam(d);
                return ok();
            case 0x58: // chunk of a long macro
                macroChunks.write(d, 0, d.length);
                return ok();
            case 0x60: // orbBasic: erase program [area]
                orbBasicSource.reset();
                return ok();
            case 0x61: // orbBasic: append fragment [area, text]
                if (d.length > 1) {
                    orbBasicSource.write(d, 1, d.length - 1);
                }
                return ok();
            case 0x62: // orbBasic: run [area, start line (2)]
                runOrbBasic(d.length >= 3 ? ((d[1] & 0xff) << 8) | (d[2] & 0xff) : 0);
                return ok();
            case 0x63: // orbBasic: abort
                stopProgram();
                return ok();
            case 0x64: // orbBasic: input
                return ok();
            case 0x4e: // soul seed (not used for a Sphero 2.0)
                return ok(new byte[4]);
            case 0x56: // macro status: [running macro id (0 = none), command number (2)]
                return ok(new byte[]{(byte) (macro != null && macro.isRunning() ? 0xff : 0), 0, 0});
            case 0x75: // odometer
                return ok(new byte[4]);
            case 0x91: // persistent page CRC
                return ok(new byte[4]);
            default:
                // Macros, orbBasic, soul, OVM...: acknowledged for now.
                return ok();
        }
    }

    // ------------------------------------------------------------------
    // Translations to the Mini
    // ------------------------------------------------------------------

    private void roll(byte[] d) {
        if (d.length < 3) {
            return;
        }
        int speed = d[0] & 0xff;
        int heading = ((d[1] & 0xff) << 8) | (d[2] & 0xff);
        int rollState = d.length >= 4 ? d[3] & 0xff : 1;
        if (rollState == 0) {
            speed = 0;
        }
        heading = ((heading % 360) + 360) % 360;
        noteDrive(speed, heading);
        rawActive = false;
        link.sendMini(M_DRIVE, M_DRIVE_WITH_HEADING,
                new byte[]{(byte) speed, (byte) (heading >> 8), (byte) (heading & 0xff), 0}, "drive");
    }

    /** Remember when the commanded speed or direction changed sharply. */
    private void noteDrive(int speed, int heading) {
        long t = now();
        int dh = Math.abs(heading - driveHeading);
        if (dh > 180) {
            dh = 360 - dh;
        }
        boolean moving = speed > 0 || driveSpeed > 0;
        if (Math.abs(speed - driveSpeed) >= 30 || (moving && dh >= 90)) {
            lastDriveChangeMs = t;
        }
        if (speed > 0) {
            lastMovingMs = t;
        }
        driveSpeed = speed;
        driveHeading = heading;
    }

    private void rawMotors(byte[] d) {
        if (d.length < 4) {
            return;
        }
        // v1 modes: 0 off, 1 forward, 2 reverse, 3 brake, 4 ignore. Mini: 0 off, 1 forward, 2 reverse.
        int lm = d[0] & 0xff, lp = d[1] & 0xff, rm = d[2] & 0xff, rp = d[3] & 0xff;
        if (lm > 2) {
            lm = 0;
            lp = 0;
        }
        if (rm > 2) {
            rm = 0;
            rp = 0;
        }
        lastDriveChangeMs = now();
        rawActive = true;
        if (lp > 0 || rp > 0) {
            lastMovingMs = now();
        }
        link.sendMini(M_DRIVE, M_DRIVE_RAW_MOTORS,
                new byte[]{(byte) lm, (byte) lp, (byte) rm, (byte) rp}, "drive");
    }

    // ------------------------------------------------------------------
    // Exile: forward/back tilt of a hand-held Mini
    // ------------------------------------------------------------------
    //
    // The Mini's tilt sensor sits on its inner cart, not on the shell. With
    // the motors off, tilting the ball forward or back makes the cart roll
    // along the inside of the shell and stay level, so the sensor never sees
    // that tilt (sideways tilt tips the cart too, so that one is seen). The
    // Mini counts how far its wheels roll (its locator): rolling a distance d
    // along the shell means the shell turned d / R relative to the cart, with
    // R the shell's radius. That angle is added to the pitch, and the
    // accelerometer readings are turned to match, before the game sees them.
    //
    // Two things are worked out from the live readings rather than assumed:
    // which way the locator's axes turn with yaw (the wheels only ever roll
    // along the cart's forward line, so the matching formula is the one the
    // movement lines up with), and whether positive pitch means nose up
    // (pitch and the forward accelerometer reading go up together if so).

    private static final float SHELL_RADIUS_M = 0.021f;   // Sphero Mini: 42 mm across
    private static final float MAX_HAND_TILT_RAD = (float) Math.toRadians(85);
    private static final float MAX_STEP_M = 0.05f;        // bigger jumps are locator resets

    private volatile boolean handTiltActive;
    private boolean handHavePos;
    private float handLastX, handLastY;
    private double handNoseDown;          // radians the shell is turned nose-down beyond the cart
    private double handMisalignA, handMisalignB;
    private double handPitchVsAccel;      // sum of pitch * forward accel, to learn the pitch sign
    private int handPitchSamples;
    private long handLogMs;
    private long handPackets;

    private void startHandTilt() {
        handTiltActive = true;
        handHavePos = false;
        handNoseDown = 0;
        handMisalignA = handMisalignB = 0;
        handPitchVsAccel = 0;
        handPitchSamples = 0;
        handLogMs = 0;
        handPackets = 0;
    }

    /** Returns {pitch, ay, az} for the shell, from the cart's readings. */
    private float[] handTilt(float pitch, float yaw, float ay, float az, float lx, float ly) {
        if (!handHavePos) {
            handLastX = lx;
            handLastY = ly;
            handHavePos = true;
        }
        float dx = lx - handLastX, dy = ly - handLastY;
        handLastX = lx;
        handLastY = ly;
        if (Math.abs(dx) > MAX_STEP_M || Math.abs(dy) > MAX_STEP_M) {
            dx = 0;
            dy = 0;
        }
        double psi = Math.toRadians(yaw);
        double sin = Math.sin(psi), cos = Math.cos(psi);
        // Forward line of the cart in locator coordinates: A = (sin, cos), B = (-sin, cos).
        // Heading 0 is +y either way; they differ in which way yaw turns.
        double fwdA = dx * sin + dy * cos, fwdB = -dx * sin + dy * cos;
        if (Math.hypot(dx, dy) > 0.0003) {
            handMisalignA += Math.abs(dx * cos - dy * sin);
            handMisalignB += Math.abs(dx * cos + dy * sin);
        }
        boolean useA = handMisalignA <= handMisalignB;
        double forward = useA ? fwdA : fwdB;
        // Cart rolls forward along the shell = shell turned nose-down relative to it.
        handNoseDown += forward / SHELL_RADIUS_M;
        if (handNoseDown > MAX_HAND_TILT_RAD) handNoseDown = MAX_HAND_TILT_RAD;
        if (handNoseDown < -MAX_HAND_TILT_RAD) handNoseDown = -MAX_HAND_TILT_RAD;

        // Nose up gives a positive forward accel reading; learn whether it also gives positive pitch.
        if (Math.abs(pitch) > 1f && Math.abs(ay) > 0.015f) {
            handPitchVsAccel += pitch * ay;
            handPitchSamples++;
        }
        int noseUpSign = handPitchSamples >= 20 && handPitchVsAccel < 0 ? -1 : 1;

        float outPitch = pitch - noseUpSign * (float) Math.toDegrees(handNoseDown);
        // Turn the y-z part of gravity nose-down by the same angle.
        double m = Math.hypot(ay, az);
        double a = Math.atan2(ay, az) - handNoseDown;
        float outAy = (float) (m * Math.sin(a));
        float outAz = (float) (m * Math.cos(a));

        handPackets++;
        long t = now();
        if (t - handLogMs >= 1000) {
            handLogMs = t;
            MiniLog.i(String.format(java.util.Locale.US,
                    "hand tilt: cart pitch %.1f yaw %.1f pos %.4f,%.4f m -> shell nose-down %.1f deg,"
                            + " pitch sent %.1f (axes %s %.3f/%.3f, nose-up sign %d from %d samples)",
                    pitch, yaw, lx, ly, Math.toDegrees(handNoseDown), outPitch,
                    useA ? "A" : "B", handMisalignA, handMisalignB, noseUpSign, handPitchSamples));
        }
        return new float[]{outPitch, outAy, outAz};
    }

    /**
     * v1 "set data streaming": [N(2), M(2), mask low 32 (4), packet count, mask high 32 (4)].
     * The Sphero samples at 400 Hz, so the game asks for 1 packet every N samples.
     */
    private void setDataStreaming(byte[] d) {
        if (d.length < 9) {
            return;
        }
        int n = ((d[0] & 0xff) << 8) | (d[1] & 0xff);
        long low = int32(d, 4) & 0xffffffffL;
        long high = d.length >= 13 ? (int32(d, 9) & 0xffffffffL) : 0;
        long mask = (high << 32) | low;

        int mm = 0, ext = 0;
        if ((mask & V1_QUAT) != 0) mm |= M_QUAT;
        if ((mask & V1_ATTITUDE) != 0) mm |= M_ATTITUDE;
        if ((mask & (V1_ACCEL | V1_ACCEL_RAW)) != 0) mm |= M_ACCEL;
        if ((mask & V1_LOCATION) != 0) mm |= M_LOCATOR;
        if ((mask & V1_VELOCITY) != 0) mm |= M_VELOCITY;
        if ((mask & (V1_GYRO | V1_GYRO_RAW)) != 0) ext |= M_EXT_GYRO;

        int intervalMs = Math.max(50, Math.min(2000, n * 1000 / 400));
        if (mm == 0 && ext == 0) {
            intervalMs = 200; // the game wants nothing, but tricks still need readings
        }
        mm |= M_TRICK_SENSORS;
        MiniLog.i("streaming: game mask=" + Long.toHexString(mask) + " every " + intervalMs
                + " ms -> Mini mask=" + Integer.toHexString(mm) + " ext=" + Integer.toHexString(ext));

        // Stop first, set the extended mask, then start (same order as spherov2).
        streamMask = 0;
        miniMask = 0;
        link.sendMini(M_SENSOR, M_SENSOR_STREAM_MASK, streamMaskBytes(0, mm), null);
        link.sendMini(M_SENSOR, M_SENSOR_EXT_STREAM_MASK, bytes32(ext), null);
        link.sendMini(M_SENSOR, M_SENSOR_STREAM_MASK, streamMaskBytes(intervalMs, mm), null);
        miniMask = mm;
        miniExtMask = ext;
        streamMask = mask;
        streamPackets = 0;
    }

    private static byte[] streamMaskBytes(int intervalMs, int mask) {
        return new byte[]{(byte) (intervalMs >> 8), (byte) intervalMs, 0,
                (byte) (mask >>> 24), (byte) (mask >>> 16), (byte) (mask >>> 8), (byte) mask};
    }

    /**
     * v1 "configure collision detection": [method, Xt, Xspd, Yt, Yspd, dead time (10 ms units)].
     * The Mini wants [method, Xt, Yt, Xspd, Yspd, dead time].
     */
    private void configureCollisions(byte[] d) {
        if (d.length < 6) {
            return;
        }
        int method = d[0] & 0xff;
        if (method == 0) {
            MiniLog.i("collisions off");
            link.sendMini(M_SENSOR, M_SENSOR_COLLISION_CONFIG, new byte[6], null);
            link.sendMini(M_SENSOR, M_SENSOR_COLLISION_NOTIFY, new byte[]{0}, null);
            return;
        }
        // The game's settings (e.g. 200/125 with no speed term) were tuned for
        // the heavy original ball; on the Mini they report a "hit" every second
        // while it sits still. Sphero Edu's settings (90/130, speed 90/130)
        // stopped that but missed hits on hard walls, so these are lower:
        // thresholds 60/90. The speed terms (50/75) were nudged up from 40/60
        // after hardware testing: at 40/60 fast driving alone set off bumps.
        // The game's quiet time is kept. Hits while parked are still filtered
        // in onCollision.
        byte[] cfg = {1, (byte) 60, (byte) 90, (byte) 50, (byte) 75, d[5]};
        MiniLog.i("game asked for collisions: " + MiniLog.hex(d));
        MiniLog.i("collisions on: " + MiniLog.hex(cfg));
        link.sendMini(M_SENSOR, M_SENSOR_COLLISION_CONFIG, cfg, null);
        link.sendMini(M_SENSOR, M_SENSOR_COLLISION_NOTIFY, new byte[]{1}, null);
    }

    private void sendLeds() {
        link.sendMini(M_IO, M_IO_LEDS, new byte[]{0x00, 0x7e,
                (byte) red, (byte) green, (byte) blue,
                (byte) red, (byte) green, (byte) blue}, "led");
    }

    // ------------------------------------------------------------------
    // From the Mini
    // ------------------------------------------------------------------

    void onMiniPacket(V2Packet.Incoming p) {
        if (p.isResponse() && p.error != 0) {
            MiniLog.w("Mini reported error " + p.error + " for " + Integer.toHexString(p.did) + "/" + Integer.toHexString(p.cid));
        }
        if (p.isResponse() || p.did != M_SENSOR) {
            return;
        }
        if (p.cid == M_SENSOR_STREAM_DATA) {
            onSensorData(p.payload);
        } else if (p.cid == M_SENSOR_COLLISION_DATA) {
            onCollision(p.payload);
        }
    }

    /** Mini sensor packet (big-endian floats) -> v1 sensor async message (big-endian int16s). */
    private void onSensorData(byte[] raw) {
        long mask = streamMask;
        int mm = miniMask, ext = miniExtMask;
        if (mm == 0 || raw == null) {
            return;
        }
        int expected = Integer.bitCount(mm) + Integer.bitCount(ext);
        if (raw.length != expected * 4) {
            // Normal for a packet or two right after the game changes what it
            // streams (packets in the old layout are still arriving).
            if (streamMismatches++ < 10) {
                MiniLog.w("sensor packet is " + raw.length + " bytes, expected " + expected * 4 + " (skipped)");
            }
            return;
        }
        java.nio.ByteBuffer in = java.nio.ByteBuffer.wrap(raw); // big-endian by default
        float qx = 0, qy = 0, qz = 0, qw = 1, pitch = 0, roll = 0, yaw = 0;
        float ax = 0, ay = 0, az = 0, lx = 0, ly = 0, vx = 0, vy = 0, gx = 0, gy = 0, gz = 0;
        if ((mm & M_QUAT) != 0) { qx = in.getFloat(); qy = in.getFloat(); qz = in.getFloat(); qw = in.getFloat(); }
        if ((mm & M_ATTITUDE) != 0) { pitch = in.getFloat(); roll = in.getFloat(); yaw = in.getFloat(); }
        if ((mm & M_ACCEL) != 0) { ax = in.getFloat(); ay = in.getFloat(); az = in.getFloat(); }
        float accelOne = 0;
        if ((mm & M_ACCEL_ONE) != 0) { accelOne = in.getFloat(); }
        if ((mm & M_LOCATOR) != 0) { lx = in.getFloat(); ly = in.getFloat(); }
        if ((mm & M_VELOCITY) != 0) { vx = in.getFloat(); vy = in.getFloat(); }
        if ((ext & M_EXT_GYRO) != 0) { gx = in.getFloat(); gy = in.getFloat(); gz = in.getFloat(); }

        if (handTiltActive && !stabilization && (mm & M_ATTITUDE) != 0 && (mm & M_LOCATOR) != 0) {
            float[] shell = handTilt(pitch, yaw, ay, az, lx, ly);
            pitch = shell[0];
            ay = shell[1];
            az = shell[2];
        }

        // Keep the latest values for tricks.
        sYaw = yaw; sPitch = pitch; sRoll = roll;
        sAx = ax; sAy = ay; sAz = az;
        // accel_one may come in G or milli-G depending on firmware; store G.
        sAccelOne = accelOne > 20f ? accelOne / 1000f : accelOne;
        sX = lx; sY = ly; sVx = vx; sVy = vy;
        if (mask == 0) {
            return; // the game isn't streaming; readings were only for tricks
        }

        // Same order and units an original Sphero uses: one int16 per bit the
        // game asked for, from the top bit of the first mask word down, then
        // the second word. Anything the Mini can't measure is sent as 0.
        float[] v = new float[64];
        v[31] = ax * 4096f; v[30] = ay * 4096f; v[29] = az * 4096f;  // raw accel (shown as filtered)
        v[28] = gx; v[27] = gy; v[26] = gz;                           // raw gyro
        v[18] = pitch; v[17] = roll; v[16] = yaw;                     // degrees
        v[15] = ax * 4096f; v[14] = ay * 4096f; v[13] = az * 4096f;  // 4096 = 1 G
        v[12] = gx; v[11] = gy; v[10] = gz;                           // gyro
        // Second word (bits 32-63 here). Quaternion order is Q0 (w), Q1, Q2, Q3, scaled by 10000.
        v[63] = qw * 10000f; v[62] = qx * 10000f; v[61] = qy * 10000f; v[60] = qz * 10000f;
        v[59] = lx * 100f; v[58] = ly * 100f;                         // cm
        v[57] = sAccelOne * 1000f;                                    // milli-G
        v[56] = vx * 1000f; v[55] = vy * 1000f;                       // mm/s
        int total = Long.bitCount(mask);
        java.nio.ByteBuffer out = java.nio.ByteBuffer.allocate(total * 2);
        for (int bit = 31; bit >= 0; bit--) {
            if ((mask & (1L << bit)) != 0) put(out, v[bit]);
        }
        for (int bit = 63; bit >= 32; bit--) {
            if ((mask & (1L << bit)) != 0) put(out, v[bit]);
        }
        if (streamPackets++ == 0) {
            MiniLog.i("first sensor packet: pitch=" + pitch + " roll=" + roll + " yaw=" + yaw
                    + " pos=" + lx + "," + ly + " m vel=" + vx + "," + vy + " m/s");
        }
        byte[] msg = out.array();
        game.async(link.getRobotId(), DID_CORE, ASYNC_SENSOR_DATA, msg);
    }

    /**
     * Mini collision: accel x,y,z (int16), axis byte, power x,y,z (int16), speed byte, time (uint32).
     * v1 collision: accel x,y,z (int16), axis byte, power x,y (int16), speed byte, time (uint32).
     */
    private void onCollision(byte[] p) {
        if (p == null || p.length < 18) {
            MiniLog.w("short collision packet: " + MiniLog.hex(p));
            return;
        }
        long t = now();
        int ax = (short) (((p[0] & 0xff) << 8) | (p[1] & 0xff));
        int ay = (short) (((p[2] & 0xff) << 8) | (p[3] & 0xff));
        float hitG = (float) Math.sqrt((double) ax * ax + (double) ay * ay) / 4096f;
        String why = null;
        if (t - lastCollisionMs < COLLISION_MIN_GAP_MS) {
            why = "too soon after the last hit";
        } else if (driveSpeed == 0 && t - lastMovingMs > STILL_IGNORE_MS) {
            why = "ball is parked";
        }
        if (why != null) {
            if (collisionsDropped++ < 200) {
                MiniLog.i("collision ignored (" + why + "), hit=" + hitG + " G: " + MiniLog.hex(p));
            }
            return;
        }
        lastCollisionMs = t;
        byte[] out = new byte[16];
        System.arraycopy(p, 0, out, 0, 7);   // accel + axis
        System.arraycopy(p, 7, out, 7, 4);   // power x, y (drop z)
        out[11] = p[13];                     // speed
        System.arraycopy(p, 14, out, 12, 4); // timestamp
        collisionCount++;
        if (collisionsKept++ < 200) {
            MiniLog.i("collision #" + collisionCount + " sent to game, hit=" + hitG + " G: " + MiniLog.hex(p));
        }
        game.async(link.getRobotId(), DID_CORE, ASYNC_COLLISION, out);
    }

    private static long now() {
        return android.os.SystemClock.uptimeMillis();
    }

    private static void put(java.nio.ByteBuffer b, float v) {
        float r = Math.round(v);
        if (r > 32767f) r = 32767f;
        if (r < -32768f) r = -32768f;
        b.putShort((short) r);
    }

    // ------------------------------------------------------------------
    // Tricks: storing and starting them
    // ------------------------------------------------------------------

    private synchronized void saveMacro(byte[] d) {
        if (d.length < 3) {
            return;
        }
        int id = d[0] & 0xff;
        if (id != 0xff) {
            MiniLog.w("saving macro " + id + " not supported (only the temporary macro)");
            return;
        }
        tempMacro = d.clone();
        macroChunks.reset();
    }

    private synchronized void runMacro(int id) {
        if (id != 0xff) {
            MiniLog.w("run macro " + id + " not supported (only the temporary macro)");
            return;
        }
        if (macroChunks.size() > 0) {
            // A long macro arrived in chunks; together they form [id, flags, commands].
            tempMacro = macroChunks.toByteArray();
            macroChunks.reset();
        }
        if (tempMacro == null || tempMacro.length < 3) {
            MiniLog.w("run macro: nothing saved");
            return;
        }
        stopTricks();
        int flags = ((tempMacro[1] & 0xff) << 8) | (tempMacro[2] & 0xff);
        byte[] body = new byte[tempMacro.length - 3];
        System.arraycopy(tempMacro, 3, body, 0, body.length);
        macro = new MacroRunner(body, flags, this, macroParams, "#" + (++trickCount));
        macro.start();
    }

    private void setMacroParam(byte[] d) {
        if (d.length < 3) {
            return;
        }
        int value = ((d[1] & 0xff) << 8) | (d[2] & 0xff);
        switch (d[0] & 0xff) {
            case 0: macroParams.sd1 = value; break;
            case 1: macroParams.sd2 = value; break;
            case 2: macroParams.spd1 = d[1] & 0xff; break;
            case 3: macroParams.spd2 = d[1] & 0xff; break;
            case 4: macroParams.loopCount = d[1] & 0xff; break;
            default: break;
        }
    }

    private synchronized void runOrbBasic(int startLine) {
        stopTricks();
        String src = new String(orbBasicSource.toByteArray(), Charset.forName("ISO-8859-1"));
        try {
            program = new OrbBasic(src, startLine, this, "#" + (++trickCount));
            program.start();
        } catch (RuntimeException e) {
            MiniLog.e("orbBasic program could not be loaded", e);
            trickError("syntax error");
        }
    }

    private synchronized void stopMacro() {
        if (macro != null) {
            macro.abort();
            macro = null;
        }
    }

    private synchronized void stopProgram() {
        if (program != null) {
            program.abort();
            program = null;
        }
    }

    private void stopTricks() {
        stopMacro();
        stopProgram();
    }

    // ------------------------------------------------------------------
    // TrickHost: what tricks do to the ball
    // ------------------------------------------------------------------

    @Override
    public void trickRgb(int r, int g, int b) {
        red = r;
        green = g;
        blue = b;
        sendLeds();
    }

    @Override
    public void trickBackLed(int value) {
        backLight = value;
        link.sendMini(M_IO, M_IO_LEDS, new byte[]{0x00, 0x01, (byte) value}, "back");
    }

    @Override
    public void trickRoll(int speed, int heading) {
        noteDrive(speed, heading);
        rawActive = false;
        link.sendMini(M_DRIVE, M_DRIVE_WITH_HEADING,
                new byte[]{(byte) speed, (byte) (heading >> 8), (byte) (heading & 0xff), 0}, "drive");
    }

    @Override
    public void trickRaw(int leftMode, int leftSpeed, int rightMode, int rightSpeed) {
        rawMotors(new byte[]{(byte) leftMode, (byte) leftSpeed, (byte) rightMode, (byte) rightSpeed});
    }

    @Override
    public void trickStabilization(boolean on) {
        stabilization = on;
        if (on && rawActive) {
            // After raw motors, a normal drive command hands control back to the Mini.
            trickRoll(0, driveHeading);
        }
    }

    @Override
    public void trickPrint(String text) {
        MiniLog.i("orbBasic print: " + text);
        game.async(link.getRobotId(), DID_CORE, ASYNC_ORBBASIC_PRINT, text.getBytes(Charset.forName("UTF-8")));
    }

    @Override
    public void trickError(String text) {
        game.async(link.getRobotId(), DID_CORE, ASYNC_ORBBASIC_ERROR, text.getBytes(Charset.forName("UTF-8")));
    }

    @Override public int red() { return red; }
    @Override public int green() { return green; }
    @Override public int blue() { return blue; }
    @Override public int commandedSpeed() { return driveSpeed; }
    @Override public int commandedHeading() { return driveHeading; }
    @Override public boolean stabilized() { return stabilization; }

    @Override
    public int measuredSpeedCms() {
        float vx = sVx, vy = sVy;
        return Math.round((float) Math.sqrt(vx * vx + vy * vy) * 100f);
    }

    @Override
    public int yawDeg() {
        int y = Math.round(sYaw);
        return ((y % 360) + 360) % 360;
    }

    @Override public int pitchDeg() { return Math.round(sPitch); }
    @Override public int rollDeg() { return Math.round(sRoll); }
    @Override public int accelXmG() { return Math.round(sAx * 1000f); }
    @Override public int accelYmG() { return Math.round(sAy * 1000f); }
    @Override public int accelZmG() { return Math.round(sAz * 1000f); }
    @Override public int accelOnemG() { return Math.round(sAccelOne * 1000f); }
    @Override public int xPosCm() { return Math.round(sX * 100f); }
    @Override public int yPosCm() { return Math.round(sY * 100f); }

    // ------------------------------------------------------------------
    // Helpers
    // ------------------------------------------------------------------

    private byte[] bluetoothInfo() {
        // Name padded to 16, 12 hex chars of address, a 0, 3 colour-beacon chars.
        String name = "Sphero Mini";
        String addr = link.getRobotId() == null ? "000000000000" : link.getRobotId().replace(":", "");
        if (addr.length() > 12) {
            addr = addr.substring(0, 12);
        }
        while (addr.length() < 12) {
            addr = addr + "0";
        }
        byte[] out = new byte[32];
        byte[] n = name.getBytes(Charset.forName("US-ASCII"));
        System.arraycopy(n, 0, out, 0, Math.min(16, n.length));
        byte[] a = addr.toUpperCase().getBytes(Charset.forName("US-ASCII"));
        System.arraycopy(a, 0, out, 16, 12);
        out[28] = 0;
        out[29] = 'B';
        out[30] = 'B';
        out[31] = 'B';
        return out;
    }

    private static int int32(byte[] d, int o) {
        return ((d[o] & 0xff) << 24) | ((d[o + 1] & 0xff) << 16) | ((d[o + 2] & 0xff) << 8) | (d[o + 3] & 0xff);
    }

    private static byte[] bytes32(int v) {
        return new byte[]{(byte) (v >>> 24), (byte) (v >>> 16), (byte) (v >>> 8), (byte) v};
    }

    private static Reply ok() {
        return new Reply(OK, null);
    }

    private static Reply ok(byte[] data) {
        return new Reply(OK, data);
    }

    private static final class Reply {
        final int code;
        final byte[] data;

        Reply(int code, byte[] data) {
            this.code = code;
            this.data = data;
        }
    }
}
