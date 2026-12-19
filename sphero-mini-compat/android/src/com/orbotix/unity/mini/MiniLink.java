package com.orbotix.unity.mini;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;

import java.nio.charset.Charset;
import java.util.ArrayDeque;
import java.util.Iterator;
import java.util.UUID;

/**
 * Bluetooth link to a Sphero Mini: scan, connect, handshake, wake, and a
 * queue that sends writes one at a time (Android only allows one GATT
 * operation in flight).
 *
 * All state lives on one worker thread; Bluetooth callbacks are posted to it.
 */
final class MiniLink {
    static final UUID CH_API = UUID.fromString("00010002-574f-4f20-5370-6865726f2121");
    static final UUID CH_SUBS = UUID.fromString("00020003-574f-4f20-5370-6865726f2121");
    static final UUID CH_ANTIDOS = UUID.fromString("00020005-574f-4f20-5370-6865726f2121");
    static final UUID CCCD = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb");
    static final byte[] HANDSHAKE = "usetheforce...band".getBytes(Charset.forName("US-ASCII"));

    /** Robot type the game is told about: 3 = Sphero (classic). */
    static final int GAME_ROBOT_TYPE = 3;

    // Connection notifications understood by the game.
    static final byte N_CONNECTING = 0;
    static final byte N_CONNECTED = 1;
    static final byte N_ONLINE = 2;
    static final byte N_OFFLINE = 3;
    static final byte N_DISCONNECTED = 4;
    static final byte N_FAILED_CONNECT = 5;

    static final int ST_IDLE = 0;
    static final int ST_SCANNING = 1;
    static final int ST_CONNECTING = 2;
    static final int ST_ONLINE = 3;

    private static final long OP_TIMEOUT_MS = 1500;
    private static final long KEEPALIVE_MS = 4000;
    private static final long CONNECT_TIMEOUT_MS = 15000;

    private final Context context;
    private final GameSink game;
    private final Handler worker;
    private final VirtualSphero sphero;
    private final V2Packet.Parser parser;

    private BluetoothAdapter adapter;
    private BluetoothGatt gatt;
    private BluetoothGattCharacteristic apiChar;
    private String robotId;
    private int state = ST_IDLE;
    private boolean scanWanted;
    private boolean everOnline;
    private long lastWriteAt;
    private int connectAttempt;

    private final ArrayDeque<Op> ops = new ArrayDeque<Op>();
    private Op current;
    private int opToken;

    MiniLink(Context context, GameSink game) {
        this.context = context.getApplicationContext();
        this.game = game;
        HandlerThread t = new HandlerThread("SpheroMini");
        t.start();
        this.worker = new Handler(t.getLooper());
        this.sphero = new VirtualSphero(this, game);
        this.parser = new V2Packet.Parser(new V2Packet.Listener() {
            @Override
            public void onPacket(V2Packet.Incoming p) {
                sphero.onMiniPacket(p);
            }
        });
    }

    // ------------------------------------------------------------------
    // Called by the game (via MiniHooks). Everything hops to the worker.
    // ------------------------------------------------------------------

    String getRobotId() {
        return robotId;
    }

    boolean isMini(String id) {
        return id != null && id.equals(robotId);
    }

    void startScan() {
        worker.post(new Runnable() {
            @Override
            public void run() {
                scanWanted = true;
                if (state == ST_IDLE) {
                    beginScan();
                }
            }
        });
    }

    void stopScan() {
        worker.post(new Runnable() {
            @Override
            public void run() {
                scanWanted = false;
                if (state == ST_SCANNING) {
                    endScan();
                    state = ST_IDLE;
                }
            }
        });
    }

    void connect() {
        // The Mini is connected automatically as soon as it is found, like
        // the original app did with a classic Sphero. Nothing extra to do.
        MiniLog.i("connect() requested by game; state=" + state);
    }

    void disconnect() {
        worker.post(new Runnable() {
            @Override
            public void run() {
                MiniLog.i("disconnect requested by game");
                closeGatt(true);
            }
        });
    }

