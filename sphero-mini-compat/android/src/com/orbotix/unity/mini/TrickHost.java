package com.orbotix.unity.mini;

/**
 * What the trick players (macros and orbBasic) can do to the ball and read
 * from it. Implemented by VirtualSphero, which turns each call into Mini
 * commands. Headings are in degrees, 0-359; speeds 0-255.
 */
interface TrickHost {
    void trickRgb(int r, int g, int b);

    void trickBackLed(int value);

    /** Roll at speed towards heading (speed 0 just turns to face heading). */
    void trickRoll(int speed, int heading);

    /** Raw motor power; modes 0 off, 1 forward, 2 reverse. */
    void trickRaw(int leftMode, int leftSpeed, int rightMode, int rightSpeed);

    /** Stabilisation on/off (the Mini can't switch it off; "on" resumes control after raw motors). */
    void trickStabilization(boolean on);

    /** orbBasic "print": sent to the game as an orbBasic print message. */
    void trickPrint(String text);

    /** orbBasic error: sent to the game as an orbBasic error message. */
    void trickError(String text);

    // Current state, for orbBasic variables and macro "wait until stopped".
    int red();

    int green();

    int blue();

    int commandedSpeed();

    int commandedHeading();

    boolean stabilized();

    /** Measured speed in cm/s. */
    int measuredSpeedCms();

    /** Yaw 0-359, pitch and roll -180..180, in degrees. */
    int yawDeg();

    int pitchDeg();

    int rollDeg();

    /** Accelerometer in milli-G. */
    int accelXmG();

    int accelYmG();

    int accelZmG();

    /** Overall acceleration ("accel one") in milli-G, about 1000 at rest. */
    int accelOnemG();

    /** Position in cm since the last locator reset. */
    int xPosCm();

    int yPosCm();
}
