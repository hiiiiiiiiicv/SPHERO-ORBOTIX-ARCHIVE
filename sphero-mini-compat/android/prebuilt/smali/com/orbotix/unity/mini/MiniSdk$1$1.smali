.class Lcom/orbotix/unity/mini/MiniSdk$1$1;
.super Ljava/lang/Object;
.source "MiniSdk.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniSdk$1;->onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/MiniSdk$1;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniSdk$1;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 134
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniSdk$1$1;->this$0:Lcom/orbotix/unity/mini/MiniSdk$1;

    iput p2, p0, Lcom/orbotix/unity/mini/MiniSdk$1$1;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 137
    iget v0, p0, Lcom/orbotix/unity/mini/MiniSdk$1$1;->val$token:I

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$200()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$300()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$400()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$400()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniSdk;->access$500(Ljava/lang/Object;)V

    .line 140
    :cond_0
    return-void
.end method
