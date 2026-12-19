.class final Lcom/orbotix/unity/mini/MacroRunner;
.super Ljava/lang/Object;
.source "MacroRunner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/orbotix/unity/mini/MacroRunner$Params;
    }
.end annotation


# static fields
.field private static final MAX_STEPS_PER_20MS:I = 0x5


# instance fields
.field private final flags:I

.field private final host:Lcom/orbotix/unity/mini/TrickHost;

.field private final m:[B

.field private final name:Ljava/lang/String;

.field private final params:Lcom/orbotix/unity/mini/MacroRunner$Params;

.field private volatile stopped:Z

.field private thread:Ljava/lang/Thread;


# direct methods
.method constructor <init>([BILcom/orbotix/unity/mini/TrickHost;Lcom/orbotix/unity/mini/MacroRunner$Params;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    .line 45
    iput p2, p0, Lcom/orbotix/unity/mini/MacroRunner;->flags:I

    .line 46
    iput-object p3, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    .line 47
    iput-object p4, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    .line 48
    iput-object p5, p0, Lcom/orbotix/unity/mini/MacroRunner;->name:Ljava/lang/String;

    .line 49
    return-void
.end method

.method private fade(IIII)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 305
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->red()I

    move-result v2

    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->green()I

    move-result v3

    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->blue()I

    move-result v4

    .line 306
    div-int/lit8 v0, p4, 0x28

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v0, v1

    .line 307
    :goto_0
    if-gt v0, v5, :cond_0

    iget-boolean v6, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    if-nez v6, :cond_0

    .line 308
    iget-object v6, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    sub-int v7, p1, v2

    mul-int/2addr v7, v0

    div-int/2addr v7, v5

    add-int/2addr v7, v2

    sub-int v8, p2, v3

    mul-int/2addr v8, v0

    div-int/2addr v8, v5

    add-int/2addr v8, v3

    sub-int v9, p3, v4

    mul-int/2addr v9, v0

    div-int/2addr v9, v5

    add-int/2addr v9, v4

    invoke-interface {v6, v7, v8, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRgb(III)V

    .line 309
    div-int v6, p4, v5

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-long v6, v6

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 307
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 311
    :cond_0
    return-void
.end method

.method private length(II)I
    .locals 3

    .prologue
    const/4 v0, -0x1

    .line 291
    packed-switch p1, :pswitch_data_0

    .line 300
    :cond_0
    :goto_0
    :pswitch_0
    return v0

    .line 292
    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    .line 293
    :pswitch_2
    const/4 v0, 0x2

    goto :goto_0

    .line 295
    :pswitch_3
    const/4 v0, 0x3

    goto :goto_0

    .line 296
    :pswitch_4
    const/4 v0, 0x4

    goto :goto_0

    .line 297
    :pswitch_5
    const/4 v0, 0x5

    goto :goto_0

    .line 298
    :pswitch_6
    const/4 v0, 0x6

    goto :goto_0

    .line 299
    :pswitch_7
    add-int/lit8 v1, p2, 0x2

    iget-object v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v2, v2

    if-ge v1, v2, :cond_0

    add-int/lit8 v0, p2, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    goto :goto_0

    .line 291
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_6
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_7
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private pause(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 336
    if-lez p1, :cond_0

    .line 337
    int-to-long v0, p1

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 339
    :cond_0
    return-void
.end method

.method private play()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    const-wide/16 v12, 0x14

    const/4 v7, 0x1

    const/4 v1, 0x0

    .line 91
    new-instance v8, Ljava/util/ArrayDeque;

    invoke-direct {v8}, Ljava/util/ArrayDeque;-><init>()V

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    move v0, v1

    move-wide v4, v2

    move v6, v1

    .line 95
    :goto_0
    iget-boolean v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v2, v2

    if-ge v6, v2, :cond_2

    .line 96
    add-int/lit8 v2, v0, 0x1

    const/4 v0, 0x5

    if-le v2, v0, :cond_1

    .line 97
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 98
    sub-long v10, v2, v4

    cmp-long v0, v10, v12

    if-gez v0, :cond_0

    .line 99
    sub-long/2addr v2, v4

    sub-long v2, v12, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 101
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move v2, v1

    .line 104
    :cond_1
    invoke-direct {p0, v6}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    .line 105
    packed-switch v0, :pswitch_data_0

    .line 264
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "macro "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": unknown command 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " at byte "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; ending"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 269
    :cond_2
    :goto_1
    :pswitch_1
    return-void

    .line 109
    :pswitch_2
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v3

    iput v3, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    .line 110
    add-int/lit8 v3, v6, 0x3

    :cond_3
    :goto_2
    move v0, v2

    move v6, v3

    .line 268
    goto :goto_0

    .line 113
    :pswitch_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v3

    iput v3, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd2:I

    .line 114
    add-int/lit8 v3, v6, 0x3

    .line 115
    goto :goto_2

    .line 117
    :pswitch_4
    iget-object v3, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    if-eqz v0, :cond_4

    move v0, v7

    :goto_3
    invoke-interface {v3, v0}, Lcom/orbotix/unity/mini/TrickHost;->trickStabilization(Z)V

    .line 118
    add-int/lit8 v0, v6, 0x2

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 119
    add-int/lit8 v3, v6, 0x3

    .line 120
    goto :goto_2

    :cond_4
    move v0, v1

    .line 117
    goto :goto_3

    .line 122
    :pswitch_5
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    iget-object v3, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v3}, Lcom/orbotix/unity/mini/TrickHost;->commandedSpeed()I

    move-result v3

    add-int/lit8 v9, v6, 0x1

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v9

    rem-int/lit16 v9, v9, 0x168

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 123
    add-int/lit8 v0, v6, 0x3

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 124
    add-int/lit8 v3, v6, 0x4

    .line 125
    goto :goto_2

    .line 127
    :pswitch_6
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x2

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v9

    rem-int/lit16 v9, v9, 0x168

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 128
    add-int/lit8 v0, v6, 0x4

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 129
    add-int/lit8 v3, v6, 0x5

    .line 130
    goto :goto_2

    .line 132
    :pswitch_7
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x2

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v9

    rem-int/lit16 v9, v9, 0x168

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 133
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v0, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 134
    add-int/lit8 v3, v6, 0x4

    .line 135
    goto/16 :goto_2

    .line 137
    :pswitch_8
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x2

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v9

    add-int/lit8 v10, v6, 0x3

    invoke-direct {p0, v10}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v10

    invoke-interface {v0, v3, v9, v10}, Lcom/orbotix/unity/mini/TrickHost;->trickRgb(III)V

    .line 138
    add-int/lit8 v0, v6, 0x4

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 139
    add-int/lit8 v3, v6, 0x5

    .line 140
    goto/16 :goto_2

    .line 142
    :pswitch_9
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x2

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v9

    add-int/lit8 v10, v6, 0x3

    invoke-direct {p0, v10}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v10

    invoke-interface {v0, v3, v9, v10}, Lcom/orbotix/unity/mini/TrickHost;->trickRgb(III)V

    .line 143
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v0, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd2:I

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 144
    add-int/lit8 v3, v6, 0x4

    .line 145
    goto/16 :goto_2

    .line 147
    :pswitch_a
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    invoke-interface {v0, v3}, Lcom/orbotix/unity/mini/TrickHost;->trickBackLed(I)V

    .line 148
    add-int/lit8 v0, v6, 0x2

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 149
    add-int/lit8 v3, v6, 0x3

    .line 150
    goto/16 :goto_2

    .line 152
    :pswitch_b
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x2

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v9

    add-int/lit8 v10, v6, 0x3

    invoke-direct {p0, v10}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v10

    add-int/lit8 v11, v6, 0x4

    invoke-direct {p0, v11}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v11

    invoke-interface {v0, v3, v9, v10, v11}, Lcom/orbotix/unity/mini/TrickHost;->trickRaw(IIII)V

    .line 153
    add-int/lit8 v0, v6, 0x5

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 154
    add-int/lit8 v3, v6, 0x6

    .line 155
    goto/16 :goto_2

    .line 157
    :pswitch_c
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 158
    add-int/lit8 v3, v6, 0x3

    .line 159
    goto/16 :goto_2

    .line 161
    :pswitch_d
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    .line 162
    const/16 v3, 0xff

    if-ne v0, v3, :cond_5

    .line 163
    invoke-interface {v8}, Ljava/util/Deque;->clear()V

    .line 165
    const-wide/16 v10, 0x1

    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    move v3, v1

    goto/16 :goto_2

    .line 167
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "macro goto "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not supported; ending"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 173
    :pswitch_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "macro gosub "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " skipped"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 174
    add-int/lit8 v3, v6, 0x2

    .line 175
    goto/16 :goto_2

    .line 177
    :pswitch_f
    const-string v0, "macro sleep command skipped"

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->w(Ljava/lang/String;)V

    .line 178
    add-int/lit8 v3, v6, 0x3

    .line 179
    goto/16 :goto_2

    .line 181
    :pswitch_10
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    iput v3, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd1:I

    .line 182
    add-int/lit8 v3, v6, 0x2

    .line 183
    goto/16 :goto_2

    .line 185
    :pswitch_11
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    iput v3, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd2:I

    .line 186
    add-int/lit8 v3, v6, 0x2

    .line 187
    goto/16 :goto_2

    .line 189
    :pswitch_12
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    iget-object v3, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v3, v3, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd1:I

    add-int/lit8 v9, v6, 0x1

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v9

    rem-int/lit16 v9, v9, 0x168

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 190
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v0, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 191
    add-int/lit8 v3, v6, 0x3

    .line 192
    goto/16 :goto_2

    .line 194
    :pswitch_13
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    iget-object v3, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v3, v3, Lcom/orbotix/unity/mini/MacroRunner$Params;->spd2:I

    add-int/lit8 v9, v6, 0x1

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v9

    rem-int/lit16 v9, v9, 0x168

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 195
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v0, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 196
    add-int/lit8 v3, v6, 0x3

    .line 197
    goto/16 :goto_2

    .line 199
    :pswitch_14
    add-int/lit8 v3, v6, 0x2

    .line 200
    goto/16 :goto_2

    .line 202
    :pswitch_15
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    add-int/lit8 v3, v6, 0x2

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x3

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v9

    add-int/lit8 v10, v6, 0x4

    invoke-direct {p0, v10}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v10

    invoke-direct {p0, v0, v3, v9, v10}, Lcom/orbotix/unity/mini/MacroRunner;->fade(IIII)V

    .line 203
    add-int/lit8 v3, v6, 0x6

    .line 204
    goto/16 :goto_2

    .line 206
    :pswitch_16
    add-int/lit8 v3, v6, 0x2

    .line 207
    goto/16 :goto_2

    .line 209
    :pswitch_17
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->waitUntilStopped(I)V

    .line 210
    add-int/lit8 v3, v6, 0x3

    .line 211
    goto/16 :goto_2

    .line 213
    :pswitch_18
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    int-to-short v0, v0

    add-int/lit8 v3, v6, 0x3

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->rotate(II)V

    .line 214
    add-int/lit8 v3, v6, 0x5

    .line 215
    goto/16 :goto_2

    .line 217
    :pswitch_19
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    add-int/lit8 v9, v6, 0x2

    invoke-direct {p0, v9}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v9

    rem-int/lit16 v9, v9, 0x168

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 218
    add-int/lit8 v0, v6, 0x4

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 219
    add-int/lit8 v3, v6, 0x6

    .line 220
    goto/16 :goto_2

    .line 222
    :pswitch_1a
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    .line 223
    if-nez v0, :cond_6

    .line 224
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v0, v0, Lcom/orbotix/unity/mini/MacroRunner$Params;->loopCount:I

    .line 226
    :cond_6
    add-int/lit8 v3, v6, 0x2

    .line 227
    if-gtz v0, :cond_7

    .line 228
    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->skipLoop(I)I

    move-result v3

    goto/16 :goto_2

    .line 230
    :cond_7
    const/4 v6, 0x2

    new-array v6, v6, [I

    aput v3, v6, v1

    aput v0, v6, v7

    invoke-interface {v8, v6}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 235
    :pswitch_1b
    add-int/lit8 v3, v6, 0x1

    .line 236
    invoke-interface {v8}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 237
    if-eqz v0, :cond_3

    .line 238
    aget v6, v0, v7

    add-int/lit8 v6, v6, -0x1

    aput v6, v0, v7

    .line 239
    aget v6, v0, v7

    if-lez v6, :cond_8

    .line 240
    aget v3, v0, v1

    goto/16 :goto_2

    .line 242
    :cond_8
    invoke-interface {v8}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    goto/16 :goto_2

    .line 248
    :pswitch_1c
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    add-int v3, v6, v0

    .line 249
    goto/16 :goto_2

    .line 251
    :pswitch_1d
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    int-to-short v0, v0

    iget-object v3, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v3, v3, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd1:I

    invoke-direct {p0, v0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->rotate(II)V

    .line 252
    add-int/lit8 v3, v6, 0x3

    .line 253
    goto/16 :goto_2

    .line 255
    :pswitch_1e
    add-int/lit8 v0, v6, 0x1

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u16(I)I

    move-result v0

    int-to-short v0, v0

    iget-object v3, p0, Lcom/orbotix/unity/mini/MacroRunner;->params:Lcom/orbotix/unity/mini/MacroRunner$Params;

    iget v3, v3, Lcom/orbotix/unity/mini/MacroRunner$Params;->sd2:I

    invoke-direct {p0, v0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->rotate(II)V

    .line 256
    add-int/lit8 v3, v6, 0x3

    .line 257
    goto/16 :goto_2

    .line 259
    :pswitch_1f
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    add-int/lit8 v3, v6, 0x1

    invoke-direct {p0, v3}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v3

    iget-object v9, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v9}, Lcom/orbotix/unity/mini/TrickHost;->commandedHeading()I

    move-result v9

    invoke-interface {v0, v3, v9}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 260
    add-int/lit8 v0, v6, 0x2

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/orbotix/unity/mini/MacroRunner;->pause(I)V

    .line 261
    add-int/lit8 v3, v6, 0x3

    .line 262
    goto/16 :goto_2

    .line 105
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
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
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_17
        :pswitch_18
        :pswitch_0
        :pswitch_0
        :pswitch_19
        :pswitch_1a
        :pswitch_1b
        :pswitch_1c
        :pswitch_1d
        :pswitch_1e
        :pswitch_0
        :pswitch_0
        :pswitch_1f
    .end packed-switch
.end method

.method private rotate(II)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 314
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->commandedHeading()I

    move-result v2

    .line 315
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v0}, Lcom/orbotix/unity/mini/TrickHost;->commandedSpeed()I

    move-result v3

    .line 316
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v4, p2, 0x28

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v0, v1

    .line 317
    :goto_0
    if-gt v0, v4, :cond_0

    iget-boolean v5, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    if-nez v5, :cond_0

    .line 318
    mul-int v5, p1, v0

    div-int/2addr v5, v4

    add-int/2addr v5, v2

    .line 319
    iget-object v6, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    rem-int/lit16 v5, v5, 0x168

    add-int/lit16 v5, v5, 0x168

    rem-int/lit16 v5, v5, 0x168

    invoke-interface {v6, v3, v5}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V

    .line 320
    div-int v5, p2, v4

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-long v6, v5

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 317
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 322
    :cond_0
    return-void
.end method

.method private skipLoop(I)I
    .locals 4

    .prologue
    .line 273
    const/4 v0, 0x1

    .line 274
    :goto_0
    iget-object v1, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v1, v1

    if-ge p1, v1, :cond_3

    .line 275
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v1

    .line 276
    invoke-direct {p0, v1, p1}, Lcom/orbotix/unity/mini/MacroRunner;->length(II)I

    move-result v2

    .line 277
    if-gtz v2, :cond_0

    .line 278
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v0, v0

    .line 287
    :goto_1
    return v0

    .line 280
    :cond_0
    const/16 v3, 0x1e

    if-ne v1, v3, :cond_2

    .line 281
    add-int/lit8 v0, v0, 0x1

    .line 285
    :cond_1
    add-int/2addr p1, v2

    .line 286
    goto :goto_0

    .line 282
    :cond_2
    const/16 v3, 0x1f

    if-ne v1, v3, :cond_1

    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_1

    .line 283
    add-int/lit8 v0, p1, 0x1

    goto :goto_1

    .line 287
    :cond_3
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v0, v0

    goto :goto_1
.end method

.method private u16(I)I
    .locals 2

    .prologue
    .line 346
    invoke-direct {p0, p1}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    invoke-direct {p0, v1}, Lcom/orbotix/unity/mini/MacroRunner;->u8(I)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method private u8(I)I
    .locals 1

    .prologue
    .line 342
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    aget-byte v0, v0, p1

    and-int/lit16 v0, v0, 0xff

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private waitUntilStopped(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 325
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 326
    const-wide/16 v2, 0x96

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 327
    :goto_0
    iget-boolean v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    if-nez v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_0

    .line 328
    iget-object v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v2}, Lcom/orbotix/unity/mini/TrickHost;->measuredSpeedCms()I

    move-result v2

    const/4 v3, 0x5

    if-ge v2, v3, :cond_1

    .line 333
    :cond_0
    return-void

    .line 331
    :cond_1
    const-wide/16 v2, 0x32

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0
.end method


# virtual methods
.method abort()V
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    .line 60
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->thread:Ljava/lang/Thread;

    .line 61
    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 64
    :cond_0
    return-void
.end method

.method isRunning()Z
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->thread:Ljava/lang/Thread;

    .line 68
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public run()V
    .locals 3

    .prologue
    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "macro "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MacroRunner;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " started ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MacroRunner;->m:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes, flags "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/orbotix/unity/mini/MacroRunner;->flags:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 75
    :try_start_0
    invoke-direct {p0}, Lcom/orbotix/unity/mini/MacroRunner;->play()V

    .line 76
    iget-boolean v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->stopped:Z

    if-nez v0, :cond_0

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "macro "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MacroRunner;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " finished"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    .line 79
    iget v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->flags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->host:Lcom/orbotix/unity/mini/TrickHost;

    invoke-interface {v2}, Lcom/orbotix/unity/mini/TrickHost;->commandedHeading()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/orbotix/unity/mini/TrickHost;->trickRoll(II)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 88
    :cond_0
    :goto_0
    return-void

    .line 83
    :catch_0
    move-exception v0

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "macro "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/orbotix/unity/mini/MacroRunner;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " aborted"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/orbotix/unity/mini/MiniLog;->i(Ljava/lang/String;)V

    goto :goto_0

    .line 85
    :catch_1
    move-exception v0

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "macro "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/orbotix/unity/mini/MacroRunner;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/orbotix/unity/mini/MiniLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method declared-synchronized start()V
    .locals 2

    .prologue
    .line 52
    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "SpheroMini-macro"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->thread:Ljava/lang/Thread;

    .line 53
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->thread:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 54
    iget-object v0, p0, Lcom/orbotix/unity/mini/MacroRunner;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    monitor-exit p0

    return-void

    .line 52
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
