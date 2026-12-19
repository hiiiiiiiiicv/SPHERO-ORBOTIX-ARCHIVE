.class final Lcom/orbotix/unity/mini/MiniLog;
.super Ljava/lang/Object;
.source "MiniLog.java"


# static fields
.field private static final MAX_FILE_BYTES:J = 0x80000L

.field static final TAG:Ljava/lang/String; = "SpheroMini"

.field private static final TIME:Ljava/text/SimpleDateFormat;

.field private static context:Landroid/content/Context;

.field private static file:Ljava/io/File;

.field private static publicFile:Ljava/io/File;

.field private static statusToast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 34
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/orbotix/unity/mini/MiniLog;->TIME:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method static synthetic access$000()Landroid/widget/Toast;
    .locals 1

    .prologue
    .line 26
    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->statusToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic access$002(Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 0

    .prologue
    .line 26
    sput-object p0, Lcom/orbotix/unity/mini/MiniLog;->statusToast:Landroid/widget/Toast;

    return-object p0
.end method

.method private static append(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 142
    if-nez p0, :cond_1

    .line 158
    :cond_0
    :goto_0
    return-void

    .line 145
    :cond_1
    const/4 v1, 0x0

    .line 147
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 151
    if-eqz v0, :cond_0

    .line 153
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 154
    :catch_0
    move-exception v0

    goto :goto_0

    .line 149
    :catch_1
    move-exception v0

    move-object v0, v1

    .line 151
    :goto_1
    if-eqz v0, :cond_0

    .line 153
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_0

    .line 154
    :catch_2
    move-exception v0

    goto :goto_0

    .line 151
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    :goto_2
    if-eqz v3, :cond_2

    .line 153
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileWriter;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_3

    .line 157
    :cond_2
    :goto_3
    throw v2

    .line 154
    :catch_3
    move-exception v0

    goto :goto_3

    .line 151
    :catchall_1
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    goto :goto_2

    .line 149
    :catch_4
    move-exception v1

    goto :goto_1
.end method

.method static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .prologue
    .line 87
    const-string v0, "SpheroMini"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    const-string v0, "E"

    if-nez p1, :cond_0

    :goto_0
    invoke-static {v0, p0}, Lcom/orbotix/unity/mini/MiniLog;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    return-void

    .line 88
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " :: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method

.method static hex([B)Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 161
    if-nez p0, :cond_0

    .line 162
    const-string v0, "null"

    .line 171
    :goto_0
    return-object v0

    .line 164
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    array-length v0, p0

    mul-int/lit8 v0, v0, 0x3

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    move v0, v1

    .line 165
    :goto_1
    array-length v3, p0

    if-ge v0, v3, :cond_2

    .line 166
    if-lez v0, :cond_1

    .line 167
    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 169
    :cond_1
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%02x"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aget-byte v6, p0, v0

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 171
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method static i(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 77
    const-string v0, "SpheroMini"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    const-string v0, "I"

    invoke-static {v0, p0}, Lcom/orbotix/unity/mini/MiniLog;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    return-void
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .locals 8

    .prologue
    const-wide/32 v6, 0x80000

    .line 40
    const-class v1, Lcom/orbotix/unity/mini/MiniLog;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->context:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    if-nez p0, :cond_1

    .line 74
    :cond_0
    :goto_0
    monitor-exit v1

    return-void

    .line 43
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLog;->context:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    :try_start_2
    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 46
    if-nez v0, :cond_2

    .line 47
    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 49
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "sphero-mini-log.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v2, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;

    .line 50
    sget-object v2, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v2, v2, v6

    if-lez v2, :cond_3

    .line 51
    new-instance v2, Ljava/io/File;

    const-string v3, "sphero-mini-log-old.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 53
    sget-object v3, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;

    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 54
    new-instance v2, Ljava/io/File;

    const-string v3, "sphero-mini-log.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v2, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 60
    :cond_3
    :goto_1
    :try_start_3
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 61
    if-eqz v0, :cond_5

    .line 62
    new-instance v2, Ljava/io/File;

    const-string v3, "sphero-mini-log.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v0, v4, v6

    if-lez v0, :cond_4

    .line 64
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 66
    :cond_4
    new-instance v0, Ljava/io/FileWriter;

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    .line 67
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 68
    sput-object v2, Lcom/orbotix/unity/mini/MiniLog;->publicFile:Ljava/io/File;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 73
    :cond_5
    :goto_2
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "---- app started ---- log copy in Downloads: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->publicFile:Ljava/io/File;

    if-eqz v0, :cond_6

    const-string v0, "yes"

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_0

    .line 40
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 56
    :catch_0
    move-exception v0

    .line 57
    const/4 v0, 0x0

    :try_start_5
    sput-object v0, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;

    goto :goto_1

    .line 70
    :catch_1
    move-exception v0

    .line 71
    const/4 v0, 0x0

    sput-object v0, Lcom/orbotix/unity/mini/MiniLog;->publicFile:Ljava/io/File;

    goto :goto_2

    .line 73
    :cond_6
    const-string v0, "no"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3
.end method

.method static status(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[status] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 115
    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->context:Landroid/content/Context;

    .line 116
    if-nez v0, :cond_0

    .line 133
    :goto_0
    return-void

    .line 119
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/orbotix/unity/mini/MiniLog$2;

    invoke-direct {v2, v0, p0}, Lcom/orbotix/unity/mini/MiniLog$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method static toast(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[toast] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 94
    sget-object v0, Lcom/orbotix/unity/mini/MiniLog;->context:Landroid/content/Context;

    .line 95
    if-nez v0, :cond_0

    .line 107
    :goto_0
    return-void

    .line 98
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/orbotix/unity/mini/MiniLog$1;

    invoke-direct {v2, v0, p0}, Lcom/orbotix/unity/mini/MiniLog$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method static w(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 82
    const-string v0, "SpheroMini"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const-string v0, "W"

    invoke-static {v0, p0}, Lcom/orbotix/unity/mini/MiniLog;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method private static declared-synchronized write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 136
    const-class v1, Lcom/orbotix/unity/mini/MiniLog;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/orbotix/unity/mini/MiniLog;->TIME:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    sget-object v2, Lcom/orbotix/unity/mini/MiniLog;->file:Ljava/io/File;

    invoke-static {v2, v0}, Lcom/orbotix/unity/mini/MiniLog;->append(Ljava/io/File;Ljava/lang/String;)V

    .line 138
    sget-object v2, Lcom/orbotix/unity/mini/MiniLog;->publicFile:Ljava/io/File;

    invoke-static {v2, v0}, Lcom/orbotix/unity/mini/MiniLog;->append(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    monitor-exit v1

    return-void

    .line 136
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
