.class Lcom/orbotix/unity/mini/MiniSdk$2;
.super Ljava/lang/Object;
.source "MiniSdk.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniSdk;->startScan(Ljava/lang/Object;Landroid/bluetooth/BluetoothAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$provider:Ljava/lang/Object;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 172
    iput p1, p0, Lcom/orbotix/unity/mini/MiniSdk$2;->val$token:I

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniSdk$2;->val$provider:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 175
    iget v0, p0, Lcom/orbotix/unity/mini/MiniSdk$2;->val$token:I

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$200()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/orbotix/unity/mini/MiniSdk;->access$300()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniSdk$2;->val$provider:Ljava/lang/Object;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniSdk;->access$500(Ljava/lang/Object;)V

    .line 178
    :cond_0
    return-void
.end method
