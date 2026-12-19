.class public final Lcom/orbotix/unity/mini/MiniSdk;
.super Ljava/lang/Object;
.source "MiniSdk.java"

# interfaces
.implements Lcom/orbotix/unity/mini/GameSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/orbotix/unity/mini/MiniSdk$Pipe;,
        Lcom/orbotix/unity/mini/MiniSdk$PipeIn;,
        Lcom/orbotix/unity/mini/MiniSdk$PipeOut;
    }
.end annotation


# static fields
.field private static final CONNECT_WAIT_MS:J = 0x61a8L

.field private static final MAIN:Landroid/os/Handler;

.field private static final SCAN_AFTER_FOUND_MS:J = 0x5dcL

.field private static final SCAN_CALLBACK:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

.field private static final SCAN_MS:J = 0x1388L

.field private static final SINK:Lcom/orbotix/unity/mini/MiniSdk;

.field private static link:Lcom/orbotix/unity/mini/MiniLink;

.field private static final minis:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile pendingPipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

.field private static pendingProvider:Ljava/lang/Object;

.field private static volatile pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

.field private static scanToken:I

.field private static scanning:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 48
    new-instance v0, Lcom/orbotix/unity/mini/MiniSdk;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MiniSdk;-><init>()V

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->SINK:Lcom/orbotix/unity/mini/MiniSdk;

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->MAIN:Landroid/os/Handler;

    .line 53
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    .line 111
    new-instance v0, Lcom/orbotix/unity/mini/MiniSdk$1;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MiniSdk$1;-><init>()V

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->SCAN_CALLBACK:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    return-void
.end method

