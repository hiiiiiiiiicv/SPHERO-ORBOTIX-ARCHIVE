package com.orbotix.unity.mini;

import java.lang.reflect.Method;

/**
 * Sends things back to the game through the original UnityBridge's native
 * callbacks (deliverNotification, deliverResponse, deliverAsyncMessage).
 * They are private native methods, so they are called by reflection.
 */
final class GameBridge implements GameSink {
    private final Object bridge;
    private Method deliverNotification;
    private Method deliverResponse;
    private Method deliverAsyncMessage;

    GameBridge(Object unityBridge) {
        this.bridge = unityBridge;
        Class<?> c = unityBridge.getClass();
        try {
            deliverNotification = c.getDeclaredMethod("deliverNotification", String.class, int.class, byte.class);
            deliverNotification.setAccessible(true);
        } catch (Throwable t) {
            MiniLog.e("deliverNotification not found", t);
        }
        try {
            deliverResponse = c.getDeclaredMethod("deliverResponse", String.class, byte.class, byte.class, byte.class, byte[].class);
            deliverResponse.setAccessible(true);
        } catch (Throwable t) {
            MiniLog.e("deliverResponse not found", t);
        }
        try {
            deliverAsyncMessage = c.getDeclaredMethod("deliverAsyncMessage", String.class, byte.class, byte.class, byte[].class);
            deliverAsyncMessage.setAccessible(true);
        } catch (Throwable t) {
            MiniLog.e("deliverAsyncMessage not found", t);
        }
    }

    @Override
    public void notifyState(String robotId, int robotType, byte state) {
        MiniLog.i("-> game: state " + state + " for " + robotId);
        try {
            deliverNotification.invoke(bridge, robotId, robotType, state);
        } catch (Throwable t) {
            MiniLog.e("deliverNotification failed", t);
        }
    }

    @Override
    public void respond(String robotId, int code, int did, int cid, int seq, byte[] data) {
        // The Unity bridge matches replies by command, not by sequence number.
        try {
            deliverResponse.invoke(bridge, robotId, (byte) code, (byte) did, (byte) cid, data == null ? new byte[0] : data);
        } catch (Throwable t) {
            MiniLog.e("deliverResponse failed", t);
        }
    }

    @Override
    public void async(String robotId, int did, int cid, byte[] data) {
        try {
            deliverAsyncMessage.invoke(bridge, robotId, (byte) did, (byte) cid, data == null ? new byte[0] : data);
        } catch (Throwable t) {
            MiniLog.e("deliverAsyncMessage failed", t);
        }
    }
}
