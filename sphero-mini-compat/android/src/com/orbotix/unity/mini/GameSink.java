package com.orbotix.unity.mini;

/**
 * Where the virtual Sphero sends things back to: the Unity game in the
 * Sphero app (GameBridge) or the old Orbotix SDK inside Exile (MiniSdk).
 */
interface GameSink {
    /** Connection state, using MiniLink.N_* values. */
    void notifyState(String robotId, int robotType, byte state);

    /** Reply to a command. seq is the command's sequence number (0 if the game does not use one). */
    void respond(String robotId, int code, int did, int cid, int seq, byte[] data);

    /** Message the robot sends on its own (sensor data, collisions, orbBasic output). cid is the async id. */
    void async(String robotId, int did, int cid, byte[] data);
}