.method static synthetic access$000([B)Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniSdk;->nameFromScanRecord([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/Map;
    .locals 1

    .prologue
    .line 43
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200()I
    .locals 1

    .prologue
    .line 43
    sget v0, Lcom/orbotix/unity/mini/MiniSdk;->scanToken:I

    return v0
.end method

.method static synthetic access$300()Z
    .locals 1

    .prologue
    .line 43
    sget-boolean v0, Lcom/orbotix/unity/mini/MiniSdk;->scanning:Z

    return v0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 43
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pendingProvider:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$500(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 43
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniSdk;->finishScan(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 43
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700()Lcom/orbotix/unity/mini/MiniSdk$Pipe;
    .locals 1

    .prologue
    .line 43
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    return-object v0
.end method

.method static synthetic access$702(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)Lcom/orbotix/unity/mini/MiniSdk$Pipe;
    .locals 0

    .prologue
    .line 43
    sput-object p0, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    return-object p0
.end method

.method static synthetic access$800()Lcom/orbotix/unity/mini/MiniLink;
    .locals 1

    .prologue
    .line 43
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    return-object v0
.end method

.method private static addMini(Ljava/lang/Object;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 227
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    .line 228
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "findRobot"

    new-array v3, v6, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 229
    new-array v2, v6, [Ljava/lang/Object;

    aput-object v1, v2, v5

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 230
    if-nez v0, :cond_1

    .line 231
    const-string v0, "orbotix.sphero.Sphero"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 232
    new-array v2, v6, [Ljava/lang/Class;

    const-class v3, Landroid/bluetooth/BluetoothDevice;

    aput-object v3, v2, v5

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 234
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "getName"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 235
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 236
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "setName"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :cond_0
    :goto_0
    const-string v0, "robots"

    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 241
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "added "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " to the robot list"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 244
    :cond_1
    const-string v0, "context"

    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 245
    if-eqz v0, :cond_2

    .line 246
    new-instance v2, Landroid/content/Intent;

    const-string v3, "orbotix.robot.initent.action.FOUND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 247
    const-string v3, "orbotix.robot.RobotId"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 248
    invoke-virtual {v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 250
    :cond_2
    return-void

    .line 238
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static checksum([BII)B
    .locals 2

    .prologue
    .line 463
    const/4 v0, 0x0

    .line 464
    :goto_0
    if-ge p1, p2, :cond_0

    .line 465
    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    .line 464
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 467
    :cond_0
    xor-int/lit8 v0, v0, -0x1

    int-to-byte v0, v0

    return v0
.end method

.method private static connectMini(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v7, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 330
    sget-object v3, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    monitor-enter v3

    .line 331
    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 332
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    sget-object v3, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 334
    if-eqz v3, :cond_0

    .line 335
    invoke-virtual {v3}, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->close()V

    .line 337
    :cond_0
    new-instance v3, Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    invoke-direct {v3, p0, p1}, Lcom/orbotix/unity/mini/MiniSdk$Pipe;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 338
    sput-object v3, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 339
    sget-object v4, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v4, p1, v0}, Lcom/orbotix/unity/mini/MiniLink;->connectTo(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object v0, v3, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->online:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v4, 0x61a8

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v4, v5, v6}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, v3, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->isOnline:Z

    if-nez v0, :cond_2

    .line 341
    :cond_1
    const-string v0, "Mini did not come online for the SDK"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    move v0, v1

    .line 369
    :goto_0
    return v0

    .line 332
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 344
    :cond_2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "closed"

    invoke-static {p0, v4}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 345
    const-string v0, "the app gave up on the connection while the Mini was connecting"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    move v0, v1

    .line 346
    goto :goto_0

    .line 349
    :cond_3
    const-string v0, "orbotix.robot.internal.DeviceConnection"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 350
    const-string v4, "orbotix.robot.internal.DeviceConnection$DeviceSession"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 351
    new-array v5, v7, [Ljava/lang/Class;

    aput-object v0, v5, v1

    const-class v0, Landroid/bluetooth/BluetoothSocket;

    aput-object v0, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 352
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 354
    const-class v5, Lcom/orbotix/unity/mini/MiniSdk;

    monitor-enter v5

    .line 355
    :try_start_2
    sput-object v3, Lcom/orbotix/unity/mini/MiniSdk;->pendingPipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 357
    const/4 v3, 0x2

    :try_start_3
    new-array v3, v3, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v3, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    aput-object v7, v3, v6

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result-object v0

    .line 359
    const/4 v3, 0x0

    :try_start_4
    sput-object v3, Lcom/orbotix/unity/mini/MiniSdk;->pendingPipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 361
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 362
    const-string v3, "session"

    invoke-static {p0, v3, v0}, Lcom/orbotix/unity/mini/MiniSdk;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 363
    const-string v3, "start"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 364
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 365
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    const-string v0, "responseHandler"

    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 368
    const-string v0, "SDK session running over the Mini link"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    move v0, v2

    .line 369
    goto :goto_0

    .line 359
    :catchall_1
    move-exception v0

    const/4 v1, 0x0

    :try_start_5
    sput-object v1, Lcom/orbotix/unity/mini/MiniSdk;->pendingPipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 360
    throw v0

    .line 361
    :catchall_2
    move-exception v0

    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .prologue
    .line 701
    :goto_0
    if-eqz p0, :cond_0

    .line 703
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 704
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 705
    return-object v0

    .line 706
    :catch_0
    move-exception v0

    .line 701
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 709
    :cond_0
    new-instance v0, Ljava/lang/NoSuchFieldException;

    invoke-direct {v0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static finishScan(Ljava/lang/Object;)V
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 185
    sget-boolean v0, Lcom/orbotix/unity/mini/MiniSdk;->scanning:Z

    if-nez v0, :cond_0

    .line 222
    :goto_0
    return-void

    .line 188
    :cond_0
    sput-boolean v2, Lcom/orbotix/unity/mini/MiniSdk;->scanning:Z

    .line 189
    sget v0, Lcom/orbotix/unity/mini/MiniSdk;->scanToken:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/orbotix/unity/mini/MiniSdk;->scanToken:I

    .line 190
    const/4 v0, 0x0

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pendingProvider:Ljava/lang/Object;

    .line 191
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    .line 193
    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->SCAN_CALLBACK:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v3, v0}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 197
    :goto_1
    :try_start_1
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v4

    .line 198
    const-string v0, "bondedDevices"

    invoke-static {p0, v0, v4}, Lcom/orbotix/unity/mini/MiniSdk;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 199
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "introducePotentialRobot"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Landroid/bluetooth/BluetoothDevice;

    aput-object v7, v5, v6

    invoke-virtual {v0, v1, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 200
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 202
    if-eqz v4, :cond_1

    .line 203
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    .line 204
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v0, v6, v7

    invoke-virtual {v1, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 219
    :catch_0
    move-exception v0

    .line 220
    const-string v1, "finishing the robot search failed"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 209
    :cond_1
    :try_start_2
    sget-object v1, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 210
    :try_start_3
    new-instance v5, Ljava/util/LinkedHashMap;

    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    invoke-direct {v5, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 211
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 212
    :try_start_4
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 213
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v1, v0}, Lcom/orbotix/unity/mini/MiniSdk;->addMini(Ljava/lang/Object;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 211
    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0

    .line 215
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "robots: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Mini(s), "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v4, :cond_3

    move v0, v2

    :goto_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " paired device(s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 216
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "analyzePairedRobots"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 217
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 218
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 215
    :cond_3
    invoke-interface {v4}, Ljava/util/Set;->size()I
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    move-result v0

    goto :goto_4

    .line 194
    :catch_1
    move-exception v0

    goto/16 :goto_1
.end method

.method static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 713
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/orbotix/unity/mini/MiniSdk;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static inputFor(Landroid/bluetooth/BluetoothSocket;)Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 377
    if-eqz p0, :cond_0

    .line 378
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 384
    :goto_0
    return-object v0

    .line 380
    :cond_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pendingPipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 381
    if-nez v0, :cond_1

    .line 382
    new-instance v0, Ljava/io/IOException;

    const-string v1, "no socket and no Mini link"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 384
    :cond_1
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    goto :goto_0
.end method

.method private static isMini(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 73
    sget-object v1, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    monitor-enter v1

    .line 74
    if-eqz p0, :cond_0

    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    monitor-exit v1

    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 75
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static declared-synchronized link(Landroid/content/Context;)Lcom/orbotix/unity/mini/MiniLink;
    .locals 3

    .prologue
    .line 63
    const-class v1, Lcom/orbotix/unity/mini/MiniSdk;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 64
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniLog;->init(Landroid/content/Context;)V

    .line 65
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink;

    sget-object v2, Lcom/orbotix/unity/mini/MiniSdk;->SINK:Lcom/orbotix/unity/mini/MiniSdk;

    invoke-direct {v0, p0, v2}, Lcom/orbotix/unity/mini/MiniLink;-><init>(Landroid/content/Context;Lcom/orbotix/unity/mini/GameSink;)V

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    .line 66
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/orbotix/unity/mini/MiniLink;->setStabilizationOffTurnsMotorsOff(Z)V

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Mini support ready (old Orbotix SDK, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 69
    :cond_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 63
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static nameFromScanRecord([B)Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 253
    if-nez p0, :cond_0

    move-object v0, v1

    .line 272
    :goto_0
    return-object v0

    .line 256
    :cond_0
    const/4 v0, 0x0

    .line 257
    :goto_1
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 258
    aget-byte v2, p0, v0

    and-int/lit16 v3, v2, 0xff

    .line 259
    if-eqz v3, :cond_1

    add-int v2, v0, v3

    array-length v4, p0

    add-int/lit8 v4, v4, -0x1

    if-le v2, v4, :cond_2

    :cond_1
    move-object v0, v1

    .line 272
    goto :goto_0

    .line 262
    :cond_2
    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    .line 263
    const/16 v4, 0x8

    if-eq v2, v4, :cond_3

    const/16 v4, 0x9

    if-ne v2, v4, :cond_4

    .line 265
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

    .line 266
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 267
    goto :goto_0

    .line 270
    :cond_4
    add-int/lit8 v2, v3, 0x1

    add-int/2addr v0, v2

    .line 271
    goto :goto_1
.end method

.method public static onConnectThread(Ljava/lang/Object;)Z
    .locals 7

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 288
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "getRobot"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 289
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v5, "getDevice"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    .line 290
    if-nez v0, :cond_0

    move-object v0, v3

    .line 291
    :goto_0
    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniSdk;->isMini(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    move v0, v1

    .line 325
    :goto_1
    return v0

    .line 290
    :cond_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 294
    :catch_0
    move-exception v0

    .line 295
    const-string v2, "onConnectThread"

    invoke-static {v2, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 296
    goto :goto_1

    .line 300
    :cond_1
    :try_start_1
    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->connectMini(Ljava/lang/Object;Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    .line 304
    :goto_2
    if-nez v1, :cond_4

    .line 306
    :try_start_2
    sget-object v1, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 307
    if-eqz v1, :cond_2

    iget-object v3, v1, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->address:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 308
    const/4 v0, 0x0

    sput-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 309
    invoke-virtual {v1}, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->close()V

    .line 311
    :cond_2
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    if-eqz v0, :cond_3

    .line 312
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->disconnect()V

    .line 314
    :cond_3
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setConnected"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v1, v3

    invoke-virtual {v0, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    const-string v0, "connecting"

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/orbotix/unity/mini/MiniSdk;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 321
    :cond_4
    :goto_3
    :try_start_3
    const-string v0, "connectionLatch"

    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    :goto_4
    move v0, v2

    .line 325
    goto :goto_1

    .line 301
    :catch_1
    move-exception v3

    .line 302
    const-string v5, "connecting the Mini for the SDK failed"

    invoke-static {v5, v3}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    .line 316
    :catch_2
    move-exception v0

    .line 317
    const-string v1, "cleaning up a failed connect"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 322
    :catch_3
    move-exception v0

    .line 323
    const-string v1, "connection latch"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method public static onFindRobots(Ljava/lang/Object;)Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 88
    :try_start_0
    const-string v0, "context"

    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 89
    if-nez v0, :cond_0

    move v0, v1

    .line 106
    :goto_0
    return v0

    .line 92
    :cond_0
    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniSdk;->link(Landroid/content/Context;)Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    if-nez v0, :cond_1

    move v0, v1

    .line 93
    goto :goto_0

    .line 95
    :cond_1
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 96
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_3

    :cond_2
    move v0, v1

    .line 97
    goto :goto_0

    .line 99
    :cond_3
    sget-boolean v3, Lcom/orbotix/unity/mini/MiniSdk;->scanning:Z

    if-eqz v3, :cond_4

    move v0, v2

    .line 100
    goto :goto_0

    .line 102
    :cond_4
    invoke-static {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk;->startScan(Ljava/lang/Object;Landroid/bluetooth/BluetoothAdapter;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v2

    .line 103
    goto :goto_0

    .line 104
    :catch_0
    move-exception v0

    .line 105
    const-string v2, "onFindRobots"

    invoke-static {v2, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 106
    goto :goto_0
.end method

.method public static outputFor(Landroid/bluetooth/BluetoothSocket;)Ljava/io/OutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 388
    if-eqz p0, :cond_0

    .line 389
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 395
    :goto_0
    return-object v0

    .line 391
    :cond_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pendingPipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 392
    if-nez v0, :cond_1

    .line 393
    new-instance v0, Ljava/io/IOException;

    const-string v1, "no socket and no Mini link"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 395
    :cond_1
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->out:Lcom/orbotix/unity/mini/MiniSdk$PipeOut;

    goto :goto_0
.end method

.method static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 717
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/orbotix/unity/mini/MiniSdk;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 718
    return-void
.end method

.method private static startScan(Ljava/lang/Object;Landroid/bluetooth/BluetoothAdapter;)V
    .locals 4

    .prologue
    .line 153
    const/4 v0, 0x1

    sput-boolean v0, Lcom/orbotix/unity/mini/MiniSdk;->scanning:Z

    .line 154
    sget v0, Lcom/orbotix/unity/mini/MiniSdk;->scanToken:I

    add-int/lit8 v2, v0, 0x1

    sput v2, Lcom/orbotix/unity/mini/MiniSdk;->scanToken:I

    .line 155
    sput-object p0, Lcom/orbotix/unity/mini/MiniSdk;->pendingProvider:Ljava/lang/Object;

    .line 156
    sget-object v1, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    monitor-enter v1

    .line 157
    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->minis:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 158
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    const/4 v0, 0x0

    .line 161
    :try_start_1
    sget-object v1, Lcom/orbotix/unity/mini/MiniSdk;->SCAN_CALLBACK:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {p1, v1}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result v0

    .line 165
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "looking for robots: paired Spheros + Sphero Mini scan (startLeScan="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 166
    if-nez v0, :cond_0

    .line 167
    const-string v0, "can\'t scan for a Sphero Mini: allow Location for this app and turn Location on"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->toast(Ljava/lang/String;)V

    .line 168
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniSdk;->finishScan(Ljava/lang/Object;)V

    .line 180
    :goto_1
    return-void

    .line 158
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 162
    :catch_0
    move-exception v1

    .line 163
    const-string v3, "startLeScan failed (location permission?)"

    invoke-static {v3, v1}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 171
    :cond_0
    const-string v0, "looking for a Sphero Mini..."

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->toast(Ljava/lang/String;)V

    .line 172
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/orbotix/unity/mini/MiniSdk$2;

    invoke-direct {v1, v2, p0}, Lcom/orbotix/unity/mini/MiniSdk$2;-><init>(ILjava/lang/Object;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1
.end method


# virtual methods
.method public async(Ljava/lang/String;II[B)V
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x0

    .line 442
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 443
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->address:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 460
    :cond_0
    :goto_0
    return-void

    .line 446
    :cond_1
    if-nez p4, :cond_2

    .line 447
    new-array p4, v5, [B

    .line 450
    :cond_2
    array-length v1, p4

    add-int/lit8 v1, v1, 0x1

    .line 451
    array-length v2, p4

    add-int/lit8 v2, v2, 0x6

    new-array v2, v2, [B

    .line 452
    const/4 v3, -0x1

    aput-byte v3, v2, v5

    .line 453
    const/4 v3, 0x1

    const/4 v4, -0x2

    aput-byte v4, v2, v3

    .line 454
    int-to-byte v3, p3

    aput-byte v3, v2, v6

    .line 455
    const/4 v3, 0x3

    shr-int/lit8 v4, v1, 0x8

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 456
    const/4 v3, 0x4

    int-to-byte v1, v1

    aput-byte v1, v2, v3

    .line 457
    const/4 v1, 0x5

    array-length v3, p4

    invoke-static {p4, v5, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 458
    array-length v1, v2

    add-int/lit8 v1, v1, -0x1

    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v6, v3}, Lcom/orbotix/unity/mini/MiniSdk;->checksum([BII)B

    move-result v3

    aput-byte v3, v2, v1

    .line 459
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    invoke-virtual {v0, v2}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->offer([B)V

    goto :goto_0
.end method

.method public notifyState(Ljava/lang/String;IB)V
    .locals 2

    .prologue
    .line 404
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 405
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->address:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 417
    :cond_0
    :goto_0
    return-void

    .line 408
    :cond_1
    const/4 v1, 0x2

    if-ne p3, v1, :cond_2

    .line 409
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->isOnline:Z

    .line 410
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->online:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_0

    .line 411
    :cond_2
    const/4 v1, 0x5

    if-ne p3, v1, :cond_3

    .line 412
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->online:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_0

    .line 413
    :cond_3
    const/4 v1, 0x4

    if-ne p3, v1, :cond_0

    .line 414
    iget-object v1, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->online:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 415
    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->onDropped()V

    goto :goto_0
.end method

.method public respond(Ljava/lang/String;IIII[B)V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v3, -0x1

    const/4 v4, 0x0

    .line 421
    sget-object v0, Lcom/orbotix/unity/mini/MiniSdk;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 422
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->address:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 438
    :cond_0
    :goto_0
    return-void

    .line 425
    :cond_1
    if-nez p6, :cond_2

    .line 426
    new-array p6, v4, [B

    .line 429
    :cond_2
    array-length v1, p6

    add-int/lit8 v1, v1, 0x6

    new-array v1, v1, [B

    .line 430
    aput-byte v3, v1, v4

    .line 431
    const/4 v2, 0x1

    aput-byte v3, v1, v2

    .line 432
    int-to-byte v2, p2

    aput-byte v2, v1, v5

    .line 433
    const/4 v2, 0x3

    int-to-byte v3, p5

    aput-byte v3, v1, v2

    .line 434
    const/4 v2, 0x4

    array-length v3, p6

    add-int/lit8 v3, v3, 0x1

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 435
    const/4 v2, 0x5

    array-length v3, p6

    invoke-static {p6, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 436
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    invoke-static {v1, v5, v3}, Lcom/orbotix/unity/mini/MiniSdk;->checksum([BII)B

    move-result v3

    aput-byte v3, v1, v2

    .line 437
    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    invoke-virtual {v0, v1}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->offer([B)V

    goto :goto_0
.end method
