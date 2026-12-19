.class Lcom/orbotix/unity/mini/MiniLink$5$1;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/orbotix/unity/mini/MiniLink$5;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/MiniLink$5;)V
    .locals 0

    .prologue
    .line 153
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$5$1;->this$1:Lcom/orbotix/unity/mini/MiniLink$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 156
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$5$1;->this$1:Lcom/orbotix/unity/mini/MiniLink$5;

    iget-object v0, v0, Lcom/orbotix/unity/mini/MiniLink$5;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$500(Lcom/orbotix/unity/mini/MiniLink;Z)V

    .line 157
    return-void
.end method
