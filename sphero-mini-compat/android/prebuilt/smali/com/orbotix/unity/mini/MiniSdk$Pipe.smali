.class final Lcom/orbotix/unity/mini/MiniSdk$Pipe;
.super Ljava/lang/Object;
.source "MiniSdk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/MiniSdk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pipe"
.end annotation


# instance fields
.field final address:Ljava/lang/String;

.field volatile closed:Z

.field final deviceConnection:Ljava/lang/Object;

.field final in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

.field volatile isOnline:Z

.field final online:Ljava/util/concurrent/CountDownLatch;

.field final out:Lcom/orbotix/unity/mini/MiniSdk$PipeOut;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 483
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 477
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->online:Ljava/util/concurrent/CountDownLatch;

    .line 480
    new-instance v0, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    invoke-direct {v0, p0}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;-><init>(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    .line 481
    new-instance v0, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;

    invoke-direct {v0, p0}, Lcom/orbotix/unity/mini/MiniSdk$PipeOut;-><init>(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->out:Lcom/orbotix/unity/mini/MiniSdk$PipeOut;

    .line 484
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->deviceConnection:Ljava/lang/Object;

    .line 485
    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->address:Ljava/lang/String;

    .line 486
    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .prologue
    .line 490
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->closed:Z

    if-eqz v0, :cond_1

    .line 501
    :cond_0
    :goto_0
    return-void

    .line 493
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->closed:Z

    .line 494
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->close()V

    .line 495
    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$700()Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    move-result-object v0

    if-ne v0, p0, :cond_2

    .line 496
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniSdk;->access$702(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 498
    :cond_2
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->isOnline:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$800()Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 499
    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$800()Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v2, v3}, Lcom/orbotix/unity/mini/MiniLink;->disconnectLater(J)V

    goto :goto_0
.end method

.method onCommand(IIII[B)V
    .locals 6

    .prologue
    .line 527
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->closed:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$800()Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    if-nez v0, :cond_1

    .line 532
    :cond_0
    :goto_0
    return-void

    .line 530
    :cond_1
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    .line 531
    :goto_1
    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$800()Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    int-to-byte v2, p2

    int-to-byte v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/orbotix/unity/mini/MiniLink;->sendGameCommand(IBBI[B)V

    goto :goto_0

    .line 530
    :cond_2
    const/4 v1, 0x0

    goto :goto_1
.end method

.method onDropped()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 505
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->closed:Z

    if-eqz v0, :cond_1

    .line 523
    :cond_0
    :goto_0
    return-void

    .line 508
    :cond_1
    iput-boolean v1, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->closed:Z

    .line 509
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->in:Lcom/orbotix/unity/mini/MiniSdk$PipeIn;

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniSdk$PipeIn;->close()V

    .line 510
    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$700()Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    move-result-object v0

    if-ne v0, p0, :cond_2

    .line 511
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniSdk;->access$702(Lcom/orbotix/unity/mini/MiniSdk$Pipe;)Lcom/orbotix/unity/mini/MiniSdk$Pipe;

    .line 513
    :cond_2
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->isOnline:Z

    if-eqz v0, :cond_0

    .line 516
    const-string v0, "Mini dropped; telling the SDK"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 519
    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$Pipe;->deviceConnection:Ljava/lang/Object;

    const-string v1, "responseHandler"

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniSdk;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 520
    :catch_0
    move-exception v0

    .line 521
    const-string v1, "could not tell the SDK the Mini dropped"

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method
