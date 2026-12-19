.class final Lcom/orbotix/unity/mini/V2Packet$Incoming;
.super Ljava/lang/Object;
.source "V2Packet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/V2Packet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Incoming"
.end annotation


# instance fields
.field final cid:I

.field final did:I

.field final error:I

.field final flags:I

.field final payload:[B

.field final seq:I


# direct methods
.method constructor <init>(IIIII[B)V
    .locals 0

    .prologue
    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput p1, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->flags:I

    .line 81
    iput p2, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->did:I

    .line 82
    iput p3, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->cid:I

    .line 83
    iput p4, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->seq:I

    .line 84
    iput p5, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->error:I

    .line 85
    iput-object p6, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->payload:[B

    .line 86
    return-void
.end method


# virtual methods
.method isResponse()Z
    .locals 1

    .prologue
    .line 89
    iget v0, p0, Lcom/orbotix/unity/mini/V2Packet$Incoming;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
