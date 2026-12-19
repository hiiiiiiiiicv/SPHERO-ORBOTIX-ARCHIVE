.class Lcom/orbotix/unity/mini/MiniLink$12$2;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink$12;->onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/orbotix/unity/mini/MiniLink$12;

.field final synthetic val$g:Landroid/bluetooth/BluetoothGatt;

.field final synthetic val$status:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink$12;Landroid/bluetooth/BluetoothGatt;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 404
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$12$2;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLink$12$2;->val$g:Landroid/bluetooth/BluetoothGatt;

    iput p3, p0, Lcom/orbotix/unity/mini/MiniLink$12$2;->val$status:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 407
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12$2;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$12$2;->val$g:Landroid/bluetooth/BluetoothGatt;

    iget v2, p0, Lcom/orbotix/unity/mini/MiniLink$12$2;->val$status:I

    invoke-static {v0, v1, v2}, Lcom/orbotix/unity/mini/MiniLink;->access$1600(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothGatt;I)V

    .line 408
    return-void
.end method
