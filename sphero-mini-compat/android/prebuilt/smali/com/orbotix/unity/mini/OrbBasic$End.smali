.class final Lcom/orbotix/unity/mini/OrbBasic$End;
.super Ljava/lang/RuntimeException;
.source "OrbBasic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/OrbBasic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "End"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/orbotix/unity/mini/OrbBasic$1;)V
    .locals 0

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic$End;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
    .locals 0

    .prologue
    .line 59
    monitor-enter p0

    monitor-exit p0

    return-object p0
.end method
