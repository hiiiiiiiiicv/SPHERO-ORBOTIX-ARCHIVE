.class Lcom/orbotix/unity/mini/MiniLink$12$1;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink$12;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/orbotix/unity/mini/MiniLink$12;

.field final synthetic val$g:Landroid/bluetooth/BluetoothGatt;

.field final synthetic val$newState:I

.field final synthetic val$status:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink$12;Landroid/bluetooth/BluetoothGatt;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 394
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->val$g:Landroid/bluetooth/BluetoothGatt;

    iput p3, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->val$status:I

    iput p4, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->val$newState:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 397
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->this$1:Lcom/orbotix/unity/mini/MiniLink$12;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$12;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->val$g:Landroid/bluetooth/BluetoothGatt;

    iget v2, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->val$status:I

    iget v3, p0, Lcom/orbotix/unity/mini/MiniLink$12$1;->val$newState:I

    invoke-static {v0, v1, v2, v3}, Lcom/orbotix/unity/mini/MiniLink;->access$1500(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothGatt;II)V

    .line 398
    return-void
.end method
