.class Lcom/orbotix/unity/mini/MiniLink$12$3;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink$12;->onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/orbotix/unity/mini/MiniLink$12;

.field final synthetic val$status:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink$12;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 414
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$12$3;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iput p2, p0, Lcom/orbotix/unity/mini/MiniLink$12$3;->val$status:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 417
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12$3;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget v1, p0, Lcom/orbotix/unity/mini/MiniLink$12$3;->val$status:I

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1700(Lcom/orbotix/unity/mini/MiniLink;I)V

    .line 418
    return-void
.end method
