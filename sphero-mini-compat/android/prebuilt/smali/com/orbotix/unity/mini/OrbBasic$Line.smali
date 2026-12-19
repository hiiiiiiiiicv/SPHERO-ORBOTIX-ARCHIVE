.class final Lcom/orbotix/unity/mini/OrbBasic$Line;
.super Ljava/lang/Object;
.source "OrbBasic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/OrbBasic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Line"
.end annotation


# instance fields
.field final number:I

.field final tokens:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    .line 32
    iput-object p2, p0, Lcom/orbotix/unity/mini/OrbBasic$Line;->tokens:Ljava/util/List;

    .line 33
    return-void
.end method
