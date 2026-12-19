.class final Lcom/orbotix/unity/mini/V2Packet$Parser;
.super Ljava/lang/Object;
.source "V2Packet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/V2Packet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Parser"
.end annotation


# instance fields
.field private active:Z

.field private final buf:Ljava/io/ByteArrayOutputStream;

.field private escaped:Z

.field private final listener:Lcom/orbotix/unity/mini/V2Packet$Listener;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/V2Packet$Listener;)V
    .locals 2

    .prologue
    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    .line 105
    iput-object p1, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->listener:Lcom/orbotix/unity/mini/V2Packet$Listener;

    .line 106
    return-void
.end method

.method private finish()V
    .locals 10

    .prologue
    const/4 v7, 0x0

    .line 156
    iget-object v0, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    .line 157
    iget-object v0, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 158
    array-length v0, v8

    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 183
    :cond_0
    :goto_0
    return-void

    .line 161
    :cond_1
    aget-byte v0, v8, v7

    and-int/lit16 v1, v0, 0xff

    .line 162
    const/4 v0, 0x1

    .line 163
    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_2

    .line 164
    const/4 v0, 0x2

    .line 166
    :cond_2
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_3

    .line 167
    add-int/lit8 v0, v0, 0x1

    .line 169
    :cond_3
    add-int/lit8 v2, v0, 0x3

    array-length v3, v8

    add-int/lit8 v3, v3, -0x1

    if-gt v2, v3, :cond_0

    .line 172
    add-int/lit8 v3, v0, 0x1

    aget-byte v0, v8, v0

    and-int/lit16 v2, v0, 0xff

    .line 173
    add-int/lit8 v0, v3, 0x1

    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    .line 174
    add-int/lit8 v6, v0, 0x1

    aget-byte v0, v8, v0

    and-int/lit16 v4, v0, 0xff

    .line 176
    and-int/lit8 v0, v1, 0x1

    if-eqz v0, :cond_4

    array-length v0, v8

    add-int/lit8 v0, v0, -0x1

    if-ge v6, v0, :cond_4

    .line 177
    add-int/lit8 v0, v6, 0x1

    aget-byte v5, v8, v6

    and-int/lit16 v5, v5, 0xff

    .line 179
    :goto_1
    array-length v6, v8

    add-int/lit8 v6, v6, -0x1

    sub-int/2addr v6, v0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 180
    new-array v6, v9, [B

    .line 181
    invoke-static {v8, v0, v6, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 182
    iget-object v7, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->listener:Lcom/orbotix/unity/mini/V2Packet$Listener;

    new-instance v0, Lcom/orbotix/unity/mini/V2Packet$Incoming;

    invoke-direct/range {v0 .. v6}, Lcom/orbotix/unity/mini/V2Packet$Incoming;-><init>(IIIII[B)V

    invoke-interface {v7, v0}, Lcom/orbotix/unity/mini/V2Packet$Listener;->onPacket(Lcom/orbotix/unity/mini/V2Packet$Incoming;)V

    goto :goto_0

    :cond_4
    move v5, v7

    move v0, v6

    goto :goto_1
.end method


# virtual methods
.method push([B)V
    .locals 9

    .prologue
    const/16 v8, 0xd8

    const/16 v7, 0xab

    const/16 v6, 0x8d

    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 115
    if-nez p1, :cond_1

    .line 153
    :cond_0
    return-void

    .line 118
    :cond_1
    array-length v2, p1

    move v0, v1

    :goto_0
    if-ge v0, v2, :cond_0

    aget-byte v3, p1, v0

    .line 119
    and-int/lit16 v3, v3, 0xff

    .line 120
    if-ne v3, v6, :cond_3

    .line 121
    iget-object v3, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 122
    iput-boolean v5, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->active:Z

    .line 123
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->escaped:Z

    .line 118
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 126
    :cond_3
    iget-boolean v4, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->active:Z

    if-eqz v4, :cond_2

    .line 129
    if-ne v3, v8, :cond_4

    .line 130
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->active:Z

    .line 131
    invoke-direct {p0}, Lcom/orbotix/unity/mini/V2Packet$Parser;->finish()V

    goto :goto_1

    .line 134
    :cond_4
    iget-boolean v4, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->escaped:Z

    if-eqz v4, :cond_8

    .line 135
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->escaped:Z

    .line 136
    const/16 v4, 0x23

    if-ne v3, v4, :cond_5

    .line 137
    iget-object v3, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v3, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 138
    :cond_5
    const/4 v4, 0x5

    if-ne v3, v4, :cond_6

    .line 139
    iget-object v3, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v3, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 140
    :cond_6
    const/16 v4, 0x50

    if-ne v3, v4, :cond_7

    .line 141
    iget-object v3, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v3, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 143
    :cond_7
    iget-object v4, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 147
    :cond_8
    if-ne v3, v7, :cond_9

    .line 148
    iput-boolean v5, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->escaped:Z

    goto :goto_1

    .line 151
    :cond_9
    iget-object v4, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1
.end method

.method reset()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 109
    iget-object v0, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 110
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->active:Z

    .line 111
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/V2Packet$Parser;->escaped:Z

    .line 112
    return-void
.end method
