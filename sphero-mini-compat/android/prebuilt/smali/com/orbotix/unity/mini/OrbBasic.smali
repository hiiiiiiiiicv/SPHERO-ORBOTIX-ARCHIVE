.class final Lcom/orbotix/unity/mini/OrbBasic;
.super Ljava/lang/Object;
.source "OrbBasic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/orbotix/unity/mini/OrbBasic$Line;,
        Lcom/orbotix/unity/mini/OrbBasic$Jump;,
        Lcom/orbotix/unity/mini/OrbBasic$End;,
        Lcom/orbotix/unity/mini/OrbBasic$BasicError;,
        Lcom/orbotix/unity/mini/OrbBasic$ForLoop;
    }
.end annotation


# static fields
.field private static final LEDC_COLOURS:[[I


# instance fields
.field private basflg:I

.field private curIndex:I

.field private final data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private dataPos:I

.field private final forStack:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque",
            "<",
            "Lcom/orbotix/unity/mini/OrbBasic$ForLoop;",
            ">;"
        }
    .end annotation
.end field

.field private final gosubStack:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final host:Lcom/orbotix/unity/mini/TrickHost;

.field private final indexOfLine:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/orbotix/unity/mini/OrbBasic$Line;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private p:I

.field private final random:Ljava/util/Random;

.field private startLine:I

.field private volatile stopped:Z

.field private thread:Ljava/lang/Thread;

.field private final timers:[J

.field private tk:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final vars:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x3

    .line 77
    const/16 v0, 0x8

    new-array v0, v0, [[I

    const/4 v1, 0x0

    new-array v2, v3, [I

    fill-array-data v2, :array_0

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-array v2, v3, [I

    fill-array-data v2, :array_1

    aput-object v2, v0, v1

    const/4 v1, 0x2

    new-array v2, v3, [I

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    new-array v1, v3, [I

    fill-array-data v1, :array_3

    aput-object v1, v0, v3

    const/4 v1, 0x4

    new-array v2, v3, [I

    fill-array-data v2, :array_4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [I

    fill-array-data v2, :array_7

    aput-object v2, v0, v1

    sput-object v0, Lcom/orbotix/unity/mini/OrbBasic;->LEDC_COLOURS:[[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0xff
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0xff
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0xff
    .end array-data

    :array_4
    .array-data 4
        0xff
        0x80
        0x0
    .end array-data

    :array_5
    .array-data 4
        0xff
        0x0
        0xff
    .end array-data

    :array_6
    .array-data 4
        0xff
        0xff
        0xff
    .end array-data

    :array_7
    .array-data 4
        0xff
        0xff
        0x0
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;ILcom/orbotix/unity/mini/TrickHost;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    .line 85
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->data:Ljava/util/List;

    .line 87
    const/16 v0, 0x1a

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    .line 88
    const/4 v0, 0x3

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->timers:[J

    .line 89
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->gosubStack:Ljava/util/Deque;

    .line 90
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    .line 91
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->random:Ljava/util/Random;

    .line 104
    iput-object p3, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    .line 105
    iput-object p4, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    .line 106
    iput p2, p0, Lcom/orbotix/unity/mini/OrbBasic;->startLine:I

    .line 107
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/OrbBasic;->load(Ljava/lang/String;)V

    .line 108
    return-void
.end method

.method private additive()I
    .locals 3

    .prologue
    .line 630
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->term()I

    move-result v0

    move v1, v0

    .line 631
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 632
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 633
    const-string v2, "+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 634
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 635
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->term()I

    move-result v0

    add-int/2addr v0, v1

    :goto_1
    move v1, v0

    .line 642
    goto :goto_0

    .line 636
    :cond_0
    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 637
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 638
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->term()I

    move-result v0

    sub-int v0, v1, v0

    goto :goto_1

    .line 643
    :cond_1
    return v1
.end method

.method private andExpr()I
    .locals 3

    .prologue
    .line 602
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->compare()I

    move-result v0

    move v1, v0

    .line 603
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "and"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 604
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 605
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->compare()I

    move-result v0

    .line 606
    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_1
    move v1, v0

    .line 607
    goto :goto_0

    .line 606
    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    .line 608
    :cond_1
    return v1
.end method

.method private assignment()V
    .locals 4

    .prologue
    .line 435
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->take()Ljava/lang/String;

    move-result-object v0

    .line 436
    const-string v1, "="

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/OrbBasic;->expect(Ljava/lang/String;)V

    .line 437
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    .line 438
    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->isVar(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 439
    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x61

    aput v1, v2, v0

    .line 443
    :goto_0
    return-void

    .line 441
    :cond_0
    invoke-direct {p0, v0, v1}, Lcom/orbotix/unity/mini/OrbBasic;->writeSystem(Ljava/lang/String;I)V

    goto :goto_0
.end method

.method private branch()V
    .locals 3

    .prologue
    .line 475
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->isNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 476
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$Jump;

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->lineIndex(I)I

    move-result v0

    invoke-direct {v1, v0}, Lcom/orbotix/unity/mini/OrbBasic$Jump;-><init>(I)V

    throw v1

    .line 478
    :cond_0
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->statement()V

    .line 479
    return-void
.end method

.method private static clamp(I)I
    .locals 1

    .prologue
    const/16 v0, 0xff

    .line 830
    if-gez p0, :cond_1

    const/4 p0, 0x0

    :cond_0
    :goto_0
    return p0

    :cond_1
    if-le p0, v0, :cond_0

    move p0, v0

    goto :goto_0
.end method

.method private comma()V
    .locals 1

    .prologue
    .line 818
    const-string v0, ","

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->expect(Ljava/lang/String;)V

    .line 819
    return-void
.end method

.method private compare()I
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 612
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    move v1, v0

    .line 613
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_1

    .line 614
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 616
    const/4 v4, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    :cond_0
    move v0, v4

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 626
    :cond_1
    return v1

    .line 616
    :sswitch_0
    const-string v5, "="

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_1
    const-string v5, "<>"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_2
    const-string v5, "<"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string v5, ">"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_4
    const-string v5, "<="

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_5
    const-string v5, ">="

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    .line 617
    :pswitch_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    if-ne v1, v0, :cond_2

    move v0, v2

    :goto_2
    move v1, v0

    .line 625
    goto :goto_0

    :cond_2
    move v0, v3

    .line 617
    goto :goto_2

    .line 618
    :pswitch_1
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    if-eq v1, v0, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v3

    goto :goto_2

    .line 619
    :pswitch_2
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    if-ge v1, v0, :cond_4

    move v0, v2

    goto :goto_2

    :cond_4
    move v0, v3

    goto :goto_2

    .line 620
    :pswitch_3
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    if-le v1, v0, :cond_5

    move v0, v2

    goto :goto_2

    :cond_5
    move v0, v3

    goto :goto_2

    .line 621
    :pswitch_4
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    if-gt v1, v0, :cond_6

    move v0, v2

    goto :goto_2

    :cond_6
    move v0, v3

    goto :goto_2

    .line 622
    :pswitch_5
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->additive()I

    move-result v0

    if-lt v1, v0, :cond_7

    move v0, v2

    goto :goto_2

    :cond_7
    move v0, v3

    goto :goto_2

    .line 616
    nop

    :sswitch_data_0
    .sparse-switch
        0x3c -> :sswitch_2
        0x3d -> :sswitch_0
        0x3e -> :sswitch_3
        0x781 -> :sswitch_4
        0x782 -> :sswitch_1
        0x7bf -> :sswitch_5
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method private execLine(Lcom/orbotix/unity/mini/OrbBasic$Line;)V
    .locals 4

    .prologue
    .line 289
    iget-object v0, p1, Lcom/orbotix/unity/mini/OrbBasic$Line;->tokens:Ljava/util/List;

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    .line 290
    const/4 v0, 0x0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 291
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 302
    :cond_0
    return-void

    .line 294
    :cond_1
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->statement()V

    .line 295
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 296
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 297
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->statement()V

    goto :goto_0

    .line 299
    :cond_2
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "else"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 300
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "syntax error near \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private expect(Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 811
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->take()Ljava/lang/String;

    move-result-object v0

    .line 812
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 813
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expected \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' but found \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 815
    :cond_0
    return-void
.end method

.method private expr()I
    .locals 3

    .prologue
    .line 592
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->andExpr()I

    move-result v0

    move v1, v0

    .line 593
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "or"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 594
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 595
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->andExpr()I

    move-result v0

    .line 596
    if-nez v1, :cond_0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_1
    move v1, v0

    .line 597
    goto :goto_0

    .line 596
    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    .line 598
    :cond_2
    return v1
.end method

.method private forStatement()V
    .locals 6

    .prologue
    .line 512
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->take()Ljava/lang/String;

    move-result-object v2

    .line 513
    invoke-static {v2}, Lcom/orbotix/unity/mini/OrbBasic;->isVar(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 514
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "bad for variable"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 516
    :cond_0
    const-string v0, "="

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->expect(Ljava/lang/String;)V

    .line 517
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v3

    .line 518
    const-string v0, "to"

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->expect(Ljava/lang/String;)V

    .line 519
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v4

    .line 520
    const/4 v1, 0x1

    .line 521
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v5, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_1

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v5, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v5, "step"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 522
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 523
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    move v1, v0

    .line 525
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v2, v0, -0x61

    .line 526
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    aput v3, v0, v2

    .line 528
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 529
    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 530
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;

    iget v0, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->var:I

    if-ne v0, v2, :cond_2

    .line 531
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 534
    :cond_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    new-instance v3, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;

    iget v5, p0, Lcom/orbotix/unity/mini/OrbBasic;->curIndex:I

    add-int/lit8 v5, v5, 0x1

    invoke-direct {v3, v2, v4, v1, v5}, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;-><init>(IIII)V

    invoke-interface {v0, v3}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 535
    return-void
.end method

.method private gosub(I)V
    .locals 3

    .prologue
    .line 482
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->gosubStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_0

    .line 483
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "gosub nested too deep"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 485
    :cond_0
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/OrbBasic;->lineIndex(I)I

    move-result v0

    .line 486
    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->gosubStack:Ljava/util/Deque;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->curIndex:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 487
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$Jump;

    invoke-direct {v1, v0}, Lcom/orbotix/unity/mini/OrbBasic$Jump;-><init>(I)V

    throw v1
.end method

.method private ifStatement()V
    .locals 3

    .prologue
    .line 446
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    .line 447
    const-string v1, "then"

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/OrbBasic;->expect(Ljava/lang/String;)V

    .line 448
    if-eqz v0, :cond_1

    .line 449
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->branch()V

    .line 451
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 471
    :cond_0
    :goto_0
    return-void

    .line 454
    :cond_1
    const/4 v0, 0x0

    move v1, v0

    .line 455
    :goto_1
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 456
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 457
    const-string v2, "if"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 458
    add-int/lit8 v0, v1, 0x1

    .line 468
    :goto_2
    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    move v1, v0

    .line 469
    goto :goto_1

    .line 459
    :cond_2
    const-string v2, "else"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 460
    if-nez v1, :cond_3

    .line 461
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 462
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->branch()V

    .line 463
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto :goto_0

    .line 466
    :cond_3
    add-int/lit8 v0, v1, -0x1

    goto :goto_2

    :cond_4
    move v0, v1

    goto :goto_2
.end method

.method private static isNumber(Ljava/lang/String;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 826
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static isVar(Ljava/lang/String;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 822
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x61

    if-lt v2, v3, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x7a

    if-gt v2, v3, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private lineIndex(I)I
    .locals 3

    .prologue
    .line 796
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 797
    if-nez v0, :cond_0

    .line 798
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no line "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 800
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private load(Ljava/lang/String;)V
    .locals 9

    .prologue
    const/4 v2, 0x0

    .line 134
    const-string v0, "\r\n|\r|\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 135
    array-length v4, v3

    move v1, v2

    :goto_0
    if-ge v1, v4, :cond_4

    aget-object v0, v3, v1

    .line 136
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 137
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    move v0, v2

    .line 141
    :goto_2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v0, v6, :cond_1

    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 142
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 144
    :cond_1
    if-nez v0, :cond_2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "orbBasic "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ": line without a number skipped: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    goto :goto_1

    .line 148
    :cond_2
    invoke-virtual {v5, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 149
    invoke-virtual {v5, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lcom/orbotix/unity/mini/OrbBasic;->tokenize(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v5

    .line 151
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 152
    if-eqz v0, :cond_3

    .line 153
    iget-object v7, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    new-instance v8, Lcom/orbotix/unity/mini/OrbBasic$Line;

    invoke-direct {v8, v6, v5}, Lcom/orbotix/unity/mini/OrbBasic$Line;-><init>(ILjava/util/List;)V

    invoke-interface {v7, v0, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 155
    :cond_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    new-instance v7, Lcom/orbotix/unity/mini/OrbBasic$Line;

    invoke-direct {v7, v6, v5}, Lcom/orbotix/unity/mini/OrbBasic$Line;-><init>(ILjava/util/List;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 160
    :cond_4
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$1;

    invoke-direct {v1, p0}, Lcom/orbotix/unity/mini/OrbBasic$1;-><init>(Lcom/orbotix/unity/mini/OrbBasic;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 166
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->clear()V

    move v1, v2

    .line 167
    :goto_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    .line 168
    iget-object v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/OrbBasic$Line;

    iget v0, v0, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    .line 171
    :cond_5
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/orbotix/unity/mini/OrbBasic$Line;

    .line 172
    iget-object v0, v1, Lcom/orbotix/unity/mini/OrbBasic$Line;->tokens:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v1, Lcom/orbotix/unity/mini/OrbBasic$Line;->tokens:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v4, "data"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 173
    iget-object v0, v1, Lcom/orbotix/unity/mini/OrbBasic$Line;->tokens:Ljava/util/List;

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    .line 174
    const/4 v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 175
    :goto_4
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 176
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->data:Ljava/util/List;

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 178
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto :goto_4

    .line 185
    :cond_7
    return-void
.end method

.method private nextStatement()V
    .locals 7

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 538
    const/4 v1, -0x1

    .line 539
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->isVar(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 540
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x61

    .line 541
    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    move v1, v0

    .line 543
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-ltz v1, :cond_1

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;

    iget v0, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->var:I

    if-eq v0, v1, :cond_1

    .line 544
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    goto :goto_0

    .line 546
    :cond_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 547
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "next without for"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 549
    :cond_2
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;

    .line 550
    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    iget v4, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->var:I

    aget v5, v1, v4

    iget v6, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->step:I

    add-int/2addr v5, v6

    aput v5, v1, v4

    .line 551
    iget v1, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->step:I

    if-ltz v1, :cond_4

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    iget v4, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->var:I

    aget v1, v1, v4

    iget v4, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->limit:I

    if-gt v1, v4, :cond_3

    move v1, v2

    .line 552
    :goto_1
    if-eqz v1, :cond_6

    .line 553
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$Jump;

    iget v0, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->bodyIndex:I

    invoke-direct {v1, v0}, Lcom/orbotix/unity/mini/OrbBasic$Jump;-><init>(I)V

    throw v1

    :cond_3
    move v1, v3

    .line 551
    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    iget v4, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->var:I

    aget v1, v1, v4

    iget v4, v0, Lcom/orbotix/unity/mini/OrbBasic$ForLoop;->limit:I

    if-lt v1, v4, :cond_5

    move v1, v2

    goto :goto_1

    :cond_5
    move v1, v3

    goto :goto_1

    .line 555
    :cond_6
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->forStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 556
    return-void
.end method

.method private onStatement()V
    .locals 5

    .prologue
    .line 491
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    .line 492
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->take()Ljava/lang/String;

    move-result-object v2

    .line 493
    const-string v0, "goto"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "gosub"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 494
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "expected goto or gosub"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 496
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 497
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 498
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_1

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 499
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 500
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 502
    :cond_1
    const/4 v0, 0x1

    if-lt v1, v0, :cond_2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-le v1, v0, :cond_3

    .line 509
    :cond_2
    :goto_1
    return-void

    .line 505
    :cond_3
    const-string v0, "goto"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 506
    new-instance v2, Lcom/orbotix/unity/mini/OrbBasic$Jump;

    add-int/lit8 v0, v1, -0x1

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->lineIndex(I)I

    move-result v0

    invoke-direct {v2, v0}, Lcom/orbotix/unity/mini/OrbBasic$Jump;-><init>(I)V

    throw v2

    .line 508
    :cond_4
    add-int/lit8 v0, v1, -0x1

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->gosub(I)V

    goto :goto_1
.end method

.method private primary()I
    .locals 3

    .prologue
    .line 701
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->take()Ljava/lang/String;

    move-result-object v0

    .line 702
    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 703
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    .line 704
    const-string v1, ")"

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/OrbBasic;->expect(Ljava/lang/String;)V

    .line 717
    :goto_0
    return v0

    .line 707
    :cond_0
    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->isNumber(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 709
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto :goto_0

    .line 710
    :catch_0
    move-exception v0

    .line 711
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "number too big"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 714
    :cond_1
    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->isVar(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 715
    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x61

    aget v0, v1, v0

    goto :goto_0

    .line 717
    :cond_2
    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->readSystem(Ljava/lang/String;)I

    move-result v0

    goto :goto_0
.end method

.method private printStatement()V
    .locals 3

    .prologue
    .line 559
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 560
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "else"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 561
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 562
    const-string v2, "\""

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 563
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 564
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto :goto_0

    .line 565
    :cond_0
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 566
    :cond_1
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto :goto_0

    .line 568
    :cond_2
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 571
    :cond_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/orbotix/unity/mini/TrickHost;->trickPrint(Ljava/lang/String;)V

    .line 572
    return-void
.end method

.method private readStatement()V
    .locals 5

    .prologue
    .line 576
    :cond_0
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->take()Ljava/lang/String;

    move-result-object v0

    .line 577
    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->isVar(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 578
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "bad read variable"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 580
    :cond_1
    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->dataPos:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->data:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_2

    .line 581
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "out of data"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 583
    :cond_2
    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->vars:[I

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v2, v0, -0x61

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->data:Ljava/util/List;

    iget v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->dataPos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->dataPos:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, v1, v2

    .line 584
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    if-gtz v0, :cond_0

    .line 585
    :cond_3
    return-void
.end method

.method private readSystem(Ljava/lang/String;)I
    .locals 5

    .prologue
    const/4 v2, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 725
    const/4 v3, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :cond_0
    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 756
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown name \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 725
    :sswitch_0
    const-string v4, "redval"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v1

    goto :goto_0

    :sswitch_1
    const-string v4, "grnval"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v0

    goto :goto_0

    :sswitch_2
    const-string v4, "bluval"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v2

    goto :goto_0

    :sswitch_3
    const-string v4, "hdgval"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x3

    goto :goto_0

    :sswitch_4
    const-string v4, "spdval"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :sswitch_5
    const-string v4, "speedval"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x5

    goto :goto_0

    :sswitch_6
    const-string v4, "speed"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x6

    goto :goto_0

    :sswitch_7
    const-string v4, "yaw"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x7

    goto :goto_0

    :sswitch_8
    const-string v4, "pitch"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x8

    goto :goto_0

    :sswitch_9
    const-string v4, "roll"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x9

    goto/16 :goto_0

    :sswitch_a
    const-string v4, "accelx"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0xa

    goto/16 :goto_0

    :sswitch_b
    const-string v4, "accely"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0xb

    goto/16 :goto_0

    :sswitch_c
    const-string v4, "accelz"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0xc

    goto/16 :goto_0

    :sswitch_d
    const-string v4, "accelone"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0xd

    goto/16 :goto_0

    :sswitch_e
    const-string v4, "xpos"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0xe

    goto/16 :goto_0

    :sswitch_f
    const-string v4, "ypos"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0xf

    goto/16 :goto_0

    :sswitch_10
    const-string v4, "ctrl"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x10

    goto/16 :goto_0

    :sswitch_11
    const-string v4, "timera"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x11

    goto/16 :goto_0

    :sswitch_12
    const-string v4, "timerb"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x12

    goto/16 :goto_0

    :sswitch_13
    const-string v4, "timerc"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x13

    goto/16 :goto_0

    :sswitch_14
    const-string v4, "basflg"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x14

    goto/16 :goto_0

    :sswitch_15
    const-string v4, "vbatt"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x15

    goto/16 :goto_0

    :sswitch_16
    const-string v4, "sbatt"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x16

    goto/16 :goto_0

    :sswitch_17
    const-string v4, "isconn"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x17

    goto/16 :goto_0

    :sswitch_18
    const-string v4, "cmdroll"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x18

    goto/16 :goto_0

    :sswitch_19
    const-string v4, "gyrox"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x19

    goto/16 :goto_0

    :sswitch_1a
    const-string v4, "gyroy"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x1a

    goto/16 :goto_0

    :sswitch_1b
    const-string v4, "gyroz"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x1b

    goto/16 :goto_0

    :sswitch_1c
    const-string v4, "dshake"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x1c

    goto/16 :goto_0

    .line 726
    :pswitch_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->red()I

    move-result v0

    .line 754
    :cond_1
    :goto_1
    :pswitch_1
    return v0

    .line 727
    :pswitch_2
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->green()I

    move-result v0

    goto :goto_1

    .line 728
    :pswitch_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->blue()I

    move-result v0

    goto :goto_1

    .line 729
    :pswitch_4
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->commandedHeading()I

    move-result v0

    goto :goto_1

    .line 731
    :pswitch_5
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->commandedSpeed()I

    move-result v0

    goto :goto_1

    .line 732
    :pswitch_6
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->measuredSpeedCms()I

    move-result v0

    goto :goto_1

    .line 733
    :pswitch_7
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->yawDeg()I

    move-result v0

    goto :goto_1

    .line 734
    :pswitch_8
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->pitchDeg()I

    move-result v0

    goto :goto_1

    .line 735
    :pswitch_9
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->rollDeg()I

    move-result v0

    goto :goto_1

    .line 736
    :pswitch_a
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->accelXmG()I

    move-result v0

    goto :goto_1

    .line 737
    :pswitch_b
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->accelYmG()I

    move-result v0

    goto :goto_1

    .line 738
    :pswitch_c
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->accelZmG()I

    move-result v0

    goto :goto_1

    .line 739
    :pswitch_d
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->accelOnemG()I

    move-result v0

    goto :goto_1

    .line 740
    :pswitch_e
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->xPosCm()I

    move-result v0

    goto :goto_1

    .line 741
    :pswitch_f
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->yPosCm()I

    move-result v0

    goto :goto_1

    .line 742
    :pswitch_10
    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v2}, Lcom/orbotix/unity/mini/TrickHost;->stabilized()Z

    move-result v2

    if-nez v2, :cond_1

    move v0, v1

    goto :goto_1

    .line 743
    :pswitch_11
    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/OrbBasic;->timerLeft(I)I

    move-result v0

    goto :goto_1

    .line 744
    :pswitch_12
    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->timerLeft(I)I

    move-result v0

    goto :goto_1

    .line 745
    :pswitch_13
    invoke-direct {p0, v2}, Lcom/orbotix/unity/mini/OrbBasic;->timerLeft(I)I

    move-result v0

    goto :goto_1

    .line 746
    :pswitch_14
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->basflg:I

    goto :goto_1

    .line 747
    :pswitch_15
    const/16 v0, 0x186

    goto/16 :goto_1

    :pswitch_16
    move v0, v2

    .line 748
    goto/16 :goto_1

    :pswitch_17
    move v0, v1

    .line 750
    goto/16 :goto_1

    :pswitch_18
    move v0, v1

    .line 754
    goto/16 :goto_1

    .line 725
    :sswitch_data_0
    .sparse-switch
        -0x7ff34382 -> :sswitch_d
        -0x7f06f286 -> :sswitch_5
        -0x54d84b70 -> :sswitch_a
        -0x54d84b6f -> :sswitch_b
        -0x54d84b6e -> :sswitch_c
        -0x53385833 -> :sswitch_14
        -0x529c322a -> :sswitch_2
        -0x4ed612de -> :sswitch_1c
        -0x49c298a2 -> :sswitch_1
        -0x48d637aa -> :sswitch_3
        -0x464fe8aa -> :sswitch_17
        -0x37b90710 -> :sswitch_0
        -0x35692be6 -> :sswitch_4
        -0x34131e44 -> :sswitch_11
        -0x34131e43 -> :sswitch_12
        -0x34131e42 -> :sswitch_13
        0x1d26f -> :sswitch_7
        0x2ec26b -> :sswitch_10
        0x35807d -> :sswitch_9
        0x383edc -> :sswitch_e
        0x38b33b -> :sswitch_f
        0x5e42fa9 -> :sswitch_19
        0x5e42faa -> :sswitch_1a
        0x5e42fab -> :sswitch_1b
        0x65bc340 -> :sswitch_8
        0x68295f2 -> :sswitch_16
        0x6890047 -> :sswitch_6
        0x6acdc75 -> :sswitch_15
        0x34bfd4b7 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_14
        :pswitch_15
        :pswitch_16
        :pswitch_1
        :pswitch_17
        :pswitch_18
        :pswitch_18
        :pswitch_18
        :pswitch_18
    .end packed-switch
.end method

.method private sleep(I)V
    .locals 2

    .prologue
    .line 784
    if-gtz p1, :cond_0

    .line 793
    :goto_0
    return-void

    .line 788
    :cond_0
    int-to-long v0, p1

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 789
    :catch_0
    move-exception v0

    .line 790
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->stopped:Z

    .line 791
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private statement()V
    .locals 6

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 305
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 432
    :goto_0
    return-void

    .line 308
    :cond_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 309
    const/4 v2, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    :cond_1
    :goto_1
    packed-switch v2, :pswitch_data_0

    .line 430
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->assignment()V

    goto :goto_0

    .line 309
    :sswitch_0
    const-string v5, "let"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v2, v1

    goto :goto_1

    :sswitch_1
    const-string v5, "if"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v2, v3

    goto :goto_1

    :sswitch_2
    const-string v5, "goto"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v2, v4

    goto :goto_1

    :sswitch_3
    const-string v5, "gosub"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v2, 0x3

    goto :goto_1

    :sswitch_4
    const-string v5, "return"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v2, 0x4

    goto :goto_1

    :sswitch_5
    const-string v5, "on"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v2, 0x5

    goto :goto_1

    :sswitch_6
    const-string v5, "for"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v2, 0x6

    goto :goto_1

    :sswitch_7
    const-string v5, "next"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v2, 0x7

    goto :goto_1

    :sswitch_8
    const-string v5, "end"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x8

    goto :goto_1

    :sswitch_9
    const-string v5, "stop"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x9

    goto :goto_1

    :sswitch_a
    const-string v5, "delay"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0xa

    goto :goto_1

    :sswitch_b
    const-string v5, "rgb"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0xb

    goto/16 :goto_1

    :sswitch_c
    const-string v5, "ledc"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0xc

    goto/16 :goto_1

    :sswitch_d
    const-string v5, "backled"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0xd

    goto/16 :goto_1

    :sswitch_e
    const-string v5, "goroll"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0xe

    goto/16 :goto_1

    :sswitch_f
    const-string v5, "raw"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0xf

    goto/16 :goto_1

    :sswitch_10
    const-string v5, "heading"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x10

    goto/16 :goto_1

    :sswitch_11
    const-string v5, "basflg"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x11

    goto/16 :goto_1

    :sswitch_12
    const-string v5, "print"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x12

    goto/16 :goto_1

    :sswitch_13
    const-string v5, "data"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x13

    goto/16 :goto_1

    :sswitch_14
    const-string v5, "read"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x14

    goto/16 :goto_1

    :sswitch_15
    const-string v5, "rstr"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x15

    goto/16 :goto_1

    :sswitch_16
    const-string v5, "rem"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x16

    goto/16 :goto_1

    :sswitch_17
    const-string v5, "sleep"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x17

    goto/16 :goto_1

    :sswitch_18
    const-string v5, "tron"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x18

    goto/16 :goto_1

    :sswitch_19
    const-string v5, "troff"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x19

    goto/16 :goto_1

    :sswitch_1a
    const-string v5, "reset"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x1a

    goto/16 :goto_1

    :sswitch_1b
    const-string v5, "input"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v2, 0x1b

    goto/16 :goto_1

    .line 311
    :pswitch_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 312
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->assignment()V

    goto/16 :goto_0

    .line 315
    :pswitch_1
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 316
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->ifStatement()V

    goto/16 :goto_0

    .line 319
    :pswitch_2
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 320
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$Jump;

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/OrbBasic;->lineIndex(I)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$Jump;-><init>(I)V

    throw v0

    .line 322
    :pswitch_3
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 323
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->gosub(I)V

    goto/16 :goto_0

    .line 326
    :pswitch_4
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 327
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->gosubStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 328
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "return without gosub"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 330
    :cond_2
    new-instance v1, Lcom/orbotix/unity/mini/OrbBasic$Jump;

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->gosubStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/orbotix/unity/mini/OrbBasic$Jump;-><init>(I)V

    throw v1

    .line 332
    :pswitch_5
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 333
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->onStatement()V

    goto/16 :goto_0

    .line 336
    :pswitch_6
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 337
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->forStatement()V

    goto/16 :goto_0

    .line 340
    :pswitch_7
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 341
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->nextStatement()V

    goto/16 :goto_0

    .line 345
    :pswitch_8
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$End;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$End;-><init>(Lcom/orbotix/unity/mini/OrbBasic$1;)V

    throw v0

    .line 347
    :pswitch_9
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 348
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->sleep(I)V

    goto/16 :goto_0

    .line 351
    :pswitch_a
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 352
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    .line 353
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 354
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    .line 355
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 356
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v2

    .line 357
    iget-object v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v0

    invoke-static {v1}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v1

    invoke-static {v2}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v2

    invoke-interface {v3, v0, v1, v2}, Lcom/orbotix/unity/mini/TrickHost;->trickRgb(III)V

    goto/16 :goto_0

    .line 361
    :pswitch_b
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 362
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    .line 363
    if-ltz v0, :cond_3

    sget-object v2, Lcom/orbotix/unity/mini/OrbBasic;->LEDC_COLOURS:[[I

    array-length v2, v2

    if-ge v0, v2, :cond_3

    sget-object v2, Lcom/orbotix/unity/mini/OrbBasic;->LEDC_COLOURS:[[I

    aget-object v0, v2, v0

    .line 364
    :goto_2
    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    aget v1, v0, v1

    aget v3, v0, v3

    aget v0, v0, v4

    invoke-interface {v2, v1, v3, v0}, Lcom/orbotix/unity/mini/TrickHost;->trickRgb(III)V

    goto/16 :goto_0

    .line 363
    :cond_3
    sget-object v0, Lcom/orbotix/unity/mini/OrbBasic;->LEDC_COLOURS:[[I

    aget-object v0, v0, v1

    goto :goto_2

    .line 368
    :pswitch_c
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 369
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/orbotix/unity/mini/TrickHost;->trickBackLed(I)V

    goto/16 :goto_0

    .line 372
    :pswitch_d
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 373
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v2

    .line 374
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 375
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    .line 376
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 377
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v3

    .line 379
    iget-object v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    if-nez v3, :cond_4

    move v0, v1

    :goto_3
    rem-int/lit16 v1, v2, 0x168

    add-int/lit16 v1, v1, 0x168

    rem-int/lit16 v1, v1, 0x168

    invoke-interface {v4, v0, v1}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    goto/16 :goto_0

    :cond_4
    invoke-static {v0}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v0

    goto :goto_3

    .line 383
    :pswitch_e
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 384
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    .line 385
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 386
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v1

    .line 387
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 388
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v2

    .line 389
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->comma()V

    .line 390
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v3

    .line 391
    iget-object v4, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-static {v1}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v1

    invoke-static {v3}, Lcom/orbotix/unity/mini/OrbBasic;->clamp(I)I

    move-result v3

    invoke-interface {v4, v0, v1, v2, v3}, Lcom/orbotix/unity/mini/TrickHost;->trickRaw(IIII)V

    goto/16 :goto_0

    .line 395
    :pswitch_f
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 397
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v1}, Lcom/orbotix/unity/mini/TrickHost;->commandedSpeed()I

    move-result v1

    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v2

    rem-int/lit16 v2, v2, 0x168

    add-int/lit16 v2, v2, 0x168

    rem-int/lit16 v2, v2, 0x168

    invoke-interface {v0, v1, v2}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    goto/16 :goto_0

    .line 400
    :pswitch_10
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 401
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->expr()I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->basflg:I

    goto/16 :goto_0

    .line 404
    :pswitch_11
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 405
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->printStatement()V

    goto/16 :goto_0

    .line 408
    :pswitch_12
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto/16 :goto_0

    .line 411
    :pswitch_13
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 412
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->readStatement()V

    goto/16 :goto_0

    .line 415
    :pswitch_14
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 416
    iput v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->dataPos:I

    goto/16 :goto_0

    .line 419
    :pswitch_15
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto/16 :goto_0

    .line 426
    :pswitch_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orbBasic "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' ignored"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 427
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    goto/16 :goto_0

    .line 309
    nop

    :sswitch_data_0
    .sparse-switch
        -0x53385833 -> :sswitch_11
        -0x49eb269b -> :sswitch_e
        -0x37b1c2d0 -> :sswitch_4
        -0x14b1e03c -> :sswitch_d
        0xd1d -> :sswitch_1
        0xddf -> :sswitch_5
        0x188db -> :sswitch_8
        0x18cc9 -> :sswitch_6
        0x1a21b -> :sswitch_0
        0x1b828 -> :sswitch_f
        0x1b89a -> :sswitch_16
        0x1b8cd -> :sswitch_b
        0x2eefaa -> :sswitch_13
        0x308163 -> :sswitch_2
        0x329fb8 -> :sswitch_c
        0x338af3 -> :sswitch_7
        0x355996 -> :sswitch_14
        0x35907f -> :sswitch_15
        0x360802 -> :sswitch_9
        0x3674dd -> :sswitch_18
        0x5b0b983 -> :sswitch_a
        0x5dfa858 -> :sswitch_3
        0x5fb57ca -> :sswitch_1b
        0x65fb2ad -> :sswitch_12
        0x6761d4f -> :sswitch_1a
        0x6872ed7 -> :sswitch_17
        0x6982631 -> :sswitch_19
        0x2f677e02 -> :sswitch_10
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_14
        :pswitch_15
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
    .end packed-switch
.end method

.method private take()Ljava/lang/String;
    .locals 3

    .prologue
    .line 804
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 805
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "unexpected end of line"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 807
    :cond_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private term()I
    .locals 4

    .prologue
    .line 647
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    move v1, v0

    .line 648
    :goto_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 649
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 650
    const-string v2, "*"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 651
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 652
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    mul-int/2addr v0, v1

    :goto_1
    move v1, v0

    .line 663
    goto :goto_0

    .line 653
    :cond_0
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 654
    :cond_1
    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 655
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v2

    .line 656
    if-nez v2, :cond_2

    .line 657
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "divide by zero"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 659
    :cond_2
    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    div-int v0, v1, v2

    goto :goto_1

    :cond_3
    rem-int v0, v1, v2

    goto :goto_1

    .line 664
    :cond_4
    return v1
.end method

.method private timerLeft(I)I
    .locals 4

    .prologue
    .line 775
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->timers:[J

    aget-wide v0, v0, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 776
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    long-to-int v0, v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static tokenize(Ljava/lang/String;I)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/16 v8, 0x3e

    const/16 v7, 0x3c

    const/16 v6, 0x22

    .line 188
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 189
    const/4 v3, 0x0

    .line 190
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 191
    :goto_0
    if-ge v3, v1, :cond_d

    .line 192
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 193
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 194
    add-int/lit8 v0, v3, 0x1

    :cond_0
    :goto_1
    move v3, v0

    .line 233
    goto :goto_0

    .line 195
    :cond_1
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_3

    move v0, v3

    .line 197
    :goto_2
    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 198
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 200
    :cond_2
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 202
    :cond_3
    invoke-static {v0}, Ljava/lang/Character;->isLetter(C)Z

    move-result v4

    if-eqz v4, :cond_5

    move v0, v3

    .line 204
    :goto_3
    if-ge v0, v1, :cond_4

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 205
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 207
    :cond_4
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 208
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    const-string v4, "rem"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v0, v2

    .line 234
    :goto_4
    return-object v0

    .line 213
    :cond_5
    if-ne v0, v6, :cond_7

    .line 214
    add-int/lit8 v0, v3, 0x1

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 215
    if-gez v0, :cond_6

    move v0, v1

    .line 218
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_1

    .line 220
    :cond_7
    const/16 v4, 0x27

    if-ne v0, v4, :cond_8

    move-object v0, v2

    .line 221
    goto :goto_4

    .line 222
    :cond_8
    if-eq v0, v7, :cond_9

    if-ne v0, v8, :cond_b

    :cond_9
    add-int/lit8 v4, v3, 0x1

    if-ge v4, v1, :cond_b

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x3d

    if-eq v4, v5, :cond_a

    if-ne v0, v7, :cond_b

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v8, :cond_b

    .line 223
    :cond_a
    add-int/lit8 v0, v3, 0x2

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    add-int/lit8 v0, v3, 0x2

    goto/16 :goto_1

    .line 225
    :cond_b
    const-string v4, "+-*/%()=<>,;:"

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_c

    .line 226
    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    add-int/lit8 v0, v3, 0x1

    goto/16 :goto_1

    .line 230
    :cond_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "?"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    add-int/lit8 v0, v3, 0x1

    goto/16 :goto_1

    :cond_d
    move-object v0, v2

    .line 234
    goto/16 :goto_4
.end method

.method private unary()I
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 668
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    iget-object v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_0

    .line 669
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    const-string v1, "missing value"

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 671
    :cond_0
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->tk:Ljava/util/List;

    iget v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 672
    const/4 v3, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :cond_1
    move v0, v3

    :goto_0
    packed-switch v0, :pswitch_data_0

    .line 696
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->primary()I

    move-result v2

    :cond_2
    :goto_1
    return v2

    .line 672
    :sswitch_0
    const-string v4, "-"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_0

    :sswitch_1
    const-string v4, "+"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :sswitch_2
    const-string v4, "not"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :sswitch_3
    const-string v4, "rnd"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto :goto_0

    :sswitch_4
    const-string v4, "abs"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    :sswitch_5
    const-string v4, "sqrt"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    goto :goto_0

    .line 674
    :pswitch_0
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 675
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    neg-int v2, v0

    goto :goto_1

    .line 677
    :pswitch_1
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 678
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v2

    goto :goto_1

    .line 680
    :pswitch_2
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 681
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    :goto_2
    move v2, v0

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_2

    .line 683
    :pswitch_3
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 684
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    .line 685
    if-lez v0, :cond_2

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->random:Ljava/util/Random;

    invoke-virtual {v1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit8 v2, v0, 0x1

    goto :goto_1

    .line 688
    :pswitch_4
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 689
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    goto/16 :goto_1

    .line 691
    :pswitch_5
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->p:I

    .line 692
    invoke-direct {p0}, Lcom/orbotix/unity/mini/OrbBasic;->unary()I

    move-result v0

    .line 693
    if-lez v0, :cond_2

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-int v2, v0

    goto/16 :goto_1

    .line 672
    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_1
        0x2d -> :sswitch_0
        0x17872 -> :sswitch_4
        0x1aad3 -> :sswitch_2
        0x1b9a8 -> :sswitch_3
        0x35fd20 -> :sswitch_5
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method private writeSystem(Ljava/lang/String;I)V
    .locals 8

    .prologue
    const/4 v3, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 761
    const/4 v2, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :cond_0
    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 770
    new-instance v0, Lcom/orbotix/unity/mini/OrbBasic$BasicError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "can\'t set \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 761
    :sswitch_0
    const-string v4, "ctrl"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v2, v1

    goto :goto_0

    :sswitch_1
    const-string v4, "timera"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v2, v0

    goto :goto_0

    :sswitch_2
    const-string v4, "timerb"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v2, v3

    goto :goto_0

    :sswitch_3
    const-string v4, "timerc"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_4
    const-string v4, "basflg"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    .line 763
    :pswitch_0
    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    if-eqz p2, :cond_1

    :goto_1
    invoke-interface {v2, v0}, Lcom/orbotix/unity/mini/TrickHost;->trickStabilization(Z)V

    .line 768
    :goto_2
    return-void

    :cond_1
    move v0, v1

    .line 763
    goto :goto_1

    .line 765
    :pswitch_1
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->timers:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    aput-wide v2, v0, v1

    goto :goto_2

    .line 766
    :pswitch_2
    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->timers:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v6, v1

    add-long/2addr v4, v6

    aput-wide v4, v2, v0

    goto :goto_2

    .line 767
    :pswitch_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->timers:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v6, v1

    add-long/2addr v4, v6

    aput-wide v4, v0, v3

    goto :goto_2

    .line 768
    :pswitch_4
    iput p2, p0, Lcom/orbotix/unity/mini/OrbBasic;->basflg:I

    goto :goto_2

    .line 761
    nop

    :sswitch_data_0
    .sparse-switch
        -0x53385833 -> :sswitch_4
        -0x34131e44 -> :sswitch_1
        -0x34131e43 -> :sswitch_2
        -0x34131e42 -> :sswitch_3
        0x2ec26b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method


# virtual methods
.method abort()V
    .locals 1

    .prologue
    .line 117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->stopped:Z

    .line 118
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->thread:Ljava/lang/Thread;

    .line 119
    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 122
    :cond_0
    return-void
.end method

.method isRunning()Z
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->thread:Ljava/lang/Thread;

    .line 126
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->stopped:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public run()V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orbBasic "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " started ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " lines, from line "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->startLine:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 245
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->startLine:I

    if-lez v0, :cond_7

    .line 246
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    iget v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->startLine:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->ceilingKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 247
    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    move v3, v1

    move v2, v0

    .line 251
    :goto_1
    :try_start_0
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->stopped:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/OrbBasic$Line;

    .line 253
    iput v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->curIndex:I
    :try_end_0
    .catch Lcom/orbotix/unity/mini/OrbBasic$End; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/orbotix/unity/mini/OrbBasic$BasicError; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4

    .line 255
    :try_start_1
    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/OrbBasic;->execLine(Lcom/orbotix/unity/mini/OrbBasic$Line;)V
    :try_end_1
    .catch Lcom/orbotix/unity/mini/OrbBasic$Jump; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/orbotix/unity/mini/OrbBasic$End; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lcom/orbotix/unity/mini/OrbBasic$BasicError; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4

    .line 256
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    .line 261
    :goto_2
    add-int/lit8 v0, v3, 0x1

    const/16 v3, 0x8

    if-lt v0, v3, :cond_0

    .line 263
    const-wide/16 v4, 0x1

    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Lcom/orbotix/unity/mini/OrbBasic$End; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lcom/orbotix/unity/mini/OrbBasic$BasicError; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_4

    move v0, v1

    :cond_0
    move v3, v0

    .line 265
    goto :goto_1

    .line 247
    :cond_1
    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->indexOfLine:Ljava/util/TreeMap;

    invoke-virtual {v2, v0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    .line 257
    :catch_0
    move-exception v0

    .line 258
    :try_start_3
    iget v0, v0, Lcom/orbotix/unity/mini/OrbBasic$Jump;->index:I

    move v2, v0

    goto :goto_2

    .line 266
    :cond_2
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->stopped:Z

    if-nez v0, :cond_3

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orbBasic "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " finished"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V
    :try_end_3
    .catch Lcom/orbotix/unity/mini/OrbBasic$End; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lcom/orbotix/unity/mini/OrbBasic$BasicError; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_4

    .line 286
    :cond_3
    :goto_3
    return-void

    .line 269
    :catch_1
    move-exception v0

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "orbBasic "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ended"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    goto :goto_3

    .line 271
    :catch_2
    move-exception v0

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "orbBasic "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " aborted"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    goto :goto_3

    .line 273
    :catch_3
    move-exception v0

    move-object v2, v0

    .line 274
    iget v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->curIndex:I

    iget-object v3, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_4

    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->lines:Ljava/util/List;

    iget v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->curIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/orbotix/unity/mini/OrbBasic$Line;

    iget v1, v0, Lcom/orbotix/unity/mini/OrbBasic$Line;->number:I

    .line 275
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/orbotix/unity/mini/OrbBasic$BasicError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " in line "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 276
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orbBasic "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 277
    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v1, v0}, Lcom/orbotix/unity/mini/TrickHost;->trickError(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 278
    :catch_4
    move-exception v0

    .line 279
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/InterruptedException;

    if-nez v1, :cond_5

    iget-boolean v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->stopped:Z

    if-eqz v1, :cond_6

    .line 280
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "orbBasic "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " aborted"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 282
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orbBasic "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/orbotix/unity/mini/OrbBasic;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " crashed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 283
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->host:Lcom/orbotix/unity/mini/TrickHost;

    const-string v1, "error"

    invoke-interface {v0, v1}, Lcom/orbotix/unity/mini/TrickHost;->trickError(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_7
    move v0, v1

    goto/16 :goto_0
.end method

.method declared-synchronized start()V
    .locals 2

    .prologue
    .line 111
    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "SpheroMini-orbBasic"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->thread:Ljava/lang/Thread;

    .line 112
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->thread:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 113
    iget-object v0, p0, Lcom/orbotix/unity/mini/OrbBasic;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    monitor-exit p0

    return-void

    .line 111
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
