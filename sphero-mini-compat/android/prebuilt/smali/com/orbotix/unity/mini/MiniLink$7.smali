.class Lcom/orbotix/unity/mini/MiniLink$7;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->connectTo(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/MiniLink;

.field final synthetic val$address:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 181
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    iput-object p3, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 184
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniLink;->access$102(Lcom/orbotix/unity/mini/MiniLink;Z)Z

    .line 185
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$200(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 186
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$400(Lcom/orbotix/unity/mini/MiniLink;)V

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$700(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 189
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$800(Lcom/orbotix/unity/mini/MiniLink;)V

    .line 191
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniLink;->access$202(Lcom/orbotix/unity/mini/MiniLink;I)I

    .line 192
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$900(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-nez v0, :cond_2

    .line 193
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$902(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/BluetoothAdapter;

    .line 195
    :cond_2
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$900(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$900(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 196
    :cond_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1002(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)Ljava/lang/String;

    .line 197
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const-string v1, "Bluetooth is off"

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1100(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)V

    .line 212
    :goto_0
    return-void

    .line 202
    :cond_4
    :try_start_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$900(Lcom/orbotix/unity/mini/MiniLink;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 209
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniLink;->access$1002(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)Ljava/lang/String;

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connecting straight to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 211
    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$name:Ljava/lang/String;

    if-nez v0, :cond_5

    const-string v0, "Sphero Mini"

    :goto_1
    invoke-static {v2, v1, v0}, Lcom/orbotix/unity/mini/MiniLink;->access$1200(Lcom/orbotix/unity/mini/MiniLink;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    goto :goto_0

    .line 203
    :catch_0
    move-exception v0

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad Mini address "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 205
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$address:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1002(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)Ljava/lang/String;

    .line 206
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const-string v1, "bad address"

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$1100(Lcom/orbotix/unity/mini/MiniLink;Ljava/lang/String;)V

    goto :goto_0

    .line 211
    :cond_5
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$7;->val$name:Ljava/lang/String;

    goto :goto_1
.end method
