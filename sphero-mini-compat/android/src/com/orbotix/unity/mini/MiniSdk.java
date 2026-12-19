package com.orbotix.unity.mini;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothSocket;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * Sphero Mini support for apps built on the OLD Orbotix Android SDK
 * (orbotix.robot.base / orbotix.robot.internal), such as Exile.
 *
 * That SDK talks to a classic Sphero over a Bluetooth serial socket, sending
 * v1 packets and reading v1 replies. Small hooks added to the SDK call in
 * here:
 *
 *  - RobotProvider.findRobots(): also scan for a Mini over Bluetooth LE and
 *    add it to the robot list next to any paired classic Sphero.
 *  - DeviceConnection's connect thread: for a Mini, connect over LE instead
 *    of opening a serial socket.
 *  - DeviceSession's constructor: when there is no socket, use the
 *    in-memory streams below. The SDK writes v1 packets into one; the
 *    virtual Sphero answers through the other, in v1 format.
 *
 * Every hook catches everything: a bug here must never crash the game.
 */
public final class MiniSdk implements GameSink {
    private static final long SCAN_MS = 5000;
    private static final long SCAN_AFTER_FOUND_MS = 1500;
    private static final long CONNECT_WAIT_MS = 25000;

    private static final MiniSdk SINK = new MiniSdk();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static MiniLink link;
    /** Minis seen by the last scan: address -> name. */
    private static final Map<String, String> minis = new LinkedHashMap<String, String>();
    private static boolean scanning;
    private static int scanToken;
    private static volatile Pipe pipe;
    private static volatile Pipe pendingPipe;

    private MiniSdk() {
    }

    private static synchronized MiniLink link(Context ctx) {
        if (link == null && ctx != null) {
            MiniLog.init(ctx);
            link = new MiniLink(ctx, SINK);
            link.setStabilizationOffTurnsMotorsOff(true);
            MiniLog.i("Mini support ready (old Orbotix SDK, " + ctx.getPackageName() + ")");
        }
        return link;
    }

    private static boolean isMini(String address) {
        synchronized (minis) {
            return address != null && minis.containsKey(address);
        }
    }

    // ------------------------------------------------------------------
    // Hook 1: RobotProvider.findRobots()
    // ------------------------------------------------------------------

    /**
     * Returns true when the Mini code takes over the search (the original
     * method then returns at once); false lets the original run.
     */
    public static boolean onFindRobots(final Object provider) {
        try {
            Context ctx = (Context) getField(provider, "context");
            if (ctx == null) {
                return false;
            }
            if (link(ctx) == null) {
                return false;
            }
            final BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
            if (adapter == null || !adapter.isEnabled()) {
                return false; // the original reports "Bluetooth is off"
            }
            if (scanning) {
                return true;
            }
            startScan(provider, adapter);
            return true;
        } catch (Throwable t) {
            MiniLog.e("onFindRobots", t);
            return false;
        }
    }