    /** Puts the Mini to sleep, then disconnects. */
    void sleepAndDisconnect() {
        worker.post(new Runnable() {
            @Override
            public void run() {
                if (state != ST_ONLINE) {
                    return;
                }
                MiniLog.i("sleep: sending sleep sequence to Mini");
                sendMini(0x13, 0x01, null, null); // sleep
                worker.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        closeGatt(true);
                    }
                }, 800);
            }
        });
    }

    void sendGameCommand(int flags, byte did, byte cid, byte[] data) {
        sendGameCommand(flags, did, cid, 0, data);
    }

    void sendGameCommand(final int flags, final byte did, final byte cid, final int seq, final byte[] data) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                sphero.handleGameCommand(flags, did & 0xff, cid & 0xff, seq & 0xff, data == null ? new byte[0] : data);
            }
        });
    }

    /**
     * Connects straight to a Mini whose address is already known (Exile:
     * the SDK picked it from the robot list). No scanning.
     */
    void connectTo(final String address, final String name) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                scanWanted = false;
                if (state == ST_SCANNING) {
                    endScan();
                }
                if (gatt != null) {
                    closeGattQuietly();
                }
                state = ST_IDLE;
                if (adapter == null) {
                    adapter = BluetoothAdapter.getDefaultAdapter();
                }
                if (adapter == null || !adapter.isEnabled()) {
                    robotId = address;
                    failConnect("Bluetooth is off");
                    return;
                }
                BluetoothDevice device;
                try {
                    device = adapter.getRemoteDevice(address);
                } catch (Throwable t) {
                    MiniLog.e("bad Mini address " + address, t);
                    robotId = address;
                    failConnect("bad address");
                    return;
                }
                robotId = address;
                MiniLog.i("connecting straight to " + name + " " + address);
                beginConnect(device, name == null ? "Sphero Mini" : name);
            }
        });
    }

    /** Disconnects after a short pause, so commands already queued (stop, lights off) still go out. */
    void disconnectLater(long delayMs) {
        worker.postDelayed(new Runnable() {
            @Override
            public void run() {
                MiniLog.i("disconnect requested by app");
                closeGatt(true);
            }
        }, delayMs);
    }

    /** Exile holds the ball in the hand: "stabilisation off" turns the motors off instead. */
    void setStabilizationOffTurnsMotorsOff(boolean on) {
        sphero.setStabilizationOffTurnsMotorsOff(on);
    }

    void post(Runnable r, long delayMs) {
        worker.postDelayed(r, delayMs);
    }

    /**
     * Queue a command for the Mini. If tag is not null, any queued
     * (not yet sent) command with the same tag is replaced, so a stream of
     * joystick updates never builds up a backlog.
     */
    void sendMini(int did, int cid, byte[] data, String tag) {
        if (apiChar == null || gatt == null) {
            return;
        }
        Op op = Op.write(apiChar, V2Packet.build(did, cid, data), tag);
        enqueue(op);
    }

    // ------------------------------------------------------------------
    // Scanning
    // ------------------------------------------------------------------

    @SuppressWarnings("deprecation")
    private final BluetoothAdapter.LeScanCallback scanCallback = new BluetoothAdapter.LeScanCallback() {
        @Override
        public void onLeScan(final BluetoothDevice device, final int rssi, final byte[] scanRecord) {
            worker.post(new Runnable() {
                @Override
                public void run() {
                    onFound(device, rssi, scanRecord);
                }
            });
        }
    };

    @SuppressWarnings("deprecation")
    private void beginScan() {
        if (adapter == null) {
            adapter = BluetoothAdapter.getDefaultAdapter();
        }
        if (adapter == null || !adapter.isEnabled()) {
            MiniLog.w("Bluetooth is off or missing; not scanning for a Mini");
            return;
        }
        try {
            boolean ok = adapter.startLeScan(scanCallback);
            state = ST_SCANNING;
            MiniLog.i("scanning for Sphero Mini (startLeScan=" + ok + ")");
        } catch (Throwable t) {
            MiniLog.e("startLeScan failed (location permission?)", t);
        }
    }

    @SuppressWarnings("deprecation")
    private void endScan() {
        try {
            if (adapter != null) {
                adapter.stopLeScan(scanCallback);
            }
        } catch (Throwable t) {
            MiniLog.e("stopLeScan failed", t);
        }
    }

    private void onFound(BluetoothDevice device, int rssi, byte[] record) {
        if (state != ST_SCANNING) {
            return;
        }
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
        MiniLog.i("found " + name + " " + device.getAddress() + " rssi=" + rssi);
        endScan();
        robotId = device.getAddress();
        beginConnect(device, name);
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
    // Connecting
    // ------------------------------------------------------------------

    private void beginConnect(BluetoothDevice device, String name) {
        state = ST_CONNECTING;
        everOnline = false;
        final int attempt = ++connectAttempt;
        game.notifyState(robotId, GAME_ROBOT_TYPE, N_CONNECTING);
        MiniLog.toast("connecting to " + name + "...");
        try {
            if (Build.VERSION.SDK_INT >= 23) {
                gatt = device.connectGatt(context, false, gattCallback, BluetoothDevice.TRANSPORT_LE);
            } else {
                gatt = device.connectGatt(context, false, gattCallback);
            }
        } catch (Throwable t) {
            MiniLog.e("connectGatt failed", t);
            failConnect("could not start connection");
            return;
        }
        worker.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (attempt == connectAttempt && state == ST_CONNECTING) {
                    MiniLog.w("connection timed out");
                    failConnect("connection timed out");
                }
            }
        }, CONNECT_TIMEOUT_MS);
    }

    private void failConnect(String why) {
        MiniLog.toast("connect failed: " + why);
        String id = robotId;
        closeGattQuietly();
        state = ST_IDLE;
        if (id != null) {
            game.notifyState(id, GAME_ROBOT_TYPE, N_FAILED_CONNECT);
        }
        if (scanWanted) {
            worker.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (state == ST_IDLE && scanWanted) {
                        beginScan();
                    }
                }
            }, 1500);
        }
    }

    private final BluetoothGattCallback gattCallback = new BluetoothGattCallback() {
        @Override
        public void onConnectionStateChange(final BluetoothGatt g, final int status, final int newState) {
            worker.post(new Runnable() {
                @Override
                public void run() {
                    onConnectionChanged(g, status, newState);
                }
            });
        }

        @Override
        public void onServicesDiscovered(final BluetoothGatt g, final int status) {
            worker.post(new Runnable() {
                @Override
                public void run() {
                    onServices(g, status);
                }
            });
        }

        @Override
        public void onCharacteristicWrite(BluetoothGatt g, BluetoothGattCharacteristic c, final int status) {
            worker.post(new Runnable() {
                @Override
                public void run() {
                    opDone(status);
                }
            });
        }

        @Override
        public void onDescriptorWrite(BluetoothGatt g, BluetoothGattDescriptor d, final int status) {
            worker.post(new Runnable() {
                @Override
                public void run() {
                    opDone(status);
                }
            });
        }

        @Override
        public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic c) {
            final byte[] value = c.getValue();
            if (value == null) {
                return;
            }
            final byte[] copy = value.clone();
            worker.post(new Runnable() {
                @Override
                public void run() {
                    parser.push(copy);
                }
            });
        }
    };

    private void onConnectionChanged(BluetoothGatt g, int status, int newState) {
        if (g != gatt) {
            try {
                g.close();
            } catch (Throwable ignored) {
            }
            return;
        }
        MiniLog.i("connection state " + newState + " (status " + status + ")");
        if (newState == BluetoothProfile.STATE_CONNECTED) {
            worker.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (gatt != null) {
                        boolean ok = gatt.discoverServices();
                        MiniLog.i("discoverServices=" + ok);
                    }
                }
            }, 400);
        } else if (newState == BluetoothProfile.STATE_DISCONNECTED) {
            if (state == ST_CONNECTING && !everOnline) {
                failConnect("Mini dropped the connection (status " + status + ")");
            } else {
                MiniLog.toast("disconnected");
                closeGatt(true);
            }
        }
    }

    private void onServices(BluetoothGatt g, int status) {
        if (g != gatt) {
            return;
        }
        if (status != BluetoothGatt.GATT_SUCCESS) {
            failConnect("service discovery failed (" + status + ")");
            return;
        }
        BluetoothGattCharacteristic api = findChar(CH_API);
        BluetoothGattCharacteristic anti = findChar(CH_ANTIDOS);
        BluetoothGattCharacteristic subs = findChar(CH_SUBS);
        if (api == null || anti == null) {
            failConnect("this does not look like a Sphero Mini (missing characteristics)");
            return;
        }
        apiChar = api;
        parser.reset();
        ops.clear();
        current = null;

        // 1. Handshake, so the Mini does not hang up on us.
        enqueue(Op.write(anti, HANDSHAKE, null));
        // 2. Listen for data coming back.
        enqueue(Op.notify(api));
        if (subs != null) {
            enqueue(Op.notify(subs));
        }
        // 3. Wake the ball (LED and balance system on).
        enqueue(Op.delay(250));
        enqueue(Op.write(api, V2Packet.build(0x13, 0x0d, null), null));
        enqueue(Op.delay(400));
        enqueue(Op.run(new Runnable() {
            @Override
            public void run() {
                goOnline();
            }
        }));
    }

    private BluetoothGattCharacteristic findChar(UUID uuid) {
        if (gatt == null) {
            return null;
        }
        for (BluetoothGattService s : gatt.getServices()) {
            BluetoothGattCharacteristic c = s.getCharacteristic(uuid);
            if (c != null) {
                return c;
            }
        }
        return null;
    }

    private void goOnline() {
        if (state != ST_CONNECTING) {
            return;
        }
        state = ST_ONLINE;
        everOnline = true;
        sphero.onConnected();
        MiniLog.toast("connected");
        game.notifyState(robotId, GAME_ROBOT_TYPE, N_CONNECTED);
        game.notifyState(robotId, GAME_ROBOT_TYPE, N_ONLINE);
        scheduleKeepAlive();
    }

    private void scheduleKeepAlive() {
        worker.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (state != ST_ONLINE) {
                    return;
                }
                if (System.currentTimeMillis() - lastWriteAt > KEEPALIVE_MS - 500) {
                    sphero.keepAlive();
                }
                scheduleKeepAlive();
            }
        }, KEEPALIVE_MS);
    }

    private void closeGatt(boolean notifyGame) {
        boolean wasConnected = state == ST_ONLINE || state == ST_CONNECTING;
        String id = robotId;
        closeGattQuietly();
        state = ST_IDLE;
        if (notifyGame && wasConnected && id != null) {
            game.notifyState(id, GAME_ROBOT_TYPE, N_OFFLINE);
            game.notifyState(id, GAME_ROBOT_TYPE, N_DISCONNECTED);
        }
        sphero.onDisconnected();
        if (scanWanted) {
            worker.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (state == ST_IDLE && scanWanted) {
                        beginScan();
                    }
                }
            }, 1500);
        }
    }

    private void closeGattQuietly() {
        ops.clear();
        current = null;
        apiChar = null;
        if (gatt != null) {
            try {
                gatt.disconnect();
            } catch (Throwable ignored) {
            }
            try {
                gatt.close();
            } catch (Throwable ignored) {
            }
            gatt = null;
        }
    }

    // ------------------------------------------------------------------
    // Operation queue
    // ------------------------------------------------------------------

    private void enqueue(Op op) {
        if (op.tag != null) {
            Iterator<Op> it = ops.iterator();
            while (it.hasNext()) {
                if (op.tag.equals(it.next().tag)) {
                    it.remove();
                }
            }
        }
        ops.addLast(op);
        pump();
    }

    private void pump() {
        while (current == null && !ops.isEmpty()) {
            Op op = ops.pollFirst();
            if (gatt == null) {
                ops.clear();
                return;
            }
            switch (op.kind) {
                case Op.RUN:
                    op.runnable.run();
                    continue;
                case Op.DELAY:
                    current = op;
                    armTimeout(op.delayMs, false);
                    return;
                case Op.WRITE: {
                    BluetoothGattCharacteristic c = op.characteristic;
                    int props = c.getProperties();
                    if ((props & BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE) != 0) {
                        c.setWriteType(BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE);
                    } else {
                        c.setWriteType(BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT);
                    }
                    c.setValue(op.bytes);
                    boolean ok = false;
                    try {
                        ok = gatt.writeCharacteristic(c);
                    } catch (Throwable t) {
                        MiniLog.e("writeCharacteristic threw", t);
                    }
                    lastWriteAt = System.currentTimeMillis();
                    if (!ok) {
                        MiniLog.w("write refused, retrying shortly");
                        ops.addFirst(op);
                        current = Op.delay(30);
                        armTimeout(30, false);
                        return;
                    }
                    current = op;
                    armTimeout(OP_TIMEOUT_MS, true);
                    return;
                }
                case Op.NOTIFY: {
                    BluetoothGattCharacteristic c = op.characteristic;
                    boolean ok = false;
                    try {
                        gatt.setCharacteristicNotification(c, true);
                        BluetoothGattDescriptor d = c.getDescriptor(CCCD);
                        if (d != null) {
                            boolean indicate = (c.getProperties() & BluetoothGattCharacteristic.PROPERTY_NOTIFY) == 0
                                    && (c.getProperties() & BluetoothGattCharacteristic.PROPERTY_INDICATE) != 0;
                            d.setValue(indicate ? BluetoothGattDescriptor.ENABLE_INDICATION_VALUE
                                    : BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE);
                            ok = gatt.writeDescriptor(d);
                        }
                    } catch (Throwable t) {
                        MiniLog.e("enable notifications failed", t);
                    }
                    if (!ok) {
                        MiniLog.w("could not enable notifications on " + c.getUuid());
                        continue;
                    }
                    current = op;
                    armTimeout(OP_TIMEOUT_MS, true);
                    return;
                }
                default:
                    continue;
            }
        }
    }

    private void armTimeout(long ms, final boolean isTimeout) {
        final int token = ++opToken;
        worker.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (token != opToken || current == null) {
                    return;
                }
                if (isTimeout) {
                    MiniLog.w("Bluetooth operation timed out; continuing");
                }
                current = null;
                pump();
            }
        }, ms);
    }

    private void opDone(int status) {
        if (current == null) {
            return;
        }
        if (status != BluetoothGatt.GATT_SUCCESS) {
            MiniLog.w("Bluetooth operation finished with status " + status);
        }
        opToken++;
        current = null;
        pump();
    }

    private static final class Op {
        static final int WRITE = 1;
        static final int NOTIFY = 2;
        static final int DELAY = 3;
        static final int RUN = 4;

        int kind;
        BluetoothGattCharacteristic characteristic;
        byte[] bytes;
        String tag;
        long delayMs;
        Runnable runnable;

        static Op write(BluetoothGattCharacteristic c, byte[] bytes, String tag) {
            Op op = new Op();
            op.kind = WRITE;
            op.characteristic = c;
            op.bytes = bytes;
            op.tag = tag;
            return op;
        }

        static Op notify(BluetoothGattCharacteristic c) {
            Op op = new Op();
            op.kind = NOTIFY;
            op.characteristic = c;
            return op;
        }

        static Op delay(long ms) {
            Op op = new Op();
            op.kind = DELAY;
            op.delayMs = ms;
            return op;
        }

        static Op run(Runnable r) {
            Op op = new Op();
            op.kind = RUN;
            op.runnable = r;
            return op;
        }
    }
}
