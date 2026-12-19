.class Lcom/orbotix/unity/mini/VirtualSphero$1;
.super Ljava/lang/Object;
.source "VirtualSphero.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/VirtualSphero;->core(I[B)Lcom/orbotix/unity/mini/VirtualSphero$Reply;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/VirtualSphero;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/VirtualSphero;)V
    .locals 0

    .prologue
    .line 220
    iput-object p1, p0, Lcom/orbotix/unity/mini/VirtualSphero$1;->this$0:Lcom/orbotix/unity/mini/VirtualSphero;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 223
    iget-object v0, p0, Lcom/orbotix/unity/mini/VirtualSphero$1;->this$0:Lcom/orbotix/unity/mini/VirtualSphero;

    invoke-static {v0}, Lcom/orbotix/unity/mini/VirtualSphero;->access$000(Lcom/orbotix/unity/mini/VirtualSphero;)Lcom/orbotix/unity/mini/MiniLink;

    move-result-object v0

    invoke-virtual {v0}, Lcom/orbotix/unity/mini/MiniLink;->sleepAndDisconnect()V

    .line 224
    return-void
.end method
