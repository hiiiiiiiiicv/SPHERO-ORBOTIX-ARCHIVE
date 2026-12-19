.class Lcom/orbotix/unity/mini/MiniLink$14;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->onServices(Landroid/bluetooth/BluetoothGatt;I)V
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
    .line 508
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$14;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 511
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$14;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$1900(Lcom/orbotix/unity/mini/MiniLink;)V

    .line 512
    return-void
.end method
