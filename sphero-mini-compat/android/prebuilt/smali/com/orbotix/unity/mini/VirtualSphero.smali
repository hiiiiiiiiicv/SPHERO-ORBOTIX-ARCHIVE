.class final Lcom/orbotix/unity/mini/VirtualSphero;
.super Ljava/lang/Object;
.source "VirtualSphero.java"

# interfaces
.implements Lcom/orbotix/unity/mini/TrickHost;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/orbotix/unity/mini/VirtualSphero$Reply;
    }
.end annotation


# static fields
.field private static final ASYNC_COLLISION:I = 0x7

.field private static final ASYNC_ORBBASIC_ERROR:I = 0x9

.field private static final ASYNC_ORBBASIC_PRINT:I = 0x8

.field private static final ASYNC_SENSOR_DATA:I = 0x3

.field private static final COLLISION_MIN_GAP_MS:J = 0x1f4L

.field private static final DID_CORE:I = 0x0

.field private static final DID_SPHERO:I = 0x2

.field private static final ERR_GENERAL:I = 0x1

.field private static final MAX_HAND_TILT_RAD:F

.field private static final MAX_STEP_M:F = 0.05f

.field private static final M_ACCEL:I = 0xe000

.field private static final M_ACCEL_ONE:I = 0x200

.field private static final M_ATTITUDE:I = 0x70000

.field private static final M_DRIVE:I = 0x16

.field private static final M_DRIVE_RAW_MOTORS:I = 0x1

.field private static final M_DRIVE_RESET_YAW:I = 0x6

.field private static final M_DRIVE_STABILIZATION:I = 0xc

.field private static final M_DRIVE_WITH_HEADING:I = 0x7

.field private static final M_EXT_GYRO:I = 0x3800000

.field private static final M_IO:I = 0x1a

.field private static final M_IO_LEDS:I = 0xe

.field private static final M_LOCATOR:I = 0x60

.field private static final M_POWER:I = 0x13

.field private static final M_POWER_SLEEP:I = 0x1

.field private static final M_POWER_WAKE:I = 0xd

.field private static final M_QUAT:I = 0x3c00000

.field private static final M_SENSOR:I = 0x18

.field private static final M_SENSOR_COLLISION_CONFIG:I = 0x11

.field private static final M_SENSOR_COLLISION_DATA:I = 0x12

.field private static final M_SENSOR_COLLISION_NOTIFY:I = 0x14

.field private static final M_SENSOR_EXT_STREAM_MASK:I = 0xc

.field private static final M_SENSOR_RESET_LOCATOR:I = 0x13

.field private static final M_SENSOR_STREAM_DATA:I = 0x2

.field private static final M_SENSOR_STREAM_MASK:I = 0x0

.field private static final M_TRICK_SENSORS:I = 0x7e278

.field private static final M_VELOCITY:I = 0x18

.field private static final OK:I = 0x0

.field private static final SHELL_RADIUS_M:F = 0.021f

.field private static final STILL_IGNORE_MS:J = 0x320L

.field private static final V1_ACCEL:J = 0xe000L

.field private static final V1_ACCEL_RAW:J = 0xe0000000L

.field private static final V1_ATTITUDE:J = 0x70000L

.field private static final V1_GYRO:J = 0x1c00L

.field private static final V1_GYRO_RAW:J = 0x1c000000L

.field private static final V1_LOCATION:J = 0xc00000000000000L

.field private static final V1_QUAT:J = -0x1000000000000000L

.field private static final V1_VELOCITY:J = 0x180000000000000L