    @SuppressWarnings("deprecation")
    private static final BluetoothAdapter.LeScanCallback SCAN_CALLBACK = new BluetoothAdapter.LeScanCallback() {
        @Override
        public void onLeScan(BluetoothDevice device, int rssi, byte[] record) {
            try {
                String name = null;
                try {
                    name = device.getName();
                } catch (Throwable ignored) {
                }
                if (name == null) {
                    name = nameFromScanRecord(record);
                }
                if (name == null || !name.startsWith("SM-")) {
                    return;
                }
                boolean isNew;
                synchronized (minis) {
                    isNew = !minis.containsKey(device.getAddress());
                    minis.put(device.getAddress(), name);
                }
                if (isNew) {
                    MiniLog.i("found " + name + " " + device.getAddress() + " rssi=" + rssi);
                    final int token = scanToken;
                    MAIN.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            if (token == scanToken && scanning && pendingProvider != null) {
                                finishScan(pendingProvider);
                            }
                        }
                    }, SCAN_AFTER_FOUND_MS);
                }
            } catch (Throwable t) {
                MiniLog.e("scan result", t);
            }
        }
    };

    private static Object pendingProvider;

    @SuppressWarnings("deprecation")
    private static void startScan(final Object provider, BluetoothAdapter adapter) {
        scanning = true;
        final int token = ++scanToken;
        pendingProvider = provider;
        synchronized (minis) {
            minis.clear();
        }
        boolean ok = false;
        try {
            ok = adapter.startLeScan(SCAN_CALLBACK);
        } catch (Throwable t) {
            MiniLog.e("startLeScan failed (location permission?)", t);
        }
        MiniLog.i("looking for robots: paired Spheros + Sphero Mini scan (startLeScan=" + ok + ")");
        if (!ok) {
            MiniLog.toast("can't scan for a Sphero Mini: allow Location for this app and turn Location on");
            finishScan(provider);
            return;
        }
        MiniLog.toast("looking for a Sphero Mini...");
        MAIN.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (token == scanToken && scanning) {
                    finishScan(provider);
                }
            }
        }, SCAN_MS);
    }

    /** Ends the scan and hands every robot found to the SDK, as findRobots() would. */
    @SuppressWarnings({"deprecation", "unchecked"})
    private static void finishScan(Object provider) {
        if (!scanning) {
            return;
        }
        scanning = false;
        scanToken++;
        pendingProvider = null;
        BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
        try {
            adapter.stopLeScan(SCAN_CALLBACK);
        } catch (Throwable ignored) {
        }
        try {
            Set<BluetoothDevice> bonded = adapter.getBondedDevices();
            setField(provider, "bondedDevices", bonded);
            Method intro = provider.getClass().getDeclaredMethod("introducePotentialRobot", BluetoothDevice.class);
            intro.setAccessible(true);
            // Classic Spheros paired with the tablet, exactly as before.
            if (bonded != null) {
                for (BluetoothDevice d : bonded) {
                    intro.invoke(provider, d);
                }
            }
            // Minis from the scan.
            Map<String, String> found;
            synchronized (minis) {
                found = new LinkedHashMap<String, String>(minis);
            }
            for (Map.Entry<String, String> e : found.entrySet()) {
                addMini(provider, adapter.getRemoteDevice(e.getKey()), e.getValue());
            }
            MiniLog.i("robots: " + found.size() + " Mini(s), " + (bonded == null ? 0 : bonded.size()) + " paired device(s)");
            Method analyze = provider.getClass().getDeclaredMethod("analyzePairedRobots");
            analyze.setAccessible(true);
            analyze.invoke(provider);
        } catch (Throwable t) {
            MiniLog.e("finishing the robot search failed", t);
        }
    }

    /** Same as RobotProvider.introducePotentialRobot, without its classic-Sphero address check. */
    @SuppressWarnings("unchecked")
    private static void addMini(Object provider, BluetoothDevice device, String name) throws Exception {
        String address = device.getAddress();
        Method findRobot = provider.getClass().getMethod("findRobot", String.class);
        Object robot = findRobot.invoke(provider, address);
        if (robot == null) {
            Class<?> sphero = Class.forName("orbotix.sphero.Sphero");
            robot = sphero.getConstructor(BluetoothDevice.class).newInstance(device);
            try {
                Method getName = robot.getClass().getMethod("getName");
                if (getName.invoke(robot) == null) {
                    robot.getClass().getMethod("setName", String.class).invoke(robot, name);
                }
            } catch (Throwable ignored) {
            }
            Set<Object> robots = (Set<Object>) getField(provider, "robots");
            robots.add(robot);
            MiniLog.i("added " + name + " to the robot list");
        }
        Context ctx = (Context) getField(provider, "context");
        if (ctx != null) {
            Intent found = new Intent("orbotix.robot.initent.action.FOUND"); // Robot.ACTION_FOUND (sic)
            found.putExtra("orbotix.robot.RobotId", address);
            ctx.sendBroadcast(found);
        }
    }

    private static String nameFromScanRecord(byte[] r) {
        if (r == null) {
            return null;
        }
        int i = 0;
        while (i < r.length) {
            int len = r[i] & 0xff;
            if (len == 0 || i + len > r.length - 1) {
                break;
            }
            int type = r[i + 1] & 0xff;
            if (type == 0x08 || type == 0x09) {
                try {
                    return new String(r, i + 2, len - 1, "UTF-8");
                } catch (Throwable t) {
                    return null;
                }
            }
            i += len + 1;
        }
        return null;
    }

    // ------------------------------------------------------------------
    // Hook 2: DeviceConnection's connect thread
    // ------------------------------------------------------------------

    /**
     * Runs on the SDK's connect thread. Returns true when the robot is a Mini
     * (this method then did the whole connect, successful or not) and false
     * for a classic Sphero.
     */
    public static boolean onConnectThread(Object deviceConnection) {
        String address;
        Object robot;
        try {
            robot = deviceConnection.getClass().getMethod("getRobot").invoke(deviceConnection);
            BluetoothDevice device = (BluetoothDevice) robot.getClass().getMethod("getDevice").invoke(robot);
            address = device == null ? null : device.getAddress();
            if (!isMini(address)) {
                return false;
            }
        } catch (Throwable t) {
            MiniLog.e("onConnectThread", t);
            return false;
        }
        boolean ok = false;
        try {
            ok = connectMini(deviceConnection, address);
        } catch (Throwable t) {
            MiniLog.e("connecting the Mini for the SDK failed", t);
        }
        if (!ok) {
            try {
                Pipe p = pipe;
                if (p != null && p.address.equals(address)) {
                    pipe = null;
                    p.close();
                }
                if (link != null) {
                    link.disconnect();
                }
                robot.getClass().getMethod("setConnected", boolean.class).invoke(robot, false);
                setField(deviceConnection, "connecting", false);
            } catch (Throwable t) {
                MiniLog.e("cleaning up a failed connect", t);
            }
        }
        try {
            ((CountDownLatch) getField(deviceConnection, "connectionLatch")).countDown();
        } catch (Throwable t) {
            MiniLog.e("connection latch", t);
        }
        return true;
    }

    private static boolean connectMini(Object dc, String address) throws Exception {
        String name;
        synchronized (minis) {
            name = minis.get(address);
        }
        Pipe old = pipe;
        if (old != null) {
            old.close();
        }
        Pipe p = new Pipe(dc, address);
        pipe = p;
        link.connectTo(address, name);
        if (!p.online.await(CONNECT_WAIT_MS, TimeUnit.MILLISECONDS) || !p.isOnline) {
            MiniLog.w("Mini did not come online for the SDK");
            return false;
        }
        if (Boolean.TRUE.equals(getField(dc, "closed"))) {
            MiniLog.w("the app gave up on the connection while the Mini was connecting");
            return false;
        }
        // Build the SDK's session around the in-memory streams.
        Class<?> dcClass = Class.forName("orbotix.robot.internal.DeviceConnection");
        Class<?> sessionClass = Class.forName("orbotix.robot.internal.DeviceConnection$DeviceSession");
        Constructor<?> ctor = sessionClass.getDeclaredConstructor(dcClass, BluetoothSocket.class);
        ctor.setAccessible(true);
        Object session;
        synchronized (MiniSdk.class) {
            pendingPipe = p;
            try {
                session = ctor.newInstance(dc, null);
            } finally {
                pendingPipe = null;
            }
        }
        setField(dc, "session", session);
        Method start = sessionClass.getDeclaredMethod("start");
        start.setAccessible(true);
        start.invoke(session);
        // MESSAGE_ESTABLISH_CONNECTION: the SDK now runs its usual handshake.
        ((Handler) getField(dc, "responseHandler")).sendEmptyMessage(3);
        MiniLog.i("SDK session running over the Mini link");
        return true;
    }

    // ------------------------------------------------------------------
    // Hook 3: DeviceSession(BluetoothSocket) asks for its streams here
    // ------------------------------------------------------------------

    public static InputStream inputFor(BluetoothSocket socket) throws IOException {
        if (socket != null) {
            return socket.getInputStream();
        }
        Pipe p = pendingPipe;
        if (p == null) {
            throw new IOException("no socket and no Mini link");
        }
        return p.in;
    }

    public static OutputStream outputFor(BluetoothSocket socket) throws IOException {
        if (socket != null) {
            return socket.getOutputStream();
        }
        Pipe p = pendingPipe;
        if (p == null) {
            throw new IOException("no socket and no Mini link");
        }
        return p.out;
    }

    // ------------------------------------------------------------------
    // GameSink: from the virtual Sphero to the SDK
    // ------------------------------------------------------------------

    @Override
    public void notifyState(String robotId, int robotType, byte state) {
        Pipe p = pipe;
        if (p == null || !p.address.equals(robotId)) {
            return;
        }
        if (state == MiniLink.N_ONLINE) {
            p.isOnline = true;
            p.online.countDown();
        } else if (state == MiniLink.N_FAILED_CONNECT) {
            p.online.countDown();
        } else if (state == MiniLink.N_DISCONNECTED) {
            p.online.countDown();
            p.onDropped();
        }
    }

    @Override
    public void respond(String robotId, int code, int did, int cid, int seq, byte[] data) {
        Pipe p = pipe;
        if (p == null || !p.address.equals(robotId)) {
            return;
        }
        if (data == null) {
            data = new byte[0];
        }
        // FF FF, response code, sequence, length (data + checksum), data, checksum
        byte[] pkt = new byte[6 + data.length];
        pkt[0] = (byte) 0xff;
        pkt[1] = (byte) 0xff;
        pkt[2] = (byte) code;
        pkt[3] = (byte) seq;
        pkt[4] = (byte) (data.length + 1);
        System.arraycopy(data, 0, pkt, 5, data.length);
        pkt[pkt.length - 1] = checksum(pkt, 2, pkt.length - 1);
        p.in.offer(pkt);
    }

    @Override
    public void async(String robotId, int did, int cid, byte[] data) {
        Pipe p = pipe;
        if (p == null || !p.address.equals(robotId)) {
            return;
        }
        if (data == null) {
            data = new byte[0];
        }
        // FF FE, async id, length (2 bytes: data + checksum), data, checksum
        int len = data.length + 1;
        byte[] pkt = new byte[6 + data.length];
        pkt[0] = (byte) 0xff;
        pkt[1] = (byte) 0xfe;
        pkt[2] = (byte) cid;
        pkt[3] = (byte) (len >> 8);
        pkt[4] = (byte) len;
        System.arraycopy(data, 0, pkt, 5, data.length);
        pkt[pkt.length - 1] = checksum(pkt, 2, pkt.length - 1);
        p.in.offer(pkt);
    }

    private static byte checksum(byte[] b, int from, int to) {
        int sum = 0;
        for (int i = from; i < to; i++) {
            sum += b[i] & 0xff;
        }
        return (byte) ~sum;
    }

    // ------------------------------------------------------------------
    // The in-memory "socket"
    // ------------------------------------------------------------------

    private static final class Pipe {
        final Object deviceConnection;
        final String address;
        final CountDownLatch online = new CountDownLatch(1);
        volatile boolean isOnline;
        volatile boolean closed;
        final PipeIn in = new PipeIn(this);
        final PipeOut out = new PipeOut(this);

        Pipe(Object deviceConnection, String address) {
            this.deviceConnection = deviceConnection;
            this.address = address;
        }

        /** The SDK closed its session: put the Mini in a safe state and hang up. */
        void close() {
            if (closed) {
                return;
            }
            closed = true;
            in.close();
            if (pipe == this) {
                pipe = null;
            }
            if (isOnline && link != null) {
                link.disconnectLater(400);
            }
        }

        /** The Mini went away on its own: tell the SDK, like a lost serial link. */
        void onDropped() {
            if (closed) {
                return;
            }
            closed = true;
            in.close();
            if (pipe == this) {
                pipe = null;
            }
            if (!isOnline) {
                return;
            }
            MiniLog.i("Mini dropped; telling the SDK");
            try {
                // MESSAGE_ABORT
                ((Handler) getField(deviceConnection, "responseHandler")).sendEmptyMessage(1);
            } catch (Throwable t) {
                MiniLog.e("could not tell the SDK the Mini dropped", t);
            }
        }

        /** One complete v1 command from the SDK. */
        void onCommand(int sop2, int did, int cid, int seq, byte[] data) {
            if (closed || link == null) {
                return;
            }
            int flags = (sop2 & 0x01) != 0 ? 0x01 : 0x00; // bit 0 = answer wanted
            link.sendGameCommand(flags, (byte) did, (byte) cid, seq, data);
        }
    }

    /** What the SDK reads: v1 replies and async messages. */
    private static final class PipeIn extends InputStream {
        private final Pipe pipe;
        private final LinkedBlockingQueue<byte[]> queue = new LinkedBlockingQueue<byte[]>();
        private byte[] current;

        PipeIn(Pipe pipe) {
            this.pipe = pipe;
        }
        private int pos;
        private volatile boolean closed;

        void offer(byte[] packet) {
            if (!closed) {
                queue.offer(packet);
            }
        }

        private boolean fill() {
            while (current == null || pos >= current.length) {
                current = null;
                if (closed) {
                    try {
                        Thread.sleep(100); // the SDK's read loop keeps calling until it is stopped
                    } catch (InterruptedException ignored) {
                    }
                    return false;
                }
                try {
                    current = queue.poll(100, TimeUnit.MILLISECONDS);
                } catch (InterruptedException e) {
                    return false;
                }
                pos = 0;
                if (current != null) {
                    waitUntilExpected(current);
                }
            }
            return true;
        }

        /**
         * The SDK writes a command first and only then files it under its
         * sequence number. A reply that arrives in between is thrown away
         * (and the command later "times out"), so hold a reply until the SDK
         * is waiting for it, for at most 300 ms.
         */
        private void waitUntilExpected(byte[] packet) {
            if (packet.length < 4 || (packet[1] & 0xff) != 0xff || packet[3] == 0) {
                return; // async message, or a reply nobody waits for
            }
            Byte seq = Byte.valueOf(packet[3]);
            try {
                Object session = getField(pipe.deviceConnection, "session");
                if (session == null) {
                    // The connect thread is still storing the session.
                    for (int i = 0; i < 150 && session == null; i++) {
                        Thread.sleep(2);
                        session = getField(pipe.deviceConnection, "session");
                    }
                    if (session == null) {
                        return;
                    }
                }
                Map<?, ?> sent = (Map<?, ?>) getField(session, "sentQueue");
                for (int i = 0; i < 150 && !sent.containsKey(seq); i++) {
                    Thread.sleep(2);
                }
            } catch (Throwable ignored) {
            }
        }

        @Override
        public synchronized int read() {
            if (!fill()) {
                return -1;
            }
            return current[pos++] & 0xff;
        }

        @Override
        public synchronized int read(byte[] b, int off, int len) {
            if (len == 0) {
                return 0;
            }
            if (!fill()) {
                return -1;
            }
            int n = Math.min(len, current.length - pos);
            System.arraycopy(current, pos, b, off, n);
            pos += n;
            return n;
        }

        @Override
        public int available() {
            byte[] c = current;
            return c == null ? 0 : c.length - pos;
        }

        @Override
        public void close() {
            closed = true;
            queue.clear();
        }
    }

    /** What the SDK writes: v1 commands, cut into packets and handed to the virtual Sphero. */
    private static final class PipeOut extends OutputStream {
        private final Pipe pipe;
        private final ByteArrayOutputStream buf = new ByteArrayOutputStream();

        PipeOut(Pipe pipe) {
            this.pipe = pipe;
        }

        @Override
        public synchronized void write(int b) throws IOException {
            write(new byte[]{(byte) b}, 0, 1);
        }

        @Override
        public synchronized void write(byte[] b, int off, int len) throws IOException {
            if (pipe.closed) {
                throw new IOException("Mini link closed");
            }
            buf.write(b, off, len);
            byte[] all = buf.toByteArray();
            int i = 0;
            // FF, FF..F8, did, cid, seq, length (data + checksum), data, checksum
            while (all.length - i >= 6) {
                if ((all[i] & 0xff) != 0xff || (all[i + 1] & 0xf8) != 0xf8) {
                    i++;
                    continue;
                }
                int dlen = all[i + 5] & 0xff;
                if (dlen < 1) {
                    i++;
                    continue;
                }
                int total = 6 + dlen;
                if (all.length - i < total) {
                    break;
                }
                byte[] data = new byte[dlen - 1];
                System.arraycopy(all, i + 6, data, 0, data.length);
                pipe.onCommand(all[i + 1] & 0xff, all[i + 2] & 0xff, all[i + 3] & 0xff, all[i + 4] & 0xff, data);
                i += total;
            }
            buf.reset();
            if (i < all.length) {
                buf.write(all, i, all.length - i);
            }
        }

        @Override
        public void close() {
            pipe.close();
        }
    }

    // ------------------------------------------------------------------
    // Reflection helpers (the SDK's fields are private)
    // ------------------------------------------------------------------

    private static Field findField(Class<?> c, String name) throws NoSuchFieldException {
        for (Class<?> k = c; k != null; k = k.getSuperclass()) {
            try {
                Field f = k.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException ignored) {
            }
        }
        throw new NoSuchFieldException(name);
    }

    static Object getField(Object o, String name) throws Exception {
        return findField(o.getClass(), name).get(o);
    }

    static void setField(Object o, String name, Object value) throws Exception {
        findField(o.getClass(), name).set(o, value);
    }
}
