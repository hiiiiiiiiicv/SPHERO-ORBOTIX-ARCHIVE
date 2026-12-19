.class Lcom/orbotix/unity/mini/MiniLink$12$5;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink$12;->onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/orbotix/unity/mini/MiniLink$12;

.field final synthetic val$copy:[B


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink$12;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 439
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$12$5;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLink$12$5;->val$copy:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 442
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12$5;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$1800(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/V2Packet$Parser;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$12$5;->val$copy:[B

    invoke-virtual {v0, v1}, Lcom/orbotix/unity/mini/V2Packet$Parser;->push([B)V

    .line 443
    return-void
.end method
