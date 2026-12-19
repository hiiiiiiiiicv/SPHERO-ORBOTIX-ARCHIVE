.class final Lcom/orbotix/unity/mini/OrbBasic$ForLoop;
.super Ljava/lang/Object;
.source "OrbBasic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/OrbBasic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ForLoop"
.end annotation


# instance fields
.field final bodyIndex:I

.field final limit:I

.field final step:I

.field final var:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .prologue
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput p1, p0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->var:I

    .line 71
    iput p2, p0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->limit:I

    .line 72
    iput p3, p0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->step:I

    .line 73
    iput p4, p0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->bodyIndex:I

    .line 74
    return-void
.end method
