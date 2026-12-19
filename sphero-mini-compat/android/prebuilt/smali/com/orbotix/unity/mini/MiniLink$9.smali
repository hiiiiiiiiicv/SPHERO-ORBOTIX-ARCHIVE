.class Lcom/orbotix/unity/mini/MiniLink$9;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/MiniLink;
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
    .line 254
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$9;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 2

    .prologue
    .line 257
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$9;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$9$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/orbotix/unity/mini/MiniLink$9$1;-><init>(Lcom/orbotix/unity/mini/MiniLink$9;Landroid/bluetooth/BluetoothDevice;I[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 263
    return-void
.end method
