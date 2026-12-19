.class Lcom/orbotix/unity/mini/MiniLink$15;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->scheduleKeepAlive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/MiniLink;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink;)V
    .locals 0

    .prologue
    .line 543
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$15;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 546
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$15;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$200(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 553
    :goto_0
    return-void

    .line 549
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink$15;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v2}, Lcom/orbotix/unity/mini/MiniLink;->access$2000(Lcom/orbotix/unity/mini/MiniLink;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xdac

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 550
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$15;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$000(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/VirtualSphero;

    move-result-object v0

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->keepAlive()V

    .line 552
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$15;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$2100(Lcom/orbotix/unity/mini/MiniLink;)V

    goto :goto_0
.end method
