.class Lcom/orbotix/unity/mini/MiniLink$10;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->beginConnect(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/MiniLink;

.field final synthetic val$attempt:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 360
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$10;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iput p2, p0, Lcom/orbotix/unity/mini/MiniLink$10;->val$attempt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 363
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink$10;->val$attempt:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$10;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1400(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$10;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$200(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 364
    const-string v0, "connection timed out"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 365
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$10;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const-string v1, "connection timed out"

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1100(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)V

    .line 367
    :cond_0
    return-void
.end method
