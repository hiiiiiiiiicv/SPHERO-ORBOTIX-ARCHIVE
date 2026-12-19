.class Lcom/orbotix/unity/mini/MiniLink$6;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->sendGameCommand(IBBI[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/MiniLink;

.field final synthetic val$cid:B

.field final synthetic val$data:[B

.field final synthetic val$did:B

.field final synthetic val$flags:I

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink;IBBI[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 168
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$6;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    iput p2, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$flags:I

    iput-byte p3, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$did:B

    iput-byte p4, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$cid:B

    iput p5, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$seq:I

    iput-object p6, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 171
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$6;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLink;->access$000(Lcom/orbotix/unity/mini/MiniLink;)Lcom/orbotix/unity/mini/VirtualSphero;

    move-result-object v0

    iget v1, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$flags:I

    iget-byte v2, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$did:B

    and-int/lit16 v2, v2, 0xff

    iget-byte v3, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$cid:B

    and-int/lit16 v3, v3, 0xff

    iget v4, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$seq:I

    and-int/lit16 v4, v4, 0xff

    iget-object v5, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$data:[B

    if-nez v5, :cond_0

    const/4 v5, 0x0

    new-array v5, v5, [B

    :goto_0
    invoke-virtual/range {v0 .. v5}, Lcom/orbotix/unity/mini/VirtualSphero;->handleGameCommand(IIII[B)V

    .line 172
    return-void

    .line 171
    :cond_0
    iget-object v5, p0, Lcom/orbotix/unity/mini/MiniLink$6;->val$data:[B

    goto :goto_0
.end method
