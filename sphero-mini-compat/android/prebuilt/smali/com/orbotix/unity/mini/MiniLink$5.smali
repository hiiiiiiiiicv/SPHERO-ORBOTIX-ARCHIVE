.class Lcom/orbotix/unity/mini/MiniLink$5;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->sleepAndDisconnect()V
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
    .line 145
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$5;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 148
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$5;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$200(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 159
    :goto_0
    return-void

    .line 151
    :cond_0
    const-string v0, "sleep: sending sleep sequence to Mini"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$5;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const/16 v1, 0x13

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/orbotix/unity/mini/MiniLink;->sendMini(II[BLjava/lang/String;)V

    .line 153
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$5;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$5$1;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/MiniLink$5$1;-><init>(Lcom/orbotix/unity/mini/MiniLink$5;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method
