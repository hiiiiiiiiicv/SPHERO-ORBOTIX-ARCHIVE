.class final Lcom/orbotix/unity/mini/OrbBasic$Jump;
.super Ljava/lang/RuntimeException;
.source "OrbBasic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/OrbBasic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Jump"
.end annotation


# instance fields
.field final index:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 47
    iput p1, p0, Lcom/orbotix/unity/mini/OrbBasic$Jump;->index:I

    .line 48
    return-void
.end method


# virtual methods
.method public declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
    .locals 0

    .prologue
    .line 52
    monitor-enter p0

    monitor-exit p0

    return-object p0
.end method
