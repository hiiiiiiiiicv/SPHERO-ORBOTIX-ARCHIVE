.class Lcom/orbotix/unity/mini/MiniLog$2;
.super Ljava/lang/Object;
.source "MiniLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLog;->status(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 119
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLog$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/orbotix/unity/mini/MiniLog$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 123
    :try_start_0
    invoke-static {}, Lcom/orbotix/unity/mini/MiniLog;->access$000()Landroid/widget/Toast;

    move-result-object v0

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLog$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLog$2;->val$msg:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->access$002(Landroid/widget/Toast;)Landroid/widget/Toast;

    .line 128
    :goto_0
    invoke-static {}, Lcom/orbotix/unity/mini/MiniLog;->access$000()Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 131
    :goto_1
    return-void

    .line 126
    :cond_0
    invoke-static {}, Lcom/orbotix/unity/mini/MiniLog;->access$000()Landroid/widget/Toast;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MiniLog$2;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 129
    :catch_0
    move-exception v0

    goto :goto_1
.end method
