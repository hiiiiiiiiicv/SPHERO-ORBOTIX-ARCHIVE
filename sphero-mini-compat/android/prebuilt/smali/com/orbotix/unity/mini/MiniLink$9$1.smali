.class Lcom/orbotix/unity/mini/MiniLink$9$1;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink$9;->onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/orbotix/unity/mini/MiniLink$9;

.field final synthetic val$device:Landroid/bluetooth/BluetoothDevice;

.field final synthetic val$rssi:I

.field final synthetic val$scanRecord:[B


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink$9;Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 257
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->this$1:Lcom/orbotix/unity/mini/MiniLink$9;

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->val$device:Landroid/bluetooth/BluetoothDevice;

    iput p3, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->val$rssi:I

    iput-object p4, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->val$scanRecord:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 260
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->this$1:Lcom/orbotix/unity/mini/MiniLink$9;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$9;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->val$device:Landroid/bluetooth/BluetoothDevice;

    iget v2, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->val$rssi:I

    iget-object v3, p0, Lcom/orbotix/unity/mini/MiniLink$9$1;->val$scanRecord:[B

    invoke-static {v0, v1, v2, v3}, Lcom/orbotix/unity/mini/MiniLink;->access$1300(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothDevice;I[B)V

    .line 261
    return-void
.end method
