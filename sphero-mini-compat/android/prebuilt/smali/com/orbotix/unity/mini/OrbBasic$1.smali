.class Lcom/orbotix/unity/mini/OrbBasic$1;
.super Ljava/lang/Object;
.source "OrbBasic.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/orbotix/unity/mini/OrbBasic;->load(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/orbotix/unity/mini/OrbBasic$Line;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/orbotix/unity/mini/OrbBasic;


# direct methods
.method constructor <init>(Lcom/orbotix/unity/mini/OrbBasic;)V
    .locals 0

    .prologue
    .line 160
    iput-object p1, p0, Lcom/orbotix/unity/mini/OrbBasic$1;->this$0:Lcom/orbotix/unity/mini/OrbBasic;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/orbotix/unity/mini/OrbBasic$Line;Lcom/orbotix/unity/mini/OrbBasic$Line;)I
    .locals 2

    .prologue
    .line 163
    iget v0, p1, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    iget v1, p2, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    if-ge v0, v1, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    iget v0, p1, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    iget v1, p2, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 160
    check-cast p1, Lcom/orbotix/unity/mini/OrbBasic$Line;

    check-cast p2, Lcom/orbotix/unity/mini/OrbBasic$Line;

    invoke-virtual {p0, p1, p2}, Lcom/orbotix/unity/mini/OrbBasic$1;->compare(Lcom/orbotix/unity/mini/OrbBasic$Line;Lcom/orbotix/unity/mini/OrbBasic$Line;)I

    move-result v0

    return v0
.end method
