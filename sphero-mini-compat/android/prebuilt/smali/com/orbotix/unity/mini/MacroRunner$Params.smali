.class final Lcom/orbotix/unity/mini/MacroRunner$Params;
.super Ljava/lang/Object;
.source "MacroRunner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/MacroRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Params"
.end annotation


# instance fields
.field volatile loopCount:I

.field volatile sd1:I

.field volatile sd2:I

.field volatile spd1:I

.field volatile spd2:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput v0, p0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    .line 21
    iput v0, p0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd2:I

    .line 22
    iput v0, p0, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd1:I

    .line 23
    iput v0, p0, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd2:I

    .line 24
    iput v0, p0, Lcom/orbotix/unity/mini/MacroRunner$Params;->loopCount:I

    return-void
.end method
