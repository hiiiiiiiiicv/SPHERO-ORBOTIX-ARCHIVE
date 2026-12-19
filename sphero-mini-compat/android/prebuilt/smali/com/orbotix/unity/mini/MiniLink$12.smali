.class Lcom/orbotix/unity/mini/MiniLink$12;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "MiniLink.java"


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
    .line 391
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 3

    .prologue
    .line 434
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    .line 435
    if-nez v0, :cond_0

    .line 445
    :goto_0
    return-void

    .line 438
    :cond_0
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 439
    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/orbotix/unity/mini/MiniLink$12$5;

    invoke-direct {v2, p0, v0}, Lcom/orbotix/unity/mini/MiniLink$12$5;-><init>(Lcom/orbotix/unity/mini/MiniLink$12;[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 2

    .prologue
    .line 414
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$12$3;

    invoke-direct {v1, p0, p3}, Lcom/orbotix/unity/mini/MiniLink$12$3;-><init>(Lcom/orbotix/unity/mini/MiniLink$12;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 420
    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 2

    .prologue
    .line 394
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$12$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/orbotix/unity/mini/MiniLink$12$1;-><init>(Lcom/orbotix/unity/mini/MiniLink$12;Landroid/bluetooth/BluetoothGatt;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 400
    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 2

    .prologue
    .line 424
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$12$4;

    invoke-direct {v1, p0, p3}, Lcom/orbotix/unity/mini/MiniLink$12$4;-><init>(Lcom/orbotix/unity/mini/MiniLink$12;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 430
    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 2

    .prologue
    .line 404
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$600(Lcom/orbotix/unity/mini/MiniLink;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/orbotix/unity/mini/MiniLink$12$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/orbotix/unity/mini/MiniLink$12$2;-><init>(Lcom/orbotix/unity/mini/MiniLink$12;Landroid/bluetooth/BluetoothGatt;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 410
    return-void
.end method
