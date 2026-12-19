.class Lcom/orbotix/unity/mini/MiniLink$17;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->armTimeout(JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/MiniLink;

.field final synthetic val$isTimeout:Z

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 687
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$17;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iput p2, p0, Lcom/orbotix/unity/mini/MiniLink$17;->val$token:I

    iput-boolean p3, p0, Lcom/orbotix/unity/mini/MiniLink$17;->val$isTimeout:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 690
    iget v0, p0, Lcom/orbotix/unity/mini/MiniLink$17;->val$token:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLink$17;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLink;->access$2200(Lcom/orbotix/unity/mini/MiniLink;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$17;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$2300(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/MiniLink$Op;

    move-result-object v0

    if-nez v0, :cond_1

    .line 698
    :cond_0
    :goto_0
    return-void

    .line 693
    :cond_1
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MiniLink$17;->val$isTimeout:Z

    if-eqz v0, :cond_2

    .line 694
    const-string v0, "Bluetooth operation timed out; continuing"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 696
    :cond_2
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$17;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$2302(Lcom/orbotix/unity/mini/MiniLink;Lcom/orbotix/unity/mini/MiniLink$Op;)Lcom/orbotix/unity/mini/MiniLink$Op;

    .line 697
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$17;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$2400(Lcom/orbotix/unity/mini/MiniLink;)V

    goto :goto_0
.end method