.field private static final VERSIONING:[B


# instance fields
.field private autoReconnect:Z

.field private autoReconnectTime:I

.field private autonomyFlags:I

.field private volatile backLight:I

.field private volatile blue:I

.field private collisionCount:I

.field private collisionsDropped:I

.field private collisionsKept:I

.field private volatile driveHeading:I

.field private volatile driveSpeed:I

.field private final game:Lcom/orbotix/unity/mini/GameSink;

.field private volatile green:I

.field private handHavePos:Z

.field private handLastX:F

.field private handLastY:F

.field private handLogMs:J

.field private handMisalignA:D

.field private handMisalignB:D

.field private handNoseDown:D

.field private handPackets:J

.field private handPitchSamples:I

.field private handPitchVsAccel:D

.field private volatile handTiltActive:Z

.field private lastCollisionMs:J

.field private volatile lastDriveChangeMs:J

.field private volatile lastMovingMs:J

.field private final link:Lcom/orbotix/unity/mini/MiniLink;

.field private macro:Lcom/orbotix/unity/mini/MacroRunner;

.field private final macroChunks:Ljava/io/ByteArrayOutputStream;

.field private final macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

.field private volatile miniExtMask:I

.field private volatile miniMask:I

.field private final orbBasicSource:Ljava/io/ByteArrayOutputStream;

.field private persistentFlags:I

.field private program:Lcom/orbotix/unity/mini/OrbBasic;

.field private volatile rawActive:Z

.field private volatile red:I

.field private volatile sAccelOne:F

.field private volatile sAx:F

.field private volatile sAy:F

.field private volatile sAz:F

.field private volatile sPitch:F

.field private volatile sRoll:F

.field private volatile sVx:F

.field private volatile sVy:F

.field private volatile sX:F

.field private volatile sY:F

.field private volatile sYaw:F

.field private volatile stabOffTurnsMotorsOff:Z

.field private volatile stabilization:Z

.field private volatile streamMask:J

.field private streamMismatches:I

.field private streamPackets:I

.field private tempMacro:[B

.field private temporaryFlags:I

.field private trickCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 85
    const/16 v0, 0xa

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/orbotix/unity/mini/VirtualSphero;->VERSIONING:[B

    .line 470
    const-wide v0, 0x4055400000000000L    # 85.0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/orbotix/unity/mini/VirtualSphero;->MAX_HAND_TILT_RAD:F

    return-void

    .line 85
    :array_0
    .array-data 1
        0x2t
        0x2t
        0x1t
        0x1t
        0x32t
        0x40t
        0x20t
        0x30t
        0x1t
        0xat
    .end array-data
.end method

.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink;Lcom/orbotix/unity/mini/GameSink;)V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    const/16 v0, 0xff

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    .line 91
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->backLight:I

    .line 92
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->persistentFlags:I

    .line 93
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->temporaryFlags:I

    .line 94
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autonomyFlags:I

    .line 95
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autoReconnect:Z

    .line 96
    const/4 v0, 0x5

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autoReconnectTime:I

    .line 97
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabilization:Z

    .line 100
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMask:J

    .line 101
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniMask:I

    .line 102
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniExtMask:I

    .line 103
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamPackets:I

    .line 104
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMismatches:I

    .line 105
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionCount:I

    .line 113
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveSpeed:I

    .line 114
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveHeading:I

    .line 115
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastDriveChangeMs:J

    .line 116
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastMovingMs:J

    .line 117
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastCollisionMs:J

    .line 118
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionsKept:I

    .line 119
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionsDropped:I

    .line 122
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sAccelOne:F

    .line 123
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->rawActive:Z

    .line 128
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabOffTurnsMotorsOff:Z

    .line 131
    new-instance v0, Lcom/orbotix/unity/mini/MacroRunner$Params;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MacroRunner$Params;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    .line 132
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    .line 134
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->orbBasicSource:Ljava/io/ByteArrayOutputStream;

    .line 137
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->trickCount:I

    .line 140
    iput-object p1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    .line 141
    iput-object p2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->game:Lcom/orbotix/unity/mini/GameSink;

    .line 142
    return-void
.end method

.method static synthetic access$000(Lcom/orbotix/unity/mini/VirtualSphero;)Lcom/orbotix/unity/mini/MiniLink;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    return-object v0
.end method

.method private bluetoothInfo()[B
    .locals 8

    .prologue
    const/16 v7, 0x10

    const/16 v6, 0x42

    const/16 v5, 0xc

    const/4 v4, 0x0

    .line 945
    const-string v1, "Sphero Mini"

    .line 946
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "000000000000"

    .line 947
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v5, :cond_0

    .line 948
    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 950
    :cond_0
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v5, :cond_2

    .line 951
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 946
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 953
    :cond_2
    const/16 v2, 0x20

    new-array v2, v2, [B

    .line 954
    const-string v3, "US-ASCII"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 955
    array-length v3, v1

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 956
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 957
    invoke-static {v0, v4, v2, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 958
    const/16 v0, 0x1c

    aput-byte v4, v2, v0

    .line 959
    const/16 v0, 0x1d

    aput-byte v6, v2, v0

    .line 960
    const/16 v0, 0x1e

    aput-byte v6, v2, v0

    .line 961
    const/16 v0, 0x1f

    aput-byte v6, v2, v0

    .line 962
    return-object v2
.end method

.method private static bytes32(I)[B
    .locals 3

    .prologue
    .line 970
    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v1, 0x0

    ushr-int/lit8 v2, p0, 0x18

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    ushr-int/lit8 v2, p0, 0x10

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    ushr-int/lit8 v2, p0, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    return-object v0
.end method

.method private configureCollisions([B)V
    .locals 7

    .prologue
    const/4 v2, 0x6

    const/4 v6, 0x0

    const/16 v5, 0x18

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 602
    array-length v0, p1

    if-ge v0, v2, :cond_0

    .line 625
    :goto_0
    return-void

    .line 605
    :cond_0
    aget-byte v0, p1, v3

    and-int/lit16 v0, v0, 0xff

    .line 606
    if-nez v0, :cond_1

    .line 607
    const-string v0, "collisions off"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 608
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x11

    new-array v2, v2, [B

    invoke-virtual {v0, v5, v1, v2, v6}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 609
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x14

    new-array v2, v4, [B

    aput-byte v3, v2, v3

    invoke-virtual {v0, v5, v1, v2, v6}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    goto :goto_0

    .line 620
    :cond_1
    new-array v0, v2, [B

    aput-byte v4, v0, v3

    const/16 v1, 0x3c

    aput-byte v1, v0, v4

    const/4 v1, 0x2

    const/16 v2, 0x5a

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    const/16 v2, 0x32

    aput-byte v2, v0, v1

    const/4 v1, 0x4

    const/16 v2, 0x4b

    aput-byte v2, v0, v1

    const/4 v1, 0x5

    const/4 v2, 0x5

    aget-byte v2, p1, v2

    aput-byte v2, v0, v1

    .line 621
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "game asked for collisions: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/orbotix/unity/mini/MiniLog;->hex([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 622
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "collisions on: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->hex([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 623
    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v2, 0x11

    invoke-virtual {v1, v5, v2, v0, v6}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 624
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x14

    new-array v2, v4, [B

    aput-byte v4, v2, v3

    invoke-virtual {v0, v5, v1, v2, v6}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    goto/16 :goto_0
.end method

.method private core(I[B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;
    .locals 6

    .prologue
    const/4 v5, 0x4

    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 194
    sparse-switch p1, :sswitch_data_0

    .line 245
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    :goto_0
    return-object v0

    .line 196
    :sswitch_0
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 198
    :sswitch_1
    const-string v0, "game asked for versions"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 199
    sget-object v0, Lcom/orbotix/unity/mini/VirtualSphero;->VERSIONING:[B

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 201
    :sswitch_2
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 203
    :sswitch_3
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->bluetoothInfo()[B

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 205
    :sswitch_4
    array-length v2, p2

    if-lt v2, v3, :cond_1

    .line 206
    aget-byte v2, p2, v0

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    iput-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autoReconnect:Z

    .line 207
    aget-byte v0, p2, v1

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autoReconnectTime:I

    .line 209
    :cond_1
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 211
    :sswitch_5
    new-array v3, v3, [B

    iget-boolean v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autoReconnect:Z

    if-eqz v2, :cond_2

    move v2, v1

    :goto_1
    int-to-byte v2, v2

    aput-byte v2, v3, v0

    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autoReconnectTime:I

    int-to-byte v0, v0

    aput-byte v0, v3, v1

    invoke-static {v3}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    :cond_2
    move v2, v0

    goto :goto_1

    .line 213
    :sswitch_6
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 217
    :sswitch_7
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 219
    :sswitch_8
    const-string v0, "game asked the ball to sleep"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 220
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    new-instance v1, Lcom/orbotix/unity/mini/VirtualSphero$1;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/VirtualSphero$1;-><init>(Lcom/orbotix/unity/mini/VirtualSphero;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Lcom/orbotix/unity/mini/MiniLink;->post(Ljava/lang/Runnable;J)V

    .line 226
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 228
    :sswitch_9
    new-array v1, v1, [B

    aput-byte v0, v1, v0

    invoke-static {v1}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 230
    :sswitch_a
    new-array v0, v5, [B

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 232
    :sswitch_b
    const/16 v1, 0xc

    new-array v3, v1, [B

    move v2, v0

    .line 233
    :goto_2
    if-ge v2, v5, :cond_4

    .line 234
    array-length v1, p2

    if-ge v2, v1, :cond_3

    aget-byte v1, p2, v2

    .line 235
    :goto_3
    aput-byte v1, v3, v2

    .line 236
    add-int/lit8 v4, v2, 0x4

    aput-byte v1, v3, v4

    .line 237
    add-int/lit8 v4, v2, 0x8

    aput-byte v1, v3, v4

    .line 233
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2

    :cond_3
    move v1, v0

    .line 234
    goto :goto_3

    .line 239
    :cond_4
    invoke-static {v3}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 242
    :sswitch_c
    const-string v0, "blocked jump-to-bootloader"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 243
    new-instance v0, Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/orbotix/unity/mini/VirtualSphero$Reply;-><init>(I[B)V

    goto/16 :goto_0

    .line 194
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_1
        0x10 -> :sswitch_2
        0x11 -> :sswitch_3
        0x12 -> :sswitch_4
        0x13 -> :sswitch_5
        0x20 -> :sswitch_6
        0x21 -> :sswitch_7
        0x22 -> :sswitch_8
        0x24 -> :sswitch_7
        0x25 -> :sswitch_7
        0x26 -> :sswitch_9
        0x27 -> :sswitch_a
        0x30 -> :sswitch_c
        0x51 -> :sswitch_b
    .end sparse-switch

    .line 213
    :array_0
    .array-data 1
        0x1t
        0x2t
        0x1t
        -0x7at
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private handTilt(FFFFFF)[F
    .locals 18

    .prologue
    .line 496
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handHavePos:Z

    if-nez v2, :cond_0

    .line 497
    move/from16 v0, p5

    move-object/from16 v1, p0

    iput v0, v1, Lcom/orbotix/unity/mini/VirtualSphero;->handLastX:F

    .line 498
    move/from16 v0, p6

    move-object/from16 v1, p0

    iput v0, v1, Lcom/orbotix/unity/mini/VirtualSphero;->handLastY:F

    .line 499
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handHavePos:Z

    .line 501
    :cond_0
    move-object/from16 v0, p0

    iget v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handLastX:F

    sub-float v3, p5, v2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handLastY:F

    sub-float v2, p6, v2

    .line 502
    move/from16 v0, p5

    move-object/from16 v1, p0

    iput v0, v1, Lcom/orbotix/unity/mini/VirtualSphero;->handLastX:F

    .line 503
    move/from16 v0, p6

    move-object/from16 v1, p0

    iput v0, v1, Lcom/orbotix/unity/mini/VirtualSphero;->handLastY:F

    .line 504
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3d4ccccd    # 0.05f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3d4ccccd    # 0.05f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    .line 505
    :cond_1
    const/4 v3, 0x0

    .line 506
    const/4 v2, 0x0

    .line 508
    :cond_2
    move/from16 v0, p2

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 509
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    .line 512
    float-to-double v4, v3

    mul-double/2addr v4, v8

    float-to-double v6, v2

    mul-double/2addr v6, v10

    add-double/2addr v4, v6

    neg-float v6, v3

    float-to-double v6, v6

    mul-double/2addr v6, v8

    float-to-double v12, v2

    mul-double/2addr v12, v10

    add-double/2addr v6, v12

    .line 513
    float-to-double v12, v3

    float-to-double v14, v2

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    const-wide v14, 0x3f33a92a30553261L    # 3.0E-4

    cmpl-double v12, v12, v14

    if-lez v12, :cond_3

    .line 514
    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignA:D

    float-to-double v14, v3

    mul-double/2addr v14, v10

    float-to-double v0, v2

    move-wide/from16 v16, v0

    mul-double v16, v16, v8

    sub-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(D)D

    move-result-wide v14

    add-double/2addr v12, v14

    move-object/from16 v0, p0

    iput-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignA:D

    .line 515
    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignB:D

    float-to-double v14, v3

    mul-double/2addr v10, v14

    float-to-double v2, v2

    mul-double/2addr v2, v8

    add-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    add-double/2addr v2, v12

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignB:D

    .line 517
    :cond_3
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignA:D

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignB:D

    cmpg-double v2, v2, v8

    if-gtz v2, :cond_8

    const/4 v2, 0x1

    move v8, v2

    .line 518
    :goto_0
    if-eqz v8, :cond_9

    move-wide v2, v4

    .line 520
    :goto_1
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    const-wide v6, 0x3f95810620000000L    # 0.020999999716877937

    div-double/2addr v2, v6

    add-double/2addr v2, v4

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    .line 521
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    sget v4, Lcom/orbotix/unity/mini/VirtualSphero;->MAX_HAND_TILT_RAD:F

    float-to-double v4, v4

    cmpl-double v2, v2, v4

    if-lez v2, :cond_4

    sget v2, Lcom/orbotix/unity/mini/VirtualSphero;->MAX_HAND_TILT_RAD:F

    float-to-double v2, v2

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    .line 522
    :cond_4
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    sget v4, Lcom/orbotix/unity/mini/VirtualSphero;->MAX_HAND_TILT_RAD:F

    neg-float v4, v4

    float-to-double v4, v4

    cmpg-double v2, v2, v4

    if-gez v2, :cond_5

    sget v2, Lcom/orbotix/unity/mini/VirtualSphero;->MAX_HAND_TILT_RAD:F

    neg-float v2, v2

    float-to-double v2, v2

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    .line 525
    :cond_5
    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3c75c28f    # 0.015f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    .line 526
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchVsAccel:D

    mul-float v4, p1, p3

    float-to-double v4, v4

    add-double/2addr v2, v4

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchVsAccel:D

    .line 527
    move-object/from16 v0, p0

    iget v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchSamples:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchSamples:I

    .line 529
    :cond_6
    move-object/from16 v0, p0

    iget v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchSamples:I

    const/16 v3, 0x14

    if-lt v2, v3, :cond_a

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchVsAccel:D

    const-wide/16 v4, 0x0

    cmpg-double v2, v2, v4

    if-gez v2, :cond_a

    const/4 v2, -0x1

    .line 531
    :goto_2
    int-to-float v3, v2

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    sub-float v4, p1, v3

    .line 533
    move/from16 v0, p3

    float-to-double v6, v0

    move/from16 v0, p4

    float-to-double v10, v0

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    .line 534
    move/from16 v0, p3

    float-to-double v10, v0

    move/from16 v0, p4

    float-to-double v12, v0

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v10

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    sub-double/2addr v10, v12

    .line 535
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v12, v6

    double-to-float v5, v12

    .line 536
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v6, v10

    double-to-float v6, v6

    .line 538
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPackets:J

    const-wide/16 v12, 0x1

    add-long/2addr v10, v12

    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPackets:J

    .line 539
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->now()J

    move-result-wide v10

    .line 540
    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handLogMs:J

    sub-long v12, v10, v12

    const-wide/16 v14, 0x3e8

    cmp-long v3, v12, v14

    if-ltz v3, :cond_7

    .line 541
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handLogMs:J

    .line 542
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "hand tilt: cart pitch %.1f yaw %.1f pos %.4f,%.4f m -> shell nose-down %.1f deg, pitch sent %.1f (axes %s %.3f/%.3f, nose-up sign %d from %d samples)"

    const/16 v3, 0xb

    new-array v10, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 545
    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v3, 0x1

    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v3, 0x2

    invoke-static/range {p5 .. p5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v3, 0x3

    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v3, 0x4

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    invoke-static {v12, v13}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v3, 0x5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v11, 0x6

    .line 546
    if-eqz v8, :cond_b

    const-string v3, "A"

    :goto_3
    aput-object v3, v10, v11

    const/4 v3, 0x7

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignA:D

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    aput-object v8, v10, v3

    const/16 v3, 0x8

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignB:D

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    aput-object v8, v10, v3

    const/16 v3, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v10, v3

    const/16 v2, 0xa

    move-object/from16 v0, p0

    iget v3, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchSamples:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v10, v2

    .line 542
    invoke-static {v7, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 548
    :cond_7
    const/4 v2, 0x3

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v4, v2, v3

    const/4 v3, 0x1

    aput v5, v2, v3

    const/4 v3, 0x2

    aput v6, v2, v3

    return-object v2

    .line 517
    :cond_8
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_0

    :cond_9
    move-wide v2, v6

    .line 518
    goto/16 :goto_1

    .line 529
    :cond_a
    const/4 v2, 0x1

    goto/16 :goto_2

    .line 546
    :cond_b
    const-string v3, "B"

    goto :goto_3
.end method

.method private static int32([BI)I
    .locals 2

    .prologue
    .line 966
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private noteDrive(II)V
    .locals 6

    .prologue
    .line 411
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->now()J

    move-result-wide v2

    .line 412
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveHeading:I

    sub-int v0, p2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 413
    const/16 v1, 0xb4

    if-le v0, v1, :cond_5

    .line 414
    rsub-int v0, v0, 0x168

    move v1, v0

    .line 416
    :goto_0
    if-gtz p1, :cond_0

    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveSpeed:I

    if-lez v0, :cond_4

    :cond_0
    const/4 v0, 0x1

    .line 417
    :goto_1
    iget v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveSpeed:I

    sub-int v4, p1, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/16 v5, 0x1e

    if-ge v4, v5, :cond_1

    if-eqz v0, :cond_2

    const/16 v0, 0x5a

    if-lt v1, v0, :cond_2

    .line 418
    :cond_1
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastDriveChangeMs:J

    .line 420
    :cond_2
    if-lez p1, :cond_3

    .line 421
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastMovingMs:J

    .line 423
    :cond_3
    iput p1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveSpeed:I

    .line 424
    iput p2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveHeading:I

    .line 425
    return-void

    .line 416
    :cond_4
    const/4 v0, 0x0

    goto :goto_1

    :cond_5
    move v1, v0

    goto :goto_0
.end method

.method private static now()J
    .locals 2

    .prologue
    .line 765
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;
    .locals 3

    .prologue
    .line 974
    new-instance v0, Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/orbotix/unity/mini/VirtualSphero$Reply;-><init>(I[B)V

    return-object v0
.end method

.method private static ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;
    .locals 2

    .prologue
    .line 978
    new-instance v0, Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/orbotix/unity/mini/VirtualSphero$Reply;-><init>(I[B)V

    return-object v0
.end method

.method private onCollision([B)V
    .locals 12

    .prologue
    const/16 v11, 0xc8

    const/4 v10, 0x4

    const/4 v9, 0x7

    const/4 v8, 0x0

    .line 731
    if-eqz p1, :cond_0

    array-length v0, p1

    const/16 v1, 0x12

    if-ge v0, v1, :cond_2

    .line 732
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "short collision packet: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/orbotix/unity/mini/MiniLog;->hex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 762
    :cond_1
    :goto_0
    return-void

    .line 735
    :cond_2
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->now()J

    move-result-wide v2

    .line 736
    aget-byte v0, p1, v8

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    int-to-short v0, v0

    .line 737
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    const/4 v4, 0x3

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v1, v4

    int-to-short v1, v1

    .line 738
    int-to-double v4, v0

    int-to-double v6, v0

    mul-double/2addr v4, v6

    int-to-double v6, v1

    int-to-double v0, v1

    mul-double/2addr v0, v6

    add-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x45800000    # 4096.0f

    div-float v1, v0, v1

    .line 739
    const/4 v0, 0x0

    .line 740
    iget-wide v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastCollisionMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1f4

    cmp-long v4, v4, v6

    if-gez v4, :cond_4

    .line 741
    const-string v0, "too soon after the last hit"

    .line 745
    :cond_3
    :goto_1
    if-eqz v0, :cond_5

    .line 746
    iget v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionsDropped:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionsDropped:I

    if-ge v2, v11, :cond_1

    .line 747
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "collision ignored ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), hit="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " G: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/orbotix/unity/mini/MiniLog;->hex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    goto :goto_0

    .line 742
    :cond_4
    iget v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveSpeed:I

    if-nez v4, :cond_3

    iget-wide v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastMovingMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x320

    cmp-long v4, v4, v6

    if-lez v4, :cond_3

    .line 743
    const-string v0, "ball is parked"

    goto :goto_1

    .line 751
    :cond_5
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastCollisionMs:J

    .line 752
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 753
    invoke-static {p1, v8, v0, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 754
    invoke-static {p1, v9, v0, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 755
    const/16 v2, 0xb

    const/16 v3, 0xd

    aget-byte v3, p1, v3

    aput-byte v3, v0, v2

    .line 756
    const/16 v2, 0xe

    const/16 v3, 0xc

    invoke-static {p1, v2, v0, v3, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 757
    iget v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionCount:I

    .line 758
    iget v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionsKept:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionsKept:I

    if-ge v2, v11, :cond_6

    .line 759
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "collision #"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->collisionCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " sent to game, hit="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " G: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/orbotix/unity/mini/MiniLog;->hex([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 761
    :cond_6
    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v2}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v8, v9, v0}, Lcom/orbotix/unity/mini/GameSink;->async(Ljava/lang/String;II[B)V

    goto/16 :goto_0
.end method

.method private onSensorData([B)V
    .locals 26

    .prologue
    .line 653
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMask:J

    move-wide/from16 v22, v0

    .line 654
    move-object/from16 v0, p0

    iget v0, v0, Lcom/orbotix/unity/mini/VirtualSphero;->miniMask:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/orbotix/unity/mini/VirtualSphero;->miniExtMask:I

    move/from16 v24, v0

    .line 655
    if-eqz v21, :cond_0

    if-nez p1, :cond_1

    .line 724
    :cond_0
    :goto_0
    return-void

    .line 658
    :cond_1
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->bitCount(I)I

    move-result v2

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->bitCount(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 659
    move-object/from16 v0, p1

    array-length v3, v0

    mul-int/lit8 v4, v2, 0x4

    if-eq v3, v4, :cond_2

    .line 662
    move-object/from16 v0, p0

    iget v3, v0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMismatches:I

    add-int/lit8 v4, v3, 0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMismatches:I

    const/16 v4, 0xa

    if-ge v3, v4, :cond_0

    .line 663
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sensor packet is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p1

    array-length v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bytes, expected "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    mul-int/lit8 v2, v2, 0x4

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (skipped)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 667
    :cond_2
    invoke-static/range {p1 .. p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v25

    .line 668
    const/16 v20, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/4 v4, 0x0

    .line 669
    const/4 v12, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    .line 670
    const/high16 v17, 0x3c00000

    and-int v17, v17, v21

    if-eqz v17, :cond_10

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v20

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v19

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v16

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v15

    move/from16 v17, v15

    move/from16 v18, v16

    .line 671
    :goto_1
    const/high16 v15, 0x70000

    and-int v15, v15, v21

    if-eqz v15, :cond_f

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v3

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v13

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v4

    move/from16 v16, v13

    .line 672
    :goto_2
    const v13, 0xe000

    and-int v13, v13, v21

    if-eqz v13, :cond_e

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v12

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v5

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v6

    move v15, v12

    .line 673
    :goto_3
    const/4 v12, 0x0

    .line 674
    move/from16 v0, v21

    and-int/lit16 v13, v0, 0x200

    if-eqz v13, :cond_3

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v12

    .line 675
    :cond_3
    and-int/lit8 v13, v21, 0x60

    if-eqz v13, :cond_4

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v7

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v8

    .line 676
    :cond_4
    and-int/lit8 v13, v21, 0x18

    if-eqz v13, :cond_d

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v14

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v9

    move v13, v9

    .line 677
    :goto_4
    const/high16 v9, 0x3800000

    and-int v9, v9, v24

    if-eqz v9, :cond_c

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v10

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v2

    move v9, v2

    .line 679
    :goto_5
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->handTiltActive:Z

    if-eqz v2, :cond_5

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->stabilization:Z

    if-nez v2, :cond_5

    const/high16 v2, 0x70000

    and-int v2, v2, v21

    if-eqz v2, :cond_5

    and-int/lit8 v2, v21, 0x60

    if-eqz v2, :cond_5

    move-object/from16 v2, p0

    .line 680
    invoke-direct/range {v2 .. v8}, Lcom/orbotix/unity/mini/VirtualSphero;->handTilt(FFFFFF)[F

    move-result-object v2

    .line 681
    const/4 v3, 0x0

    aget v3, v2, v3

    .line 682
    const/4 v5, 0x1

    aget v5, v2, v5

    .line 683
    const/4 v6, 0x2

    aget v6, v2, v6

    .line 687
    :cond_5
    move-object/from16 v0, p0

    iput v4, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sYaw:F

    move-object/from16 v0, p0

    iput v3, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sPitch:F

    move/from16 v0, v16

    move-object/from16 v1, p0

    iput v0, v1, Lcom/orbotix/unity/mini/VirtualSphero;->sRoll:F

    .line 688
    move-object/from16 v0, p0

    iput v15, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sAx:F

    move-object/from16 v0, p0

    iput v5, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sAy:F

    move-object/from16 v0, p0

    iput v6, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sAz:F

    .line 690
    const/high16 v2, 0x41a00000    # 20.0f

    cmpl-float v2, v12, v2

    if-lez v2, :cond_7

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float v2, v12, v2

    :goto_6
    move-object/from16 v0, p0

    iput v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sAccelOne:F

    .line 691
    move-object/from16 v0, p0

    iput v7, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sX:F

    move-object/from16 v0, p0

    iput v8, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sY:F

    move-object/from16 v0, p0

    iput v14, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sVx:F

    move-object/from16 v0, p0

    iput v13, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sVy:F

    .line 692
    const-wide/16 v24, 0x0

    cmp-long v2, v22, v24

    if-eqz v2, :cond_0

    .line 699
    const/16 v2, 0x40

    new-array v12, v2, [F

    .line 700
    const/16 v2, 0x1f

    const/high16 v21, 0x45800000    # 4096.0f

    mul-float v21, v21, v15

    aput v21, v12, v2

    const/16 v2, 0x1e

    const/high16 v21, 0x45800000    # 4096.0f

    mul-float v21, v21, v5

    aput v21, v12, v2

    const/16 v2, 0x1d

    const/high16 v21, 0x45800000    # 4096.0f

    mul-float v21, v21, v6

    aput v21, v12, v2

    .line 701
    const/16 v2, 0x1c

    aput v11, v12, v2

    const/16 v2, 0x1b

    aput v10, v12, v2

    const/16 v2, 0x1a

    aput v9, v12, v2

    .line 702
    const/16 v2, 0x12

    aput v3, v12, v2

    const/16 v2, 0x11

    aput v16, v12, v2

    const/16 v2, 0x10

    aput v4, v12, v2

    .line 703
    const/16 v2, 0xf

    const/high16 v21, 0x45800000    # 4096.0f

    mul-float v15, v15, v21

    aput v15, v12, v2

    const/16 v2, 0xe

    const/high16 v15, 0x45800000    # 4096.0f

    mul-float/2addr v5, v15

    aput v5, v12, v2

    const/16 v2, 0xd

    const/high16 v5, 0x45800000    # 4096.0f

    mul-float/2addr v5, v6

    aput v5, v12, v2

    .line 704
    const/16 v2, 0xc

    aput v11, v12, v2

    const/16 v2, 0xb

    aput v10, v12, v2

    const/16 v2, 0xa

    aput v9, v12, v2

    .line 706
    const/16 v2, 0x3f

    const v5, 0x461c4000    # 10000.0f

    mul-float v5, v5, v17

    aput v5, v12, v2

    const/16 v2, 0x3e

    const v5, 0x461c4000    # 10000.0f

    mul-float v5, v5, v20

    aput v5, v12, v2

    const/16 v2, 0x3d

    const v5, 0x461c4000    # 10000.0f

    mul-float v5, v5, v19

    aput v5, v12, v2

    const/16 v2, 0x3c

    const v5, 0x461c4000    # 10000.0f

    mul-float v5, v5, v18

    aput v5, v12, v2

    .line 707
    const/16 v2, 0x3b

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v5, v7

    aput v5, v12, v2

    const/16 v2, 0x3a

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v5, v8

    aput v5, v12, v2

    .line 708
    const/16 v2, 0x39

    move-object/from16 v0, p0

    iget v5, v0, Lcom/orbotix/unity/mini/VirtualSphero;->sAccelOne:F

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float/2addr v5, v6

    aput v5, v12, v2

    .line 709
    const/16 v2, 0x38

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v5, v14

    aput v5, v12, v2

    const/16 v2, 0x37

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v5, v13

    aput v5, v12, v2

    .line 710
    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    .line 711
    mul-int/lit8 v2, v2, 0x2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 712
    const/16 v2, 0x1f

    :goto_7
    if-ltz v2, :cond_8

    .line 713
    const-wide/16 v10, 0x1

    shl-long/2addr v10, v2

    and-long v10, v10, v22

    const-wide/16 v18, 0x0

    cmp-long v6, v10, v18

    if-eqz v6, :cond_6

    aget v6, v12, v2

    invoke-static {v5, v6}, Lcom/orbotix/unity/mini/VirtualSphero;->put(Ljava/nio/ByteBuffer;F)V

    .line 712
    :cond_6
    add-int/lit8 v2, v2, -0x1

    goto :goto_7

    :cond_7
    move v2, v12

    .line 690
    goto/16 :goto_6

    .line 715
    :cond_8
    const/16 v2, 0x3f

    :goto_8
    const/16 v6, 0x20

    if-lt v2, v6, :cond_a

    .line 716
    const-wide/16 v10, 0x1

    shl-long/2addr v10, v2

    and-long v10, v10, v22

    const-wide/16 v18, 0x0

    cmp-long v6, v10, v18

    if-eqz v6, :cond_9

    aget v6, v12, v2

    invoke-static {v5, v6}, Lcom/orbotix/unity/mini/VirtualSphero;->put(Ljava/nio/ByteBuffer;F)V

    .line 715
    :cond_9
    add-int/lit8 v2, v2, -0x1

    goto :goto_8

    .line 718
    :cond_a
    move-object/from16 v0, p0

    iget v2, v0, Lcom/orbotix/unity/mini/VirtualSphero;->streamPackets:I

    add-int/lit8 v6, v2, 0x1

    move-object/from16 v0, p0

    iput v6, v0, Lcom/orbotix/unity/mini/VirtualSphero;->streamPackets:I

    if-nez v2, :cond_b

    .line 719
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "first sensor packet: pitch="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " roll="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " yaw="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " pos="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " m vel="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " m/s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 722
    :cond_b
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 723
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/orbotix/unity/mini/VirtualSphero;->game:Lcom/orbotix/unity/mini/GameSink;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v4}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-interface {v3, v4, v5, v6, v2}, Lcom/orbotix/unity/mini/GameSink;->async(Ljava/lang/String;II[B)V

    goto/16 :goto_0

    :cond_c
    move v9, v2

    goto/16 :goto_5

    :cond_d
    move v13, v9

    goto/16 :goto_4

    :cond_e
    move v15, v12

    goto/16 :goto_3

    :cond_f
    move/from16 v16, v13

    goto/16 :goto_2

    :cond_10
    move/from16 v17, v15

    move/from16 v18, v16

    goto/16 :goto_1
.end method

.method private static put(Ljava/nio/ByteBuffer;F)V
    .locals 4

    .prologue
    const v1, 0x46fffe00    # 32767.0f

    const/high16 v0, -0x39000000    # -32768.0f

    .line 769
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    .line 770
    cmpl-float v3, v2, v1

    if-lez v3, :cond_1

    .line 771
    :goto_0
    cmpg-float v2, v1, v0

    if-gez v2, :cond_0

    .line 772
    :goto_1
    float-to-int v0, v0

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 773
    return-void

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_0
.end method

.method private rawMotors([B)V
    .locals 12

    .prologue
    const/4 v11, 0x4

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v1, 0x0

    .line 428
    array-length v0, p1

    if-ge v0, v11, :cond_0

    .line 448
    :goto_0
    return-void

    .line 432
    :cond_0
    aget-byte v0, p1, v1

    and-int/lit16 v4, v0, 0xff

    aget-byte v0, p1, v8

    and-int/lit16 v3, v0, 0xff

    aget-byte v0, p1, v9

    and-int/lit16 v2, v0, 0xff

    aget-byte v0, p1, v10

    and-int/lit16 v0, v0, 0xff

    .line 433
    if-le v4, v9, :cond_1

    move v3, v1

    move v4, v1

    .line 437
    :cond_1
    if-le v2, v9, :cond_2

    move v0, v1

    move v2, v1

    .line 441
    :cond_2
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->now()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastDriveChangeMs:J

    .line 442
    iput-boolean v8, p0, Lcom/orbotix/unity/mini/VirtualSphero;->rawActive:Z

    .line 443
    if-gtz v3, :cond_3

    if-lez v0, :cond_4

    .line 444
    :cond_3
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->now()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/orbotix/unity/mini/VirtualSphero;->lastMovingMs:J

    .line 446
    :cond_4
    iget-object v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v6, 0x16

    new-array v7, v11, [B

    int-to-byte v4, v4

    aput-byte v4, v7, v1

    int-to-byte v1, v3

    aput-byte v1, v7, v8

    int-to-byte v1, v2

    aput-byte v1, v7, v9

    int-to-byte v0, v0

    aput-byte v0, v7, v10

    const-string v0, "drive"

    invoke-virtual {v5, v6, v8, v7, v0}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    goto :goto_0
.end method

.method private roll([B)V
    .locals 10

    .prologue
    const/4 v7, 0x4

    const/4 v9, 0x2

    const/4 v8, 0x3

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 393
    array-length v0, p1

    if-ge v0, v8, :cond_0

    .line 407
    :goto_0
    return-void

    .line 396
    :cond_0
    aget-byte v0, p1, v1

    and-int/lit16 v0, v0, 0xff

    .line 397
    aget-byte v2, p1, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    aget-byte v4, p1, v9

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v2

    .line 398
    array-length v2, p1

    if-lt v2, v7, :cond_2

    aget-byte v2, p1, v8

    and-int/lit16 v2, v2, 0xff

    .line 399
    :goto_1
    if-nez v2, :cond_1

    move v0, v1

    .line 402
    :cond_1
    rem-int/lit16 v2, v4, 0x168

    add-int/lit16 v2, v2, 0x168

    rem-int/lit16 v2, v2, 0x168

    .line 403
    invoke-direct {p0, v0, v2}, Lcom/orbotix/unity/mini/VirtualSphero;->noteDrive(II)V

    .line 404
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->rawActive:Z

    .line 405
    iget-object v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v5, 0x16

    const/4 v6, 0x7

    new-array v7, v7, [B

    int-to-byte v0, v0

    aput-byte v0, v7, v1

    shr-int/lit8 v0, v2, 0x8

    int-to-byte v0, v0

    aput-byte v0, v7, v3

    and-int/lit16 v0, v2, 0xff

    int-to-byte v0, v0

    aput-byte v0, v7, v9

    aput-byte v1, v7, v8

    const-string v0, "drive"

    invoke-virtual {v4, v5, v6, v7, v0}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    goto :goto_0

    :cond_2
    move v2, v3

    .line 398
    goto :goto_1
.end method

.method private declared-synchronized runMacro(I)V
    .locals 6

    .prologue
    const/4 v1, 0x3

    .line 793
    monitor-enter p0

    const/16 v0, 0xff

    if-eq p1, v0, :cond_0

    .line 794
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "run macro "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not supported (only the temporary macro)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 812
    :goto_0
    monitor-exit p0

    return-void

    .line 797
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 799
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    .line 800
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 802
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    array-length v0, v0

    if-ge v0, v1, :cond_3

    .line 803
    :cond_2
    const-string v0, "run macro: nothing saved"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 793
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 806
    :cond_3
    :try_start_2
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopTricks()V

    .line 807
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    const/4 v1, 0x1

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    const/4 v2, 0x2

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    or-int v2, v0, v1

    .line 808
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    array-length v0, v0

    add-int/lit8 v0, v0, -0x3

    new-array v1, v0, [B

    .line 809
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    const/4 v3, 0x3

    const/4 v4, 0x0

    array-length v5, v1

    invoke-static {v0, v3, v1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 810
    new-instance v0, Lcom/orbotix/unity/mini/MacroRunner;

    iget-object v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "#"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->trickCount:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->trickCount:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lcom/orbotix/unity/mini/MacroRunner;-><init>([BILcom/orbotix/unity/mini/TrickHost;Lcom/orbotix/unity/mini/MacroRunner$Params;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;

    .line 811
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MacroRunner;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method private declared-synchronized runOrbBasic(I)V
    .locals 4

    .prologue
    .line 830
    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopTricks()V

    .line 831
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->orbBasicSource:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "ISO-8859-1"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 833
    :try_start_1
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->trickCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->trickCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, p1, p0, v2}, Lcom/orbotix/unity/mini/OrbBasic;-><init>(Ljava/lang/String;ILcom/orbotix/unity/mini/TrickHost;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->program:Lcom/orbotix/unity/mini/OrbBasic;

    .line 834
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->program:Lcom/orbotix/unity/mini/OrbBasic;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/OrbBasic;->start()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 839
    :goto_0
    monitor-exit p0

    return-void

    .line 835
    :catch_0
    move-exception v0

    .line 836
    :try_start_2
    const-string v1, "orbBasic program could not be loaded"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 837
    const-string v0, "syntax error"

    invoke-virtual {p0, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->trickError(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 830
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized saveMacro([B)V
    .locals 3

    .prologue
    .line 780
    monitor-enter p0

    :try_start_0
    array-length v0, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    .line 790
    :goto_0
    monitor-exit p0

    return-void

    .line 783
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 784
    const/16 v1, 0xff

    if-eq v0, v1, :cond_1

    .line 785
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saving macro "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not supported (only the temporary macro)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 780
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 788
    :cond_1
    :try_start_2
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->tempMacro:[B

    .line 789
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method private sendLeds()V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 628
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x1a

    const/16 v2, 0xe

    const/16 v3, 0x8

    new-array v3, v3, [B

    aput-byte v4, v3, v4

    const/4 v4, 0x1

    const/16 v5, 0x7e

    aput-byte v5, v3, v4

    const/4 v4, 0x2

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x3

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x4

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x5

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x6

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x7

    iget v5, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const-string v4, "led"

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 631
    return-void
.end method

.method private setDataStreaming([B)V
    .locals 14

    .prologue
    const/16 v7, 0x9

    const/4 v13, 0x0

    const/16 v12, 0x18

    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    .line 556
    array-length v0, p1

    if-ge v0, v7, :cond_0

    .line 590
    :goto_0
    return-void

    .line 559
    :cond_0
    aget-byte v0, p1, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v2, 0x1

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    or-int v6, v0, v2

    .line 560
    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->int32([BI)I

    move-result v0

    int-to-long v2, v0

    const-wide v8, 0xffffffffL

    and-long/2addr v8, v2

    .line 561
    array-length v0, p1

    const/16 v2, 0xd

    if-lt v0, v2, :cond_5

    invoke-static {p1, v7}, Lcom/orbotix/unity/mini/VirtualSphero;->int32([BI)I

    move-result v0

    int-to-long v2, v0

    const-wide v10, 0xffffffffL

    and-long/2addr v2, v10

    .line 562
    :goto_1
    const/16 v0, 0x20

    shl-long/2addr v2, v0

    or-long/2addr v8, v2

    .line 565
    const-wide/high16 v2, -0x1000000000000000L    # -3.105036184601418E231

    and-long/2addr v2, v8

    cmp-long v0, v2, v4

    if-eqz v0, :cond_8

    const/high16 v0, 0x3c00000

    .line 566
    :goto_2
    const-wide/32 v2, 0x70000

    and-long/2addr v2, v8

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    const/high16 v2, 0x70000

    or-int/2addr v0, v2

    .line 567
    :cond_1
    const-wide v2, 0xe000e000L

    and-long/2addr v2, v8

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2

    const v2, 0xe000

    or-int/2addr v0, v2

    .line 568
    :cond_2
    const-wide/high16 v2, 0xc00000000000000L

    and-long/2addr v2, v8

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3

    or-int/lit8 v0, v0, 0x60

    .line 569
    :cond_3
    const-wide/high16 v2, 0x180000000000000L

    and-long/2addr v2, v8

    cmp-long v2, v2, v4

    if-eqz v2, :cond_7

    or-int/lit8 v0, v0, 0x18

    move v3, v0

    .line 570
    :goto_3
    const-wide/32 v10, 0x1c001c00

    and-long/2addr v10, v8

    cmp-long v0, v10, v4

    if-eqz v0, :cond_6

    const/high16 v0, 0x3800000

    .line 572
    :goto_4
    const/16 v2, 0x32

    const/16 v7, 0x7d0

    mul-int/lit16 v6, v6, 0x3e8

    div-int/lit16 v6, v6, 0x190

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 573
    if-nez v3, :cond_4

    if-nez v0, :cond_4

    .line 574
    const/16 v2, 0xc8

    .line 576
    :cond_4
    const v6, 0x7e278

    or-int/2addr v3, v6

    .line 577
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "streaming: game mask="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " every "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ms -> Mini mask="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 578
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ext="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 577
    invoke-static {v6}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 581
    iput-wide v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMask:J

    .line 582
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniMask:I

    .line 583
    iget-object v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v1, v3}, Lcom/orbotix/unity/mini/VirtualSphero;->streamMaskBytes(II)[B

    move-result-object v5

    invoke-virtual {v4, v12, v1, v5, v13}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 584
    iget-object v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v5, 0xc

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->bytes32(I)[B

    move-result-object v6

    invoke-virtual {v4, v12, v5, v6, v13}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 585
    iget-object v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v2, v3}, Lcom/orbotix/unity/mini/VirtualSphero;->streamMaskBytes(II)[B

    move-result-object v2

    invoke-virtual {v4, v12, v1, v2, v13}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 586
    iput v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniMask:I

    .line 587
    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniExtMask:I

    .line 588
    iput-wide v8, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMask:J

    .line 589
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamPackets:I

    goto/16 :goto_0

    :cond_5
    move-wide v2, v4

    .line 561
    goto/16 :goto_1

    :cond_6
    move v0, v1

    goto/16 :goto_4

    :cond_7
    move v3, v0

    goto/16 :goto_3

    :cond_8
    move v0, v1

    goto/16 :goto_2
.end method

.method private setMacroParam([B)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 815
    array-length v0, p1

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    .line 827
    :goto_0
    return-void

    .line 818
    :cond_0
    aget-byte v0, p1, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    .line 819
    const/4 v1, 0x0

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 820
    :pswitch_0
    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iput v0, v1, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    goto :goto_0

    .line 821
    :pswitch_1
    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iput v0, v1, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd2:I

    goto :goto_0

    .line 822
    :pswitch_2
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    aget-byte v1, p1, v2

    and-int/lit16 v1, v1, 0xff

    iput v1, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd1:I

    goto :goto_0

    .line 823
    :pswitch_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    aget-byte v1, p1, v2

    and-int/lit16 v1, v1, 0xff

    iput v1, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd2:I

    goto :goto_0

    .line 824
    :pswitch_4
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroParams:Lcom/orbotix/unity/mini/MacroRunner$Params;

    aget-byte v1, p1, v2

    and-int/lit16 v1, v1, 0xff

    iput v1, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->loopCount:I

    goto :goto_0

    .line 819
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method private sphero(I[B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;
    .locals 7

    .prologue
    const/4 v3, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 250
    sparse-switch p1, :sswitch_data_0

    .line 384
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    :goto_0
    return-object v0

    .line 252
    :sswitch_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x16

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 253
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 258
    :sswitch_1
    array-length v2, p2

    if-lez v2, :cond_1

    aget-byte v2, p2, v1

    if-eqz v2, :cond_1

    :goto_1
    iput-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabilization:Z

    .line 259
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabOffTurnsMotorsOff:Z

    if-eqz v0, :cond_0

    .line 260
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabilization:Z

    if-nez v0, :cond_2

    .line 261
    const-string v0, "stabilisation off -> motors off, forward/back tilt worked out from the wheels"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 262
    new-array v0, v3, [B

    fill-array-data v0, :array_0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->rawMotors([B)V

    .line 263
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->startHandTilt()V

    .line 270
    :cond_0
    :goto_2
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    :cond_1
    move v0, v1

    .line 258
    goto :goto_1

    .line 264
    :cond_2
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->rawActive:Z

    if-eqz v0, :cond_0

    .line 265
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handTiltActive:Z

    .line 266
    const-string v0, "stabilisation on -> motors back to normal"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 267
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveHeading:I

    invoke-virtual {p0, v1, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->trickRoll(II)V

    goto :goto_2

    .line 272
    :sswitch_2
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 274
    :sswitch_3
    new-array v0, v6, [B

    fill-array-data v0, :array_1

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 276
    :sswitch_4
    invoke-direct {p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->setDataStreaming([B)V

    .line 277
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 279
    :sswitch_5
    invoke-direct {p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->configureCollisions([B)V

    .line 280
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 282
    :sswitch_6
    const-string v0, "locator reset"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 283
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x18

    const/16 v2, 0x13

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 284
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto :goto_0

    .line 286
    :sswitch_7
    new-array v0, v6, [B

    fill-array-data v0, :array_2

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 288
    :sswitch_8
    array-length v2, p2

    if-lt v2, v5, :cond_3

    .line 289
    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    .line 290
    aget-byte v0, p2, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    .line 291
    aget-byte v0, p2, v6

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    .line 292
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->sendLeds()V

    .line 294
    :cond_3
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 296
    :sswitch_9
    array-length v2, p2

    if-lt v2, v0, :cond_4

    .line 297
    aget-byte v2, p2, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->backLight:I

    .line 298
    iget-object v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v3, 0x1a

    const/16 v4, 0xe

    new-array v5, v5, [B

    aput-byte v1, v5, v1

    aput-byte v0, v5, v0

    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->backLight:I

    int-to-byte v0, v0

    aput-byte v0, v5, v6

    const-string v0, "back"

    invoke-virtual {v2, v3, v4, v5, v0}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 300
    :cond_4
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 302
    :sswitch_a
    new-array v2, v5, [B

    iget v3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    iget v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    int-to-byte v1, v1

    aput-byte v1, v2, v0

    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    int-to-byte v0, v0

    aput-byte v0, v2, v6

    invoke-static {v2}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 304
    :sswitch_b
    invoke-direct {p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->roll([B)V

    .line 305
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 307
    :sswitch_c
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 309
    :sswitch_d
    invoke-direct {p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->rawMotors([B)V

    .line 310
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 312
    :sswitch_e
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 314
    :sswitch_f
    array-length v0, p2

    if-lt v0, v3, :cond_5

    .line 315
    invoke-static {p2, v1}, Lcom/orbotix/unity/mini/VirtualSphero;->int32([BI)I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->persistentFlags:I

    .line 317
    :cond_5
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 319
    :sswitch_10
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->persistentFlags:I

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->bytes32(I)[B

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 321
    :sswitch_11
    array-length v0, p2

    if-lt v0, v3, :cond_6

    .line 322
    invoke-static {p2, v1}, Lcom/orbotix/unity/mini/VirtualSphero;->int32([BI)I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->temporaryFlags:I

    .line 324
    :cond_6
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 326
    :sswitch_12
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->temporaryFlags:I

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->bytes32(I)[B

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 328
    :sswitch_13
    new-array v0, v5, [B

    fill-array-data v0, :array_3

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 330
    :sswitch_14
    array-length v2, p2

    if-lt v2, v0, :cond_7

    .line 331
    aget-byte v0, p2, v1

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autonomyFlags:I

    .line 333
    :cond_7
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 335
    :sswitch_15
    new-array v0, v0, [B

    iget v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->autonomyFlags:I

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 337
    :sswitch_16
    new-array v0, v0, [B

    aput-byte v1, v0, v1

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 339
    :sswitch_17
    array-length v0, p2

    if-lez v0, :cond_8

    aget-byte v0, p2, v1

    and-int/lit16 v0, v0, 0xff

    :goto_3
    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->runMacro(I)V

    .line 340
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 339
    :cond_8
    const/16 v0, 0xff

    goto :goto_3

    .line 343
    :sswitch_18
    invoke-direct {p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->saveMacro([B)V

    .line 344
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 346
    :sswitch_19
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopTricks()V

    .line 347
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 349
    :sswitch_1a
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopMacro()V

    .line 350
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 351
    new-array v0, v5, [B

    fill-array-data v0, :array_4

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 353
    :sswitch_1b
    invoke-direct {p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->setMacroParam([B)V

    .line 354
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 356
    :sswitch_1c
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macroChunks:Ljava/io/ByteArrayOutputStream;

    array-length v2, p2

    invoke-virtual {v0, p2, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 357
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 359
    :sswitch_1d
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->orbBasicSource:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 360
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 362
    :sswitch_1e
    array-length v1, p2

    if-le v1, v0, :cond_9

    .line 363
    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->orbBasicSource:Ljava/io/ByteArrayOutputStream;

    array-length v2, p2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, p2, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 365
    :cond_9
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 367
    :sswitch_1f
    array-length v2, p2

    if-lt v2, v5, :cond_a

    aget-byte v0, p2, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    aget-byte v1, p2, v6

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v0

    :cond_a
    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/VirtualSphero;->runOrbBasic(I)V

    .line 368
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 370
    :sswitch_20
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopProgram()V

    .line 371
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 373
    :sswitch_21
    invoke-static {}, Lcom/orbotix/unity/mini/VirtualSphero;->ok()Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 375
    :sswitch_22
    new-array v0, v3, [B

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 377
    :sswitch_23
    new-array v3, v5, [B

    iget-object v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;

    invoke-virtual {v2}, Lcom/orbotix/unity/mini/MacroRunner;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_b

    const/16 v2, 0xff

    :goto_4
    int-to-byte v2, v2

    aput-byte v2, v3, v1

    aput-byte v1, v3, v0

    aput-byte v1, v3, v6

    invoke-static {v3}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    :cond_b
    move v2, v1

    goto :goto_4

    .line 379
    :sswitch_24
    new-array v0, v3, [B

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 381
    :sswitch_25
    new-array v0, v3, [B

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->ok([B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v0

    goto/16 :goto_0

    .line 250
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_1
        0x3 -> :sswitch_2
        0x7 -> :sswitch_3
        0x11 -> :sswitch_4
        0x12 -> :sswitch_5
        0x13 -> :sswitch_6
        0x16 -> :sswitch_7
        0x20 -> :sswitch_8
        0x21 -> :sswitch_9
        0x22 -> :sswitch_a
        0x30 -> :sswitch_b
        0x31 -> :sswitch_c
        0x33 -> :sswitch_d
        0x34 -> :sswitch_e
        0x35 -> :sswitch_f
        0x36 -> :sswitch_10
        0x37 -> :sswitch_11
        0x38 -> :sswitch_12
        0x3a -> :sswitch_13
        0x3e -> :sswitch_14
        0x3f -> :sswitch_15
        0x44 -> :sswitch_16
        0x4e -> :sswitch_22
        0x50 -> :sswitch_17
        0x51 -> :sswitch_18
        0x52 -> :sswitch_18
        0x54 -> :sswitch_19
        0x55 -> :sswitch_1a
        0x56 -> :sswitch_23
        0x57 -> :sswitch_1b
        0x58 -> :sswitch_1c
        0x60 -> :sswitch_1d
        0x61 -> :sswitch_1e
        0x62 -> :sswitch_1f
        0x63 -> :sswitch_20
        0x64 -> :sswitch_21
        0x75 -> :sswitch_24
        0x91 -> :sswitch_25
    .end sparse-switch

    .line 262
    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    .line 274
    :array_1
    .array-data 1
        0x0t
        0x1t
    .end array-data

    .line 286
    nop

    :array_2
    .array-data 1
        0x19t
        0x19t
    .end array-data

    .line 328
    nop

    :array_3
    .array-data 1
        0x32t
        0x30t
        0x53t
    .end array-data

    .line 351
    :array_4
    .array-data 1
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private startHandTilt()V
    .locals 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 484
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handTiltActive:Z

    .line 485
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handHavePos:Z

    .line 486
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handNoseDown:D

    .line 487
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignB:D

    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handMisalignA:D

    .line 488
    iput-wide v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchVsAccel:D

    .line 489
    iput v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handPitchSamples:I

    .line 490
    iput-wide v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handLogMs:J

    .line 491
    iput-wide v4, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handPackets:J

    .line 492
    return-void
.end method

.method private declared-synchronized stopMacro()V
    .locals 1

    .prologue
    .line 842
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;

    if-eqz v0, :cond_0

    .line 843
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MacroRunner;->abort()V

    .line 844
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->macro:Lcom/orbotix/unity/mini/MacroRunner;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 846
    :cond_0
    monitor-exit p0

    return-void

    .line 842
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized stopProgram()V
    .locals 1

    .prologue
    .line 849
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->program:Lcom/orbotix/unity/mini/OrbBasic;

    if-eqz v0, :cond_0

    .line 850
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->program:Lcom/orbotix/unity/mini/OrbBasic;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/OrbBasic;->abort()V

    .line 851
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->program:Lcom/orbotix/unity/mini/OrbBasic;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 853
    :cond_0
    monitor-exit p0

    return-void

    .line 849
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private stopTricks()V
    .locals 0

    .prologue
    .line 856
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopMacro()V

    .line 857
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopProgram()V

    .line 858
    return-void
.end method

.method private static streamMaskBytes(II)[B
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 593
    const/4 v0, 0x7

    new-array v0, v0, [B

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    aput-byte v3, v0, v1

    const/4 v1, 0x3

    ushr-int/lit8 v2, p1, 0x18

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x4

    ushr-int/lit8 v2, p1, 0x10

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x5

    ushr-int/lit8 v2, p1, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x6

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    return-object v0
.end method


# virtual methods
.method public accelOnemG()I
    .locals 2

    .prologue
    .line 935
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sAccelOne:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public accelXmG()I
    .locals 2

    .prologue
    .line 932
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sAx:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public accelYmG()I
    .locals 2

    .prologue
    .line 933
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sAy:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public accelZmG()I
    .locals 2

    .prologue
    .line 934
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sAz:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public blue()I
    .locals 1

    .prologue
    .line 913
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    return v0
.end method

.method public commandedHeading()I
    .locals 1

    .prologue
    .line 915
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveHeading:I

    return v0
.end method

.method public commandedSpeed()I
    .locals 1

    .prologue
    .line 914
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveSpeed:I

    return v0
.end method

.method public green()I
    .locals 1

    .prologue
    .line 912
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    return v0
.end method

.method handleGameCommand(IIII[B)V
    .locals 7

    .prologue
    const/4 v5, 0x0

    const/4 v1, 0x1

    .line 173
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_1

    move v0, v1

    .line 176
    :goto_0
    if-nez p2, :cond_2

    .line 177
    :try_start_0
    invoke-direct {p0, p3, p5}, Lcom/orbotix/unity/mini/VirtualSphero;->core(I[B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    :goto_1
    move-object v3, v1

    .line 188
    :goto_2
    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v1}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v1

    iget v2, v3, Lcom/orbotix/unity/mini/VirtualSphero$Reply;->code:I

    iget-object v6, v3, Lcom/orbotix/unity/mini/VirtualSphero$Reply;->data:[B

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v0 .. v6}, Lcom/orbotix/unity/mini/GameSink;->respond(Ljava/lang/String;IIII[B)V

    .line 191
    :cond_0
    return-void

    .line 173
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 178
    :cond_2
    const/4 v2, 0x2

    if-ne p2, v2, :cond_3

    .line 179
    :try_start_1
    invoke-direct {p0, p3, p5}, Lcom/orbotix/unity/mini/VirtualSphero;->sphero(I[B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    move-result-object v1

    goto :goto_1

    .line 181
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unknown device "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " cmd "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; refused"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 182
    new-instance v2, Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/orbotix/unity/mini/VirtualSphero$Reply;-><init>(I[B)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v2

    goto :goto_1

    .line 184
    :catch_0
    move-exception v2

    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "error handling "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " data="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p5}, Lcom/orbotix/unity/mini/MiniLog;->hex([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 186
    new-instance v2, Lcom/orbotix/unity/mini/VirtualSphero$Reply;

    invoke-direct {v2, v1, v5}, Lcom/orbotix/unity/mini/VirtualSphero$Reply;-><init>(I[B)V

    move-object v3, v2

    goto/16 :goto_2
.end method

.method keepAlive()V
    .locals 0

    .prologue
    .line 161
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->sendLeds()V

    .line 162
    return-void
.end method

.method public measuredSpeedCms()I
    .locals 2

    .prologue
    .line 920
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sVx:F

    iget v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sVy:F

    .line 921
    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method onConnected()V
    .locals 0

    .prologue
    .line 146
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->sendLeds()V

    .line 147
    return-void
.end method

.method onDisconnected()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 150
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->stopTricks()V

    .line 151
    iput-boolean v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->handTiltActive:Z

    .line 154
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->streamMask:J

    .line 155
    iput v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniMask:I

    .line 156
    iput v2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->miniExtMask:I

    .line 157
    return-void
.end method

.method onMiniPacket(Lcom/orbotix/unity/mini/V2Packet$Incoming;)V
    .locals 2

    .prologue
    .line 638
    invoke-virtual {p1}, Lcom/orbotix/unity/mini/V2Packet$Incoming;->isResponse()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->error:I

    if-eqz v0, :cond_0

    .line 639
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Mini reported error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->error:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->did:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->cid:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 641
    :cond_0
    invoke-virtual {p1}, Lcom/orbotix/unity/mini/V2Packet$Incoming;->isResponse()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->did:I

    const/16 v1, 0x18

    if-eq v0, v1, :cond_2

    .line 649
    :cond_1
    :goto_0
    return-void

    .line 644
    :cond_2
    iget v0, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->cid:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 645
    iget-object v0, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->payload:[B

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->onSensorData([B)V

    goto :goto_0

    .line 646
    :cond_3
    iget v0, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->cid:I

    const/16 v1, 0x12

    if-ne v0, v1, :cond_1

    .line 647
    iget-object v0, p1, Lcom/orbotix/unity/mini/V2Packet$Incoming;->payload:[B

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->onCollision([B)V

    goto :goto_0
.end method

.method public pitchDeg()I
    .locals 1

    .prologue
    .line 930
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sPitch:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public red()I
    .locals 1

    .prologue
    .line 911
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    return v0
.end method

.method public rollDeg()I
    .locals 1

    .prologue
    .line 931
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sRoll:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method setStabilizationOffTurnsMotorsOff(Z)V
    .locals 0

    .prologue
    .line 169
    iput-boolean p1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabOffTurnsMotorsOff:Z

    .line 170
    return-void
.end method

.method public stabilized()Z
    .locals 1

    .prologue
    .line 916
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabilization:Z

    return v0
.end method

.method public trickBackLed(I)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 874
    iput p1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->backLight:I

    .line 875
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x1a

    const/16 v2, 0xe

    const/4 v3, 0x3

    new-array v3, v3, [B

    aput-byte v4, v3, v4

    aput-byte v5, v3, v5

    const/4 v4, 0x2

    int-to-byte v5, p1

    aput-byte v5, v3, v4

    const-string v4, "back"

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 876
    return-void
.end method

.method public trickError(Ljava/lang/String;)V
    .locals 5

    .prologue
    .line 908
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v1}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x9

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/GameSink;->async(Ljava/lang/String;II[B)V

    .line 909
    return-void
.end method

.method public trickPrint(Ljava/lang/String;)V
    .locals 5

    .prologue
    .line 902
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "orbBasic print: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 903
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v1}, Lcom/orbotix/unity/mini/MiniLink;->getRobotId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/GameSink;->async(Ljava/lang/String;II[B)V

    .line 904
    return-void
.end method

.method public trickRaw(IIII)V
    .locals 3

    .prologue
    .line 888
    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    int-to-byte v2, p2

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    int-to-byte v2, p3

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    int-to-byte v2, p4

    aput-byte v2, v0, v1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/VirtualSphero;->rawMotors([B)V

    .line 889
    return-void
.end method

.method public trickRgb(III)V
    .locals 0

    .prologue
    .line 866
    iput p1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->red:I

    .line 867
    iput p2, p0, Lcom/orbotix/unity/mini/VirtualSphero;->green:I

    .line 868
    iput p3, p0, Lcom/orbotix/unity/mini/VirtualSphero;->blue:I

    .line 869
    invoke-direct {p0}, Lcom/orbotix/unity/mini/VirtualSphero;->sendLeds()V

    .line 870
    return-void
.end method

.method public trickRoll(II)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 880
    invoke-direct {p0, p1, p2}, Lcom/orbotix/unity/mini/VirtualSphero;->noteDrive(II)V

    .line 881
    iput-boolean v6, p0, Lcom/orbotix/unity/mini/VirtualSphero;->rawActive:Z

    .line 882
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x16

    const/4 v2, 0x7

    const/4 v3, 0x4

    new-array v3, v3, [B

    int-to-byte v4, p1

    aput-byte v4, v3, v6

    const/4 v4, 0x1

    shr-int/lit8 v5, p2, 0x8

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x2

    and-int/lit16 v5, p2, 0xff

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    const/4 v4, 0x3

    aput-byte v6, v3, v4

    const-string v4, "drive"

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 884
    return-void
.end method

.method public trickStabilization(Z)V
    .locals 2

    .prologue
    .line 893
    iput-boolean p1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->stabilization:Z

    .line 894
    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->rawActive:Z

    if-eqz v0, :cond_0

    .line 896
    const/4 v0, 0x0

    iget v1, p0, Lcom/orbotix/unity/mini/VirtualSphero;->driveHeading:I

    invoke-virtual {p0, v0, v1}, Lcom/orbotix/unity/mini/VirtualSphero;->trickRoll(II)V

    .line 898
    :cond_0
    return-void
.end method

.method public xPosCm()I
    .locals 2

    .prologue
    .line 936
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sX:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public yPosCm()I
    .locals 2

    .prologue
    .line 937
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sY:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public yawDeg()I
    .locals 1

    .prologue
    .line 926
    iget v0, p0, Lcom/orbotix/unity/mini/VirtualSphero;->sYaw:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 927
    rem-int/lit16 v0, v0, 0x168

    add-int/lit16 v0, v0, 0x168

    rem-int/lit16 v0, v0, 0x168

    return v0
.end method
