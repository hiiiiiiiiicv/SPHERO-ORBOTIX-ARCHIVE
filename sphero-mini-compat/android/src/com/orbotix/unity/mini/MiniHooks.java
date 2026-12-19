package com.orbotix.unity.mini;

import android.content.Context;

import java.lang.reflect.Method;

/**
 * Entry points called from small hooks added to the original
 * com.orbotix.unity.UnityBridge and com.orbotix.firmware.unity.FirmwareBridge.
 *
 * Every method catches everything: a bug here must never crash the game.
 * Methods returning boolean return true when they handled the call (the
 * original method then returns straight away) and false to let the
 * original code run as before.
 */
public final class MiniHooks {
    private static MiniLink link;

    private MiniHooks() {
    }

    private static synchronized MiniLink link(Object unityBridge) {
        if (link == null && unityBridge != null) {
            Context ctx = currentActivity();
            if (ctx == null) {
                return null;
            }
            MiniLog.init(ctx);
            link = new MiniLink(ctx, new GameBridge(unityBridge));
            MiniLog.i("Mini support ready");
        }
        return link;
    }

    private static Context currentActivity() {
        try {
            Class<?> player = Class.forName("com.unity3d.player.UnityPlayer");
            return (Context) player.getField("currentActivity").get(null);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean isMini(String robotId) {
        MiniLink l = link;
        return l != null && l.isMini(robotId);
    }

    // ---- UnityBridge hooks ----

    /** UnityBridge.startDiscovery(int): also look for a Mini. Never blocks the original. */
    public static void onStartDiscovery(Object unityBridge, int protocol) {
        try {
            MiniLink l = link(unityBridge);
            if (l != null) {
                l.startScan();
            }
        } catch (Throwable t) {
            MiniLog.e("onStartDiscovery", t);
        }
    }

    /** UnityBridge.stopDiscovery(int). Never blocks the original. */
    public static void onStopDiscovery(Object unityBridge, int protocol) {
        try {
            MiniLink l = link;
            if (l != null) {
                l.stopScan();
            }
        } catch (Throwable t) {
            MiniLog.e("onStopDiscovery", t);
        }
    }

    public static boolean onConnectRobot(String robotId) {
        try {
            if (isMini(robotId)) {
                link.connect();
                return true;
            }
        } catch (Throwable t) {
            MiniLog.e("onConnectRobot", t);
        }
        return false;
    }

    public static boolean onDisconnectRobot(String robotId) {
        try {
            if (isMini(robotId)) {
                link.disconnect();
                return true;
            }
        } catch (Throwable t) {
            MiniLog.e("onDisconnectRobot", t);
        }
        return false;
    }

    public static boolean onSendCommand(String robotId, int flags, byte did, byte cid, byte[] data) {
        try {
            if (isMini(robotId)) {
                link.sendGameCommand(flags, did, cid, data);
                return true;
            }
        } catch (Throwable t) {
            MiniLog.e("onSendCommand", t);
            return isMini(robotId);
        }
        return false;
    }

    public static boolean onSleep(String robotId, byte sleepType) {
        try {
            if (isMini(robotId)) {
                link.sleepAndDisconnect();
                return true;
            }
        } catch (Throwable t) {
            MiniLog.e("onSleep", t);
        }
        return false;
    }

    /** Returns a serial number for the Mini, or null to let the original answer. */
    public static String serialNumberFor(String robotId) {
        try {
            if (isMini(robotId)) {
                return robotId;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    // ---- FirmwareBridge hooks: the Mini is never flashed ----

    /** FirmwareBridge.checkForUpdate: always "up to date" for the Mini. */
    public static boolean onFirmwareCheckForUpdate(Object firmwareBridge, String robotId) {
        try {
            if (!isMini(robotId)) {
                return false;
            }
            MiniLog.i("firmware check for Mini -> up to date");
            Method m = firmwareBridge.getClass().getDeclaredMethod("deliverFirmwareNotification", String.class, byte.class);
            m.setAccessible(true);
            m.invoke(firmwareBridge, robotId, (byte) 1); // 1 = up to date
            return true;
        } catch (Throwable t) {
            MiniLog.e("onFirmwareCheckForUpdate", t);
            return isMini(robotId);
        }
    }

    /** Any other firmware action on the Mini is ignored. */
    public static boolean isMiniFirmwareTarget(String robotId) {
        try {
            if (isMini(robotId)) {
                MiniLog.w("blocked a firmware action for the Mini");
                return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }
}
