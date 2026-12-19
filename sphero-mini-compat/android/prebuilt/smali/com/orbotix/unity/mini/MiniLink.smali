.class final Lcom/orbotix/unity/mini/MiniLink;
.super Ljava/lang/Object;
.source "MiniLink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/orbotix/unity/mini/MiniLink$Op;
    }
.end annotation


# static fields
.field static final CCCD:Ljava/util/UUID;

.field static final CH_ANTIDOS:Ljava/util/UUID;

.field static final CH_API:Ljava/util/UUID;

.field static final CH_SUBS:Ljava/util/UUID;

.field private static final CONNECT_TIMEOUT_MS:J = 0x3a98L

.field static final GAME_ROBOT_TYPE:I = 0x3

.field static final HANDSHAKE:[B

.field private static final KEEPALIVE_MS:J = 0xfa0L

.field static final N_CONNECTED:B = 0x1t

.field static final N_CONNECTING:B = 0x0t

.field static final N_DISCONNECTED:B = 0x4t

.field static final N_FAILED_CONNECT:B = 0x5t

.field static final N_OFFLINE:B = 0x3t

.field static final N_ONLINE:B = 0x2t

.field private static final OP_TIMEOUT_MS:J = 0x5dcL

.field static final ST_CONNECTING:I = 0x2

.field static final ST_IDLE:I = 0x0

.field static final ST_ONLINE:I = 0x3

.field static final ST_SCANNING:I = 0x1


# instance fields
.field private adapter:Landroid/bluetooth/BluetoothAdapter;

.field private apiChar:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private connectAttempt:I

.field private final context:Landroid/content/Context;

.field private current:Lcom/orbotix/unity/mini/MiniLink$Op;

.field private everOnline:Z

.field private final game:Lcom/orbotix/unity/mini/GameSink;

.field private gatt:Landroid/bluetooth/BluetoothGatt;

.field private final gattCallback:Landroid/bluetooth/BluetoothGattCallback;

.field private lastWriteAt:J

.field private opToken:I

.field private final ops:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque",
            "<",
            "Lcom/orbotix/unity/mini/MiniLink$Op;",
            ">;"
        }
    .end annotation
.end field

.field private final parser:Lcom/orbotix/unity/mini/V2Packet$Parser;

.field private robotId:Ljava/lang/String;

.field private final scanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

.field private scanWanted:Z

.field private final sphero:Lcom/orbotix/unity/mini/VirtualSphero;

.field private state:I

