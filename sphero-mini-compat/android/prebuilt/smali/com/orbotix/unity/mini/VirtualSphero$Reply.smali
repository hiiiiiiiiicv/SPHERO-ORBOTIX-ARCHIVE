.class final Lcom/orbotix/unity/mini/VirtualSphero$Reply;
.super Ljava/lang/Object;
.source "VirtualSphero.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/VirtualSphero;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reply"
.end annotation


# instance fields
.field final code:I

.field final data:[B


# direct methods
.method constructor <init>(I[B)V
    .locals 0

    .prologue
    .line 985
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 986
    iput p1, p0, Lcom/orbotix/unity/mini/VirtualSphero$Reply;->code:I

    .line 987
    iput-object p2, p0, Lcom/orbotix/unity/mini/VirtualSphero$Reply;->data:[B

    .line 988
    return-void
.end method
