.class final Lcom/orbotix/unity/mini/V2Packet;
.super Ljava/lang/Object;
.source "V2Packet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/orbotix/unity/mini/V2Packet$Parser;,
        Lcom/orbotix/unity/mini/V2Packet$Listener;,
        Lcom/orbotix/unity/mini/V2Packet$Incoming;
    }
.end annotation


# static fields
.field static final EOP:I = 0xd8

.field static final ESC:I = 0xab

.field static final FLAGS_DEFAULT:I = 0xa

.field static final SOP:I = 0x8d

.field private static seq:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 22
    const/4 v0, 0x0

    sput v0, Lcom/orbotix/unity/mini/V2Packet;->seq:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method static declared-synchronized build(II[B)[B
    .locals 7

    .prologue
    const/4 v0, 0x0

    .line 28
    const-class v3, Lcom/orbotix/unity/mini/V2Packet;

    monitor-enter v3

    if-nez p2, :cond_0

    .line 29
    const/4 v1, 0x0

    :try_start_0
    new-array p2, v1, [B

    .line 31
    :cond_0
    array-length v1, p2

    add-int/lit8 v1, v1, 0x4

    new-array v4, v1, [I

    .line 32
    const/4 v1, 0x0

    const/16 v2, 0xa

    aput v2, v4, v1

    .line 33
    const/4 v1, 0x1

    and-int/lit16 v2, p0, 0xff

    aput v2, v4, v1

    .line 34
    const/4 v1, 0x2

    and-int/lit16 v2, p1, 0xff

    aput v2, v4, v1

    .line 35
    const/4 v1, 0x3

    sget v2, Lcom/orbotix/unity/mini/V2Packet;->seq:I

    add-int/lit8 v5, v2, 0x1

    sput v5, Lcom/orbotix/unity/mini/V2Packet;->seq:I

    and-int/lit16 v2, v2, 0xff

    aput v2, v4, v1

    move v1, v0

    .line 36
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 37
    add-int/lit8 v2, v1, 0x4

    aget-byte v5, p2, v1

    and-int/lit16 v5, v5, 0xff

    aput v5, v4, v2

    .line 36
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 40
    :cond_1
    array-length v5, v4

    move v1, v0

    move v2, v0

    :goto_1
    if-ge v1, v5, :cond_2

    aget v6, v4, v1

    .line 41
    add-int/2addr v2, v6

    .line 40
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 43
    :cond_2
    xor-int/lit8 v1, v2, -0x1

    and-int/lit16 v1, v1, 0xff

    .line 45
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length v5, v4

    add-int/lit8 v5, v5, 0x8

    invoke-direct {v2, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 46
    const/16 v5, 0x8d

    invoke-virtual {v2, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 47
    array-length v5, v4

    :goto_2
    if-ge v0, v5, :cond_3

    aget v6, v4, v0

    .line 48
    invoke-static {v2, v6}, Lcom/orbotix/unity/mini/V2Packet;->writeEscaped(Ljava/io/ByteArrayOutputStream;I)V

    .line 47
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 50
    :cond_3
    invoke-static {v2, v1}, Lcom/orbotix/unity/mini/V2Packet;->writeEscaped(Ljava/io/ByteArrayOutputStream;I)V

    .line 51
    const/16 v0, 0xd8

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 52
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    monitor-exit v3

    return-object v0

    .line 28
    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static writeEscaped(Ljava/io/ByteArrayOutputStream;I)V
    .locals 2

    .prologue
    const/16 v1, 0xab

    .line 56
    if-ne p1, v1, :cond_0

    .line 57
    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 58
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 68
    :goto_0
    return-void

    .line 59
    :cond_0
    const/16 v0, 0x8d

    if-ne p1, v0, :cond_1

    .line 60
    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 61
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 62
    :cond_1
    const/16 v0, 0xd8

    if-ne p1, v0, :cond_2

    .line 63
    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 64
    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 66
    :cond_2
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0
.end method