.field private final worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 29
    const-string v0, "00010002-574f-4f20-5370-6865726f2121"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLink;->CH_API:Ljava/util/UUID;

    .line 30
    const-string v0, "00020003-574f-4f20-5370-6865726f2121"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLink;->CH_SUBS:Ljava/util/UUID;

    .line 31
    const-string v0, "00020005-574f-4f20-5370-6865726f2121"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLink;->CH_ANTIDOS:Ljava/util/UUID;

    .line 32
    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLink;->CCCD:Ljava/util/UUID;

    .line 33
    const-string v0, "usetheforce...band"

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLink;->HANDSHAKE:[B

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/orbotix/unity/mini/GameSink;)V
    .locals 2

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    const/4 v0, 0x0

    iput v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    .line 71
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    .line 253
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$9;

    invoke-direct {v0, p0}, Lcom/orbotix/unity/mini/MiniLink$9;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->scanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 391
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$12;

    invoke-direct {v0, p0}, Lcom/orbotix/unity/mini/MiniLink$12;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gattCallback:Landroid/bluetooth/BluetoothGattCallback;

    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->context:Landroid/content/Context;

    .line 77
    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    .line 78
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SpheroMini"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 79
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 80
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    .line 81
    new-instance v0, Lcom/orbotix/unity/mini/VirtualSphero;

    invoke-direct {v0, p0, p2}, Lcom/orbotix/unity/mini/VirtualSphero;-><init>(Lcom/orbotix/unity/mini/MiniLink;Lcom/orbotix/unity/mini/GameSink;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->sphero:Lcom/orbotix/unity/mini/VirtualSphero;

    .line 82
    new-instance v0, Lcom/orbotix/unity/mini/V2Packet$Parser;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$1;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$1;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/V2Packet$Parser;-><init>(Lcom/orbotix/unity/mini/V2Packet$Listener;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->parser:Lcom/orbotix/unity/mini/V2Packet$Parser;

    .line 88
    return-void
.end method

.method static synthetic access$000(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/VirtualSphero;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->sphero:Lcom/orbotix/unity/mini/VirtualSphero;

    return-object v0
.end method

.method static synthetic access$100(Lcom/orbotix/unity/mini/MiniLink;)Z
    .locals 1

    .prologue
    .line 28
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniLink;->scanWanted:Z

    return v0
.end method

.method static synthetic access$1002(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 28
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lcom/orbotix/unity/mini/MiniLink;Z)Z
    .locals 0

    .prologue
    .line 28
    iput-boolean p1, p0, Lcom/orbotix/unity/mini/MiniLink;->scanWanted:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/MiniLink;->failConnect(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1, p2}, Lcom/orbotix/unity/mini/MiniLink;->beginConnect(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/orbotix/unity/mini/MiniLink;->onFound(Landroid/bluetooth/BluetoothDevice;I[B)V

    return-void
.end method

.method static synthetic access$1400(Lcom/orbotix/unity/mini/MiniLink;)I
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->connectAttempt:I

    return v0
.end method

.method static synthetic access$1500(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothGatt;II)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/orbotix/unity/mini/MiniLink;->onConnectionChanged(Landroid/bluetooth/BluetoothGatt;II)V

    return-void
.end method

.method static synthetic access$1600(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothGatt;I)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1, p2}, Lcom/orbotix/unity/mini/MiniLink;->onServices(Landroid/bluetooth/BluetoothGatt;I)V

    return-void
.end method

.method static synthetic access$1700(Lcom/orbotix/unity/mini/MiniLink;I)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/MiniLink;->opDone(I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/V2Packet$Parser;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->parser:Lcom/orbotix/unity/mini/V2Packet$Parser;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->goOnline()V

    return-void
.end method

.method static synthetic access$200(Lcom/orbotix/unity/mini/MiniLink;)I
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    return v0
.end method

.method static synthetic access$2000(Lcom/orbotix/unity/mini/MiniLink;)J
    .locals 2

    .prologue
    .line 28
    iget-wide v0, p0, Lcom/orbotix/unity/mini/MiniLink;->lastWriteAt:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/orbotix/unity/mini/MiniLink;I)I
    .locals 0

    .prologue
    .line 28
    iput p1, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    return p1
.end method

.method static synthetic access$2100(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->scheduleKeepAlive()V

    return-void
.end method

.method static synthetic access$2200(Lcom/orbotix/unity/mini/MiniLink;)I
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->opToken:I

    return v0
.end method

.method static synthetic access$2300(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/MiniLink$Op;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    return-object v0
.end method

.method static synthetic access$2302(Lcom/orbotix/unity/mini/MiniLink;Lcom/orbotix/unity/mini/MiniLink$Op;)Lcom/orbotix/unity/mini/MiniLink$Op;
    .locals 0

    .prologue
    .line 28
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    return-object p1
.end method

.method static synthetic access$2400(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->pump()V

    return-void
.end method

.method static synthetic access$300(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->beginScan()V

    return-void
.end method

.method static synthetic access$400(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->endScan()V

    return-void
.end method

.method static synthetic access$500(Lcom/orbotix/unity/mini/MiniLink;Z)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/MiniLink;->closeGatt(Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothGatt;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    return-object v0
.end method

.method static synthetic access$800(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->closeGattQuietly()V

    return-void
.end method

.method static synthetic access$900(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothAdapter;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method static synthetic access$902(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    .prologue
    .line 28
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p1
.end method

.method private armTimeout(JZ)V
    .locals 3

    .prologue
    .line 686
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->opToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/MiniLink;->opToken:I

    .line 687
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/orbotix/unity/mini/MiniLink$17;

    invoke-direct {v2, p0, v0, p3}, Lcom/orbotix/unity/mini/MiniLink$17;-><init>(Lcom/orbotix/unity/mini/MiniLink;IZ)V

    invoke-virtual {v1, v2, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 700
    return-void
.end method

.method private beginConnect(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 6

    .prologue
    const/4 v0, 0x2

    const/4 v4, 0x0

    .line 344
    iput v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    .line 345
    iput-boolean v4, p0, Lcom/orbotix/unity/mini/MiniLink;->everOnline:Z

    .line 346
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->connectAttempt:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/MiniLink;->connectAttempt:I

    .line 347
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-interface {v1, v2, v3, v4}, Lcom/orbotix/unity/mini/GameSink;->notifyState(Ljava/lang/String;IB)V

    .line 348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connecting to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->toast(Ljava/lang/String;)V

    .line 350
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    .line 351
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->context:Landroid/content/Context;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/orbotix/unity/mini/MiniLink;->gattCallback:Landroid/bluetooth/BluetoothGattCallback;

    const/4 v4, 0x2

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object v1

    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 360
    :goto_0
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/orbotix/unity/mini/MiniLink$10;

    invoke-direct {v2, p0, v0}, Lcom/orbotix/unity/mini/MiniLink$10;-><init>(Lcom/orbotix/unity/mini/MiniLink;I)V

    const-wide/16 v4, 0x3a98

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 369
    :goto_1
    return-void

    .line 353
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->context:Landroid/content/Context;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/orbotix/unity/mini/MiniLink;->gattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-virtual {p1, v1, v2, v3}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v1

    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 355
    :catch_0
    move-exception v0

    .line 356
    const-string v1, "connectGatt failed"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 357
    const-string v0, "could not start connection"

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->failConnect(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private beginScan()V
    .locals 3

    .prologue
    .line 268
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    .line 269
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 272
    :cond_1
    const-string v0, "Bluetooth is off or missing; not scanning for a Mini"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 282
    :goto_0
    return-void

    .line 276
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->scanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    move-result v0

    .line 277
    const/4 v1, 0x1

    iput v1, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    .line 278
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scanning for Sphero Mini (startLeScan="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 279
    :catch_0
    move-exception v0

    .line 280
    const-string v1, "startLeScan failed (location permission?)"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method private closeGatt(Z)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x3

    .line 558
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    if-eq v0, v3, :cond_0

    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    :cond_0
    const/4 v0, 0x1

    .line 559
    :goto_0
    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    .line 560
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->closeGattQuietly()V

    .line 561
    iput v1, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    .line 562
    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    if-eqz v2, :cond_1

    .line 563
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    invoke-interface {v0, v2, v3, v3}, Lcom/orbotix/unity/mini/GameSink;->notifyState(Ljava/lang/String;IB)V

    .line 564
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    const/4 v1, 0x4

    invoke-interface {v0, v2, v3, v1}, Lcom/orbotix/unity/mini/GameSink;->notifyState(Ljava/lang/String;IB)V

    .line 566
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->sphero:Lcom/orbotix/unity/mini/VirtualSphero;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->onDisconnected()V

    .line 567
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniLink;->scanWanted:Z

    if-eqz v0, :cond_2

    .line 568
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$16;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$16;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 577
    :cond_2
    return-void

    :cond_3
    move v0, v1

    .line 558
    goto :goto_0
.end method

.method private closeGattQuietly()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 580
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 581
    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 582
    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->apiChar:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 583
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_0

    .line 585
    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 589
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 592
    :goto_1
    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 594
    :cond_0
    return-void

    .line 590
    :catch_0
    move-exception v0

    goto :goto_1

    .line 586
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private endScan()V
    .locals 2

    .prologue
    .line 287
    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_0

    .line 288
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->adapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->scanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 293
    :cond_0
    :goto_0
    return-void

    .line 290
    :catch_0
    move-exception v0

    .line 291
    const-string v1, "stopLeScan failed"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method private enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V
    .locals 3

    .prologue
    .line 601
    iget-object v0, p1, Lcom/orbotix/unity/mini/MiniLink$Op;->tag:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 602
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 603
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 604
    iget-object v2, p1, Lcom/orbotix/unity/mini/MiniLink$Op;->tag:Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/MiniLink$Op;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->tag:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 605
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 609
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 610
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->pump()V

    .line 611
    return-void
.end method

.method private failConnect(Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connect failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->toast(Ljava/lang/String;)V

    .line 373
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    .line 374
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->closeGattQuietly()V

    .line 375
    const/4 v1, 0x0

    iput v1, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    .line 376
    if-eqz v0, :cond_0

    .line 377
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    const/4 v2, 0x3

    const/4 v3, 0x5

    invoke-interface {v1, v0, v2, v3}, Lcom/orbotix/unity/mini/GameSink;->notifyState(Ljava/lang/String;IB)V

    .line 379
    :cond_0
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniLink;->scanWanted:Z

    if-eqz v0, :cond_1

    .line 380
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$11;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$11;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 389
    :cond_1
    return-void
.end method

.method private findChar(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 517
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_0

    move-object v0, v1

    .line 526
    :goto_0
    return-object v0

    .line 520
    :cond_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothGattService;

    .line 521
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    .line 522
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_2
    move-object v0, v1

    .line 526
    goto :goto_0
.end method

.method private goOnline()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x3

    .line 530
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    if-eq v0, v4, :cond_0

    .line 540
    :goto_0
    return-void

    .line 533
    :cond_0
    iput v2, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    .line 534
    iput-boolean v3, p0, Lcom/orbotix/unity/mini/MiniLink;->everOnline:Z

    .line 535
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->sphero:Lcom/orbotix/unity/mini/VirtualSphero;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->onConnected()V

    .line 536
    const-string v0, "connected"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->toast(Ljava/lang/String;)V

    .line 537
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Lcom/orbotix/unity/mini/GameSink;->notifyState(Ljava/lang/String;IB)V

    .line 538
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->game:Lcom/orbotix/unity/mini/GameSink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v4}, Lcom/orbotix/unity/mini/GameSink;->notifyState(Ljava/lang/String;IB)V

    .line 539
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->scheduleKeepAlive()V

    goto :goto_0
.end method

.method private static nameFromScanRecord([B)Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 317
    if-nez p0, :cond_0

    move-object v0, v1

    .line 336
    :goto_0
    return-object v0

    .line 320
    :cond_0
    const/4 v0, 0x0

    .line 321
    :goto_1
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 322
    aget-byte v2, p0, v0

    and-int/lit16 v3, v2, 0xff

    .line 323
    if-eqz v3, :cond_1

    add-int v2, v0, v3

    array-length v4, p0

    add-int/lit8 v4, v4, -0x1

    if-le v2, v4, :cond_2

    :cond_1
    move-object v0, v1

    .line 336
    goto :goto_0

    .line 326
    :cond_2
    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    .line 327
    const/16 v4, 0x8

    if-eq v2, v4, :cond_3

    const/16 v4, 0x9

    if-ne v2, v4, :cond_4

    .line 329
    :cond_3
    :try_start_0
    new-instance v2, Ljava/lang/String;

    add-int/lit8 v0, v0, 0x2

    add-int/lit8 v3, v3, -0x1

    const-string v4, "UTF-8"

    invoke-direct {v2, p0, v0, v3, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    goto :goto_0

    .line 330
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 331
    goto :goto_0

    .line 334
    :cond_4
    add-int/lit8 v2, v3, 0x1

    add-int/2addr v0, v2

    .line 335
    goto :goto_1
.end method

.method private onConnectionChanged(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 4

    .prologue
    const/4 v2, 0x2

    .line 449
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eq p1, v0, :cond_1

    .line 451
    :try_start_0
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 475
    :cond_0
    :goto_0
    return-void

    .line 456
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connection state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (status "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 457
    if-ne p3, v2, :cond_2

    .line 458
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$13;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$13;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 467
    :cond_2
    if-nez p3, :cond_0

    .line 468
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    if-ne v0, v2, :cond_3

    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniLink;->everOnline:Z

    if-nez v0, :cond_3

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Mini dropped the connection (status "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->failConnect(Ljava/lang/String;)V

    goto :goto_0

    .line 471
    :cond_3
    const-string v0, "disconnected"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->toast(Ljava/lang/String;)V

    .line 472
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->closeGatt(Z)V

    goto :goto_0

    .line 452
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private onFound(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 3

    .prologue
    .line 296
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 314
    :cond_0
    :goto_0
    return-void

    .line 299
    :cond_1
    const/4 v0, 0x0

    .line 301
    :try_start_0
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 304
    :goto_1
    if-nez v0, :cond_2

    .line 305
    invoke-static {p3}, Lcom/orbotix/unity/mini/MiniLink;->nameFromScanRecord([B)Ljava/lang/String;

    move-result-object v0

    .line 307
    :cond_2
    if-eqz v0, :cond_0

    const-string v1, "SM-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 310
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "found "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rssi="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 311
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->endScan()V

    .line 312
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    .line 313
    invoke-direct {p0, p1, v0}, Lcom/orbotix/unity/mini/MiniLink;->beginConnect(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    goto :goto_0

    .line 302
    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method private onServices(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 478
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eq p1, v0, :cond_0

    .line 514
    :goto_0
    return-void

    .line 481
    :cond_0
    if-eqz p2, :cond_1

    .line 482
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "service discovery failed ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->failConnect(Ljava/lang/String;)V

    goto :goto_0

    .line 485
    :cond_1
    sget-object v0, Lcom/orbotix/unity/mini/MiniLink;->CH_API:Ljava/util/UUID;

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->findChar(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    .line 486
    sget-object v1, Lcom/orbotix/unity/mini/MiniLink;->CH_ANTIDOS:Ljava/util/UUID;

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/MiniLink;->findChar(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    .line 487
    sget-object v2, Lcom/orbotix/unity/mini/MiniLink;->CH_SUBS:Ljava/util/UUID;

    invoke-direct {p0, v2}, Lcom/orbotix/unity/mini/MiniLink;->findChar(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v2

    .line 488
    if-eqz v0, :cond_2

    if-nez v1, :cond_3

    .line 489
    :cond_2
    const-string v0, "this does not look like a Sphero Mini (missing characteristics)"

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->failConnect(Ljava/lang/String;)V

    goto :goto_0

    .line 492
    :cond_3
    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->apiChar:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 493
    iget-object v3, p0, Lcom/orbotix/unity/mini/MiniLink;->parser:Lcom/orbotix/unity/mini/V2Packet$Parser;

    invoke-virtual {v3}, Lcom/orbotix/unity/mini/V2Packet$Parser;->reset()V

    .line 494
    iget-object v3, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 495
    iput-object v4, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 498
    sget-object v3, Lcom/orbotix/unity/mini/MiniLink;->HANDSHAKE:[B

    invoke-static {v1, v3, v4}, Lcom/orbotix/unity/mini/MiniLink$Op;->write(Landroid/bluetooth/BluetoothGattCharacteristic;[BLjava/lang/String;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    .line 500
    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink$Op;->notify(Landroid/bluetooth/BluetoothGattCharacteristic;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    .line 501
    if-eqz v2, :cond_4

    .line 502
    invoke-static {v2}, Lcom/orbotix/unity/mini/MiniLink$Op;->notify(Landroid/bluetooth/BluetoothGattCharacteristic;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    .line 505
    :cond_4
    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Lcom/orbotix/unity/mini/MiniLink$Op;->delay(J)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    .line 506
    const/16 v1, 0x13

    const/16 v2, 0xd

    invoke-static {v1, v2, v4}, Lcom/orbotix/unity/mini/V2Packet;->build(II[B)[B

    move-result-object v1

    invoke-static {v0, v1, v4}, Lcom/orbotix/unity/mini/MiniLink$Op;->write(Landroid/bluetooth/BluetoothGattCharacteristic;[BLjava/lang/String;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    .line 507
    const-wide/16 v0, 0x190

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink$Op;->delay(J)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    .line 508
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$14;

    invoke-direct {v0, p0}, Lcom/orbotix/unity/mini/MiniLink$14;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink$Op;->run(Ljava/lang/Runnable;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    goto/16 :goto_0
.end method

.method private opDone(I)V
    .locals 2

    .prologue
    .line 703
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    if-nez v0, :cond_0

    .line 712
    :goto_0
    return-void

    .line 706
    :cond_0
    if-eqz p1, :cond_1

    .line 707
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bluetooth operation finished with status "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 709
    :cond_1
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink;->opToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/MiniLink;->opToken:I

    .line 710
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 711
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniLink;->pump()V

    goto :goto_0
.end method

.method private pump()V
    .locals 10

    .prologue
    const-wide/16 v8, 0x5dc

    const-wide/16 v6, 0x1e

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 614
    :goto_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 615
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 616
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v1, :cond_1

    .line 617
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 683
    :cond_0
    :goto_1
    return-void

    .line 620
    :cond_1
    iget v1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->kind:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 629
    :pswitch_0
    iget-object v1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 630
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v4

    .line 631
    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_2

    .line 632
    invoke-virtual {v1, v3}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    .line 636
    :goto_2
    iget-object v4, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->bytes:[B

    invoke-virtual {v1, v4}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 639
    :try_start_0
    iget-object v4, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v4, v1}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 643
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/orbotix/unity/mini/MiniLink;->lastWriteAt:J

    .line 644
    if-nez v1, :cond_3

    .line 645
    const-string v1, "write refused, retrying shortly"

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 646
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->ops:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 647
    invoke-static {v6, v7}, Lcom/orbotix/unity/mini/MiniLink$Op;->delay(J)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v0

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 648
    invoke-direct {p0, v6, v7, v2}, Lcom/orbotix/unity/mini/MiniLink;->armTimeout(JZ)V

    goto :goto_1

    .line 622
    :pswitch_1
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->runnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 625
    :pswitch_2
    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 626
    iget-wide v0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->delayMs:J

    invoke-direct {p0, v0, v1, v2}, Lcom/orbotix/unity/mini/MiniLink;->armTimeout(JZ)V

    goto :goto_1

    .line 634
    :cond_2
    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    goto :goto_2

    .line 640
    :catch_0
    move-exception v1

    .line 641
    const-string v4, "writeCharacteristic threw"

    invoke-static {v4, v1}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v1, v2

    goto :goto_3

    .line 651
    :cond_3
    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 652
    invoke-direct {p0, v8, v9, v3}, Lcom/orbotix/unity/mini/MiniLink;->armTimeout(JZ)V

    goto :goto_1

    .line 656
    :pswitch_3
    iget-object v4, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 659
    :try_start_1
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    .line 660
    sget-object v1, Lcom/orbotix/unity/mini/MiniLink;->CCCD:Ljava/util/UUID;

    invoke-virtual {v4, v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object v5

    .line 661
    if-eqz v5, :cond_6

    .line 662
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_4

    .line 663
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_4

    move v1, v3

    .line 664
    :goto_4
    if-eqz v1, :cond_5

    sget-object v1, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B

    :goto_5
    invoke-virtual {v5, v1}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 666
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v1, v5}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    .line 671
    :goto_6
    if-nez v1, :cond_7

    .line 672
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "could not enable notifications on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_4
    move v1, v2

    .line 663
    goto :goto_4

    .line 665
    :cond_5
    :try_start_2
    sget-object v1, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    .line 668
    :catch_1
    move-exception v1

    .line 669
    const-string v5, "enable notifications failed"

    invoke-static {v5, v1}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    move v1, v2

    goto :goto_6

    .line 675
    :cond_7
    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->current:Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 676
    invoke-direct {p0, v8, v9, v3}, Lcom/orbotix/unity/mini/MiniLink;->armTimeout(JZ)V

    goto/16 :goto_1

    .line 620
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private scheduleKeepAlive()V
    .locals 4

    .prologue
    .line 543
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$15;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$15;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 555
    return-void
.end method


# virtual methods
.method connect()V
    .locals 2

    .prologue
    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connect() requested by game; state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/orbotix/unity/mini/MiniLink;->state:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 131
    return-void
.end method

.method connectTo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 181
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/orbotix/unity/mini/MiniLink$7;-><init>(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 214
    return-void
.end method

.method disconnect()V
    .locals 2

    .prologue
    .line 134
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$4;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$4;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 141
    return-void
.end method

.method disconnectLater(J)V
    .locals 3

    .prologue
    .line 218
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$8;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$8;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 225
    return-void
.end method

.method getRobotId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    return-object v0
.end method

.method isMini(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 99
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->robotId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method post(Ljava/lang/Runnable;J)V
    .locals 2

    .prologue
    .line 233
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 234
    return-void
.end method

.method sendGameCommand(IBBI[B)V
    .locals 8

    .prologue
    .line 168
    iget-object v7, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$6;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/orbotix/unity/mini/MiniLink$6;-><init>(Lcom/orbotix/unity/mini/MiniLink;IBBI[B)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 174
    return-void
.end method

.method sendGameCommand(IBB[B)V
    .locals 6

    .prologue
    .line 164
    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/orbotix/unity/mini/MiniLink;->sendGameCommand(IBBI[B)V

    .line 165
    return-void
.end method

.method sendMini(II[BLjava/lang/String;)V
    .locals 2

    .prologue
    .line 242
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->apiChar:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_1

    .line 247
    :cond_0
    :goto_0
    return-void

    .line 245
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->apiChar:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-static {p1, p2, p3}, Lcom/orbotix/unity/mini/V2Packet;->build(II[B)[B

    move-result-object v1

    invoke-static {v0, v1, p4}, Lcom/orbotix/unity/mini/MiniLink$Op;->write(Landroid/bluetooth/BluetoothGattCharacteristic;[BLjava/lang/String;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v0

    .line 246
    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniLink;->enqueue(Lcom/orbotix/unity/mini/MiniLink$Op;)V

    goto :goto_0
.end method

.method setStabilizationOffTurnsMotorsOff(Z)V
    .locals 1

    .prologue
    .line 229
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->sphero:Lcom/orbotix/unity/mini/VirtualSphero;

    invoke-virtual {v0, p1}, Lcom/orbotix/unity/mini/VirtualSphero;->setStabilizationOffTurnsMotorsOff(Z)V

    .line 230
    return-void
.end method

.method sleepAndDisconnect()V
    .locals 2

    .prologue
    .line 145
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$5;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$5;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 161
    return-void
.end method

.method startScan()V
    .locals 2

    .prologue
    .line 103
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$2;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$2;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 112
    return-void
.end method

.method stopScan()V
    .locals 2

    .prologue
    .line 115
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$3;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$3;-><init>(Lcom/orbotix/unity/mini/MiniLink;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    return-void
.end method
