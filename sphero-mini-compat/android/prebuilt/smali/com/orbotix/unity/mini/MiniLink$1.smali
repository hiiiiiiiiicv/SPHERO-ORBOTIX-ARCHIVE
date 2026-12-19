.class Lcom/orbotix/unity/mini/MiniLink$1;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Lcom/orbotix/unity/mini/V2Packet$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;-><init>(Landroid/content/Context;Lcom/orbotix/unity/mini/GameSink;)V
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
    .line 82
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$1;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPacket(Lcom/orbotix/unity/mini/V2Packet$Incoming;)V
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$1;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$000(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/VirtualSphero;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/orbotix/unity/mini/VirtualSphero;->onMiniPacket(Lcom/orbotix/unity/mini/V2Packet$Incoming;)V

    .line 86
    return-void
.end method
