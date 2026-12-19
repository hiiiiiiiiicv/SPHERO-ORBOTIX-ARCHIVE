.class final Lcom/orbotix/unity/mini/MiniLink$Op;
.super Ljava/lang/Object;
.source "MiniLink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/orbotix/unity/mini/MiniLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Op"
.end annotation


# static fields
.field static final DELAY:I = 0x3

.field static final NOTIFY:I = 0x2

.field static final RUN:I = 0x4

.field static final WRITE:I = 0x1


# instance fields
.field bytes:[B

.field characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field delayMs:J

.field kind:I

.field runnable:Ljava/lang/Runnable;

.field tag:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 714
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static delay(J)Lcom/orbotix/unity/mini/MiniLink$Op;
    .locals 2

    .prologue
    .line 744
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$Op;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MiniLink$Op;-><init>()V

    .line 745
    const/4 v1, 0x3

    iput v1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->kind:I

    .line 746
    iput-wide p0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->delayMs:J

    .line 747
    return-object v0
.end method

.method static notify(Landroid/bluetooth/BluetoothGattCharacteristic;)Lcom/orbotix/unity/mini/MiniLink$Op;
    .locals 2

    .prologue
    .line 737
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$Op;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MiniLink$Op;-><init>()V

    .line 738
    const/4 v1, 0x2

    iput v1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->kind:I

    .line 739
    iput-object p0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 740
    return-object v0
.end method

.method static run(Ljava/lang/Runnable;)Lcom/orbotix/unity/mini/MiniLink$Op;
    .locals 2

    .prologue
    .line 751
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$Op;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MiniLink$Op;-><init>()V

    .line 752
    const/4 v1, 0x4

    iput v1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->kind:I

    .line 753
    iput-object p0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->runnable:Ljava/lang/Runnable;

    .line 754
    return-object v0
.end method

.method static write(Landroid/bluetooth/BluetoothGattCharacteristic;[BLjava/lang/String;)Lcom/orbotix/unity/mini/MiniLink$Op;
    .locals 2

    .prologue
    .line 728
    new-instance v0, Lcom/orbotix/unity/mini/MiniLink$Op;

    invoke-direct {v0}, Lcom/orbotix/unity/mini/MiniLink$Op;-><init>()V

    .line 729
    const/4 v1, 0x1

    iput v1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->kind:I

    .line 730
    iput-object p0, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 731
    iput-object p1, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->bytes:[B

    .line 732
    iput-object p2, v0, Lcom/orbotix/unity/mini/MiniLink$Op;->tag:Ljava/lang/String;

    .line 733
    return-object v0
.end method
