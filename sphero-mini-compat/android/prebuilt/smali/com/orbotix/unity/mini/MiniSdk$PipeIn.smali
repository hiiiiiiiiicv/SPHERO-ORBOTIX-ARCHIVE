.class final Lcom/orbotix/unity/mini/MiniSdk$PipeIn;
.super Ljava/io/InputStream;
.source "MiniSdk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/MiniSdk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PipeIn"
.end annotation


# instance fields
.field private volatile closed:Z

.field private current:[B

.field private final pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

.field private pos:I

.field private final queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<[B>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)V
    .locals 1

    .prologue
    .line 541
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 538
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 542
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 543
    return-void
.end method

.method private fill()Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 554
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    array-length v2, v2

    if-lt v0, v2, :cond_3

    .line 555
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    .line 556
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->closed:Z

    if-eqz v0, :cond_2

    .line 558
    const-wide/16 v2, 0x64

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_1
    move v0, v1

    .line 573
    :goto_2
    return v0

    .line 564
    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    const-wide/16 v2, 0x64

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 568
    iput v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    .line 569
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    if-eqz v0, :cond_0

    .line 570
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->waitUntilExpected([B)V

    goto :goto_0

    .line 565
    :catch_0
    move-exception v0

    move v0, v1

    .line 566
    goto :goto_2

    .line 573
    :cond_3
    const/4 v0, 0x1

    goto :goto_2

    .line 559
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method private waitUntilExpected([B)V
    .locals 7

    .prologue
    const/16 v6, 0x96

    const/4 v3, 0x3

    const/4 v1, 0x0

    .line 583
    array-length v0, p1

    const/4 v2, 0x4

    if-lt v0, v2, :cond_0

    const/4 v0, 0x1

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0xff

    if-ne v0, v2, :cond_0

    aget-byte v0, p1, v3

    if-nez v0, :cond_1

    .line 605
    :cond_0
    :goto_0
    return-void

    .line 586
    :cond_1
    aget-byte v0, p1, v3

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    .line 588
    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->deviceConnection:Ljava/lang/Object;

    const-string v2, "session"

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 589
    if-nez v0, :cond_3

    move v2, v1

    .line 591
    :goto_1
    if-ge v2, v6, :cond_2

    if-nez v0, :cond_2

    .line 592
    const-wide/16 v4, 0x2

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 593
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pipe:Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->deviceConnection:Ljava/lang/Object;

    const-string v4, "session"

    invoke-static {v0, v4}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 591
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 595
    :cond_2
    if-eqz v0, :cond_0

    .line 599
    :cond_3
    const-string v2, "sentQueue"

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 600
    :goto_2
    if-ge v1, v6, :cond_0

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 601
    const-wide/16 v4, 0x2

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 600
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 603
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public available()I
    .locals 2

    .prologue
    .line 631
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    .line 632
    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    array-length v0, v0

    iget v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    sub-int/2addr v0, v1

    goto :goto_0
.end method

.method public close()V
    .locals 1

    .prologue
    .line 637
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->closed:Z

    .line 638
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 639
    return-void
.end method

.method offer([B)V
    .locals 1

    .prologue
    .line 548
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->closed:Z

    if-nez v0, :cond_0

    .line 549
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 551
    :cond_0
    return-void
.end method

.method public declared-synchronized read()I
    .locals 3

    .prologue
    .line 609
    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->fill()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-nez v0, :cond_0

    .line 610
    const/4 v0, -0x1

    .line 612
    :goto_0
    monitor-exit p0

    return v0

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    iget v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    aget-byte v0, v0, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    and-int/lit16 v0, v0, 0xff

    goto :goto_0

    .line 609
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized read([BII)I
    .locals 3

    .prologue
    .line 617
    monitor-enter p0

    if-nez p3, :cond_0

    .line 618
    const/4 v0, 0x0

    .line 626
    :goto_0
    monitor-exit p0

    return v0

    .line 620
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->fill()Z

    move-result v0

    if-nez v0, :cond_1

    .line 621
    const/4 v0, -0x1

    goto :goto_0

    .line 623
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    array-length v0, v0

    iget v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 624
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->current:[B

    iget v2, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 625
    iget v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->pos:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 617
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
