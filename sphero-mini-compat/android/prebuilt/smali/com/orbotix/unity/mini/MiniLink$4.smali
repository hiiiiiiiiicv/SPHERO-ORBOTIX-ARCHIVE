.class Lcom/orbotix/unity/mini/MiniLink$4;
.super Ljava/lang/Object;
.source "MiniLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/MiniLink;->disconnect()V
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
    .line 134
    iput-object p1, p0, Lcom/orbotix/unity/mini/MiniLink$4;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 137
    const-string v0, "disconnect requested by game"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/orbotix/unity/mini/MiniLink$4;->this$0:Lcom/orbotix/unity/mini/MiniLink;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/orbotix/unity/mini/MiniLink;->access$500(Lcom/orbotix/unity/mini/MiniLink;Z)V

    .line 139
    return-void
.end method
