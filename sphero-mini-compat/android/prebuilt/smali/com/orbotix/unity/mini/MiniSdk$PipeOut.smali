.class final Lcom/orbotix/unity/mini/MiniSdk$PipeOut;
.super Ljava/io/OutputStream;
.source "MiniSdk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/MiniSdk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PipeOut"
.end annotation


# instance fields
.field private final buf:Ljava/io/ByteArrayOutputStream;

.field private final pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)V
    .locals 1

    .prologue
    .line 647
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 645
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->buf:Ljava/io/ByteArrayOutputStream;

    .line 648
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 649
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 692
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->close()V

    .line 693
    return-void
.end method

.method public declared-synchronized write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 653
    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 654
    monitor-exit p0

    return-void

    .line 653
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized write([BII)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 658
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    iget-boolean v1, v1, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->closed:Z

    if-eqz v1, :cond_0

    .line 659
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Mini link closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 658
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 661
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 662
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    move v6, v0

    .line 665
    :goto_0
    array-length v0, v7

    sub-int/2addr v0, v6

    const/4 v1, 0x6

    if-lt v0, v1, :cond_4

    .line 666
    aget-byte v0, v7, v6

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xff

    if-ne v0, v1, :cond_1

    add-int/lit8 v0, v6, 0x1

    aget-byte v0, v7, v0

    and-int/lit16 v0, v0, 0xf8

    const/16 v1, 0xf8

    if-eq v0, v1, :cond_2

    .line 667
    :cond_1
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    .line 668
    goto :goto_0

    .line 670
    :cond_2
    add-int/lit8 v0, v6, 0x5

    aget-byte v0, v7, v0

    and-int/lit16 v0, v0, 0xff

    .line 671
    const/4 v1, 0x1

    if-ge v0, v1, :cond_3

    .line 672
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    .line 673
    goto :goto_0

    .line 675
    :cond_3
    add-int/lit8 v8, v0, 0x6

    .line 676
    array-length v1, v7

    sub-int/2addr v1, v6

    if-ge v1, v8, :cond_6

    .line 684
    :cond_4
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 685
    array-length v0, v7

    if-ge v6, v0, :cond_5

    .line 686
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->buf:Ljava/io/ByteArrayOutputStream;

    array-length v1, v7

    sub-int/2addr v1, v6

    invoke-virtual {v0, v7, v6, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 688
    :cond_5
    monitor-exit p0

    return-void

    .line 679
    :cond_6
    add-int/lit8 v0, v0, -0x1

    :try_start_2
    new-array v5, v0, [B

    .line 680
    add-int/lit8 v0, v6, 0x6

    const/4 v1, 0x0

    array-length v2, v5

    invoke-static {v7, v0, v5, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 681
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    add-int/lit8 v1, v6, 0x1

    aget-byte v1, v7, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, v6, 0x2

    aget-byte v2, v7, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v6, 0x3

    aget-byte v3, v7, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v6, 0x4

    aget-byte v4, v7, v4

    and-int/lit16 v4, v4, 0xff

    invoke-virtual/range {v0 .. v5}, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->onCommand(IIII[B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 682
    add-int v0, v6, v8

    move v6, v0

    .line 683
    goto :goto_0
.end method
