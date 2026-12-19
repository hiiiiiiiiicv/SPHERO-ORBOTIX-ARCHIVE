.class public final Lcom/orbotix/unity/mini/MiniHooks;
.super Ljava/lang/Object;
.source "MiniHooks.java"


# static fields
.field private static link:Lcom/orbotix/unity/mini/MiniLink;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method private static currentActivity()Landroid/content/Context;
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 37
    :try_start_0
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 38
    const-string v2, "currentActivity"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    :goto_0
    return-object v0

    .line 39
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 40
    goto :goto_0
.end method

.method private static isMini(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 45
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    .line 46
    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/orbotix/unity/mini/MiniLink;->isMini(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isMiniFirmwareTarget(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 157
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    const-string v0, "blocked a firmware action for the Mini"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    const/4 v0, 0x1

    .line 163
    :goto_0
    return v0

    .line 161
    :catch_0
    move-exception v0

    .line 163
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static declared-synchronized link(Ljava/lang/Object;)Lcom/orbotix/unity/mini/MiniLink;
    .locals 4

    .prologue
    .line 23
    const-class v1, Lcom/orbotix/unity/mini/MiniHooks;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    if-nez v0, :cond_1

    if-eqz p0, :cond_1

    .line 24
    invoke-static {}, Lcom/orbotix/unity/mini/MiniHooks;->currentActivity()Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 25
    if-nez v0, :cond_0

    .line 26
    const/4 v0, 0x0

    .line 32
    :goto_0
    monitor-exit v1

    return-object v0

    .line 28
    :cond_0
    :try_start_1
    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->init(Landroid/content/Context;)V

    .line 29
    new-instance v2, Lcom/orbotix/unity/mini/MiniLink;

    new-instance v3, Lcom/orbotix/unity/mini/GameBridge;

    invoke-direct {v3, p0}, Lcom/orbotix/unity/mini/GameBridge;-><init>(Ljava/lang/Object;)V

    invoke-direct {v2, v0, v3}, Lcom/orbotix/unity/mini/MiniLink;-><init>(Landroid/content/Context;Lcom/orbotix/unity/mini/GameSink;)V

    sput-object v2, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    .line 30
    const-string v0, "Mini support ready"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 32
    :cond_1
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 23
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static onConnectRobot(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 77
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->connect()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    const/4 v0, 0x1

    .line 84
    :goto_0
    return v0

    .line 81
    :catch_0
    move-exception v0

    .line 82
    const-string v1, "onConnectRobot"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static onDisconnectRobot(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 89
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    const/4 v0, 0x1

    .line 96
    :goto_0
    return v0

    .line 93
    :catch_0
    move-exception v0

    .line 94
    const-string v1, "onDisconnectRobot"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 96
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static onFirmwareCheckForUpdate(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 6

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 140
    :try_start_0
    invoke-static {p1}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 150
    :goto_0
    return v0

    .line 143
    :cond_0
    const-string v0, "firmware check for Mini -> up to date"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "deliverFirmwareNotification"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 145
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 146
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 147
    goto :goto_0

    .line 148
    :catch_0
    move-exception v0

    .line 149
    const-string v1, "onFirmwareCheckForUpdate"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 150
    invoke-static {p1}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0
.end method

.method public static onSendCommand(Ljava/lang/String;IBB[B)Z
    .locals 2

    .prologue
    .line 101
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/orbotix/unity/mini/MiniLink;->sendGameCommand(IBB[B)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    const/4 v0, 0x1

    .line 109
    :goto_0
    return v0

    .line 105
    :catch_0
    move-exception v0

    .line 106
    const-string v1, "onSendCommand"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 107
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0

    .line 109
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static onSleep(Ljava/lang/String;B)Z
    .locals 2

    .prologue
    .line 114
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->sleepAndDisconnect()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    const/4 v0, 0x1

    .line 121
    :goto_0
    return v0

    .line 118
    :catch_0
    move-exception v0

    .line 119
    const-string v1, "onSleep"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 121
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static onStartDiscovery(Ljava/lang/Object;I)V
    .locals 2

    .prologue
    .line 54
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->link(Ljava/lang/Object;)Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    .line 55
    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->startScan()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    :cond_0
    :goto_0
    return-void

    .line 58
    :catch_0
    move-exception v0

    .line 59
    const-string v1, "onStartDiscovery"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static onStopDiscovery(Ljava/lang/Object;I)V
    .locals 2

    .prologue
    .line 66
    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniHooks;->link:Lcom/orbotix/unity/mini/MiniLink;

    .line 67
    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->stopScan()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    :cond_0
    :goto_0
    return-void

    .line 70
    :catch_0
    move-exception v0

    .line 71
    const-string v1, "onStopDiscovery"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static serialNumberFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 127
    :try_start_0
    invoke-static {p0}, Lcom/orbotix/unity/mini/MiniHooks;->isMini(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    :goto_0
    return-object p0

    .line 130
    :catch_0
    move-exception v0

    .line 132
    :cond_0
    const/4 p0, 0x0

    goto :goto_0
.end method
