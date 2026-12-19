.class Lcom/orbotix/unity/mini/MiniLink$3;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->stopScan()V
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
    .line 115
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$3;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 118
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$3;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniLink;->access$102(Lcom/orbotix/unity/mini/MiniLink;Z)Z

    .line 119
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$3;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$200(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 120
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$3;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$400(Lcom/orbotix/unity/mini/MiniLink;)V

    .line 121
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$3;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0, v2}, Lcom/orbotix/unity/mini/MiniLink;->access$202(Lcom/orbotix/unity/mini/MiniLink;I)I

    .line 123
    :cond_0
    return-void
.end method
