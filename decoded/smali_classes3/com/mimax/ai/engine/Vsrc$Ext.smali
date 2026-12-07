.class public Lcom/mimax/ai/engine/Vsrc$Ext;
.super Lcom/mimax/ai/engine/Vsrc;
.source "Vsrc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Vsrc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Ext"
.end annotation


# instance fields
.field public final parent:Lcom/mimax/ai/engine/Vsrc;

.field public final segs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Vsrc$Seg;",
            ">;"
        }
    .end annotation
.end field

.field private final size:J


# direct methods
.method public constructor <init>(Lcom/mimax/ai/engine/Vsrc;Ljava/util/List;J)V
    .locals 0
    .param p1, "parent"    # Lcom/mimax/ai/engine/Vsrc;
    .param p3, "size"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Vsrc;",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Vsrc$Seg;",
            ">;J)V"
        }
    .end annotation

    .line 52
    .local p2, "segs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Vsrc$Seg;>;"
    invoke-direct {p0}, Lcom/mimax/ai/engine/Vsrc;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/engine/Vsrc$Ext;->parent:Lcom/mimax/ai/engine/Vsrc;

    iput-object p2, p0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    iput-wide p3, p0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    return-void
.end method

.method private find(J)I
    .locals 8
    .param p1, "off"    # J

    .line 56
    const/4 v0, 0x0

    .local v0, "lo":I
    iget-object v1, p0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 57
    .local v1, "hi":I
    :goto_0
    if-gt v0, v1, :cond_2

    .line 58
    add-int v2, v0, v1

    ushr-int/lit8 v2, v2, 0x1

    .line 59
    .local v2, "mid":I
    iget-object v3, p0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Vsrc$Seg;

    .line 60
    .local v3, "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    iget-wide v4, v3, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    cmp-long v4, p1, v4

    if-gez v4, :cond_0

    add-int/lit8 v1, v2, -0x1

    goto :goto_1

    :cond_0
    iget-wide v4, v3, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    iget-wide v6, v3, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    add-long/2addr v4, v6

    cmp-long v4, p1, v4

    if-ltz v4, :cond_1

    add-int/lit8 v0, v2, 0x1

    .line 61
    .end local v2    # "mid":I
    .end local v3    # "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    :goto_1
    goto :goto_0

    .line 60
    .restart local v2    # "mid":I
    .restart local v3    # "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    :cond_1
    return v2

    .line 62
    .end local v2    # "mid":I
    .end local v3    # "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    :cond_2
    add-int/lit8 v2, v0, 0x1

    neg-int v2, v2

    return v2
.end method


# virtual methods
.method public readAt(J[BII)V
    .locals 19
    .param p1, "off"    # J
    .param p3, "b"    # [B
    .param p4, "bo"    # I
    .param p5, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v7, p3

    move/from16 v3, p5

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    const/4 v8, 0x1

    if-ltz v4, :cond_6

    if-ltz v3, :cond_6

    int-to-long v4, v3

    add-long/2addr v4, v1

    iget-wide v9, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    cmp-long v4, v4, v9

    if-gtz v4, :cond_6

    move/from16 v11, p4

    move-wide v9, v1

    move v12, v3

    .line 68
    .end local p1    # "off":J
    .end local p4    # "bo":I
    .end local p5    # "len":I
    .local v9, "off":J
    .local v11, "bo":I
    .local v12, "len":I
    :goto_0
    if-lez v12, :cond_5

    .line 69
    invoke-direct {v0, v9, v10}, Lcom/mimax/ai/engine/Vsrc$Ext;->find(J)I

    move-result v13

    .line 70
    .local v13, "i":I
    const/4 v1, 0x0

    if-gez v13, :cond_1

    .line 71
    neg-int v2, v13

    sub-int/2addr v2, v8

    .line 72
    .local v2, "ins":I
    iget-object v3, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    iget-object v3, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Vsrc$Seg;

    iget-wide v3, v3, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    goto :goto_1

    :cond_0
    iget-wide v3, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    .line 73
    .local v3, "next":J
    :goto_1
    int-to-long v5, v12

    sub-long v14, v3, v9

    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    .line 74
    .local v5, "n":I
    add-int v6, v11, v5

    invoke-static {v7, v11, v6, v1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 75
    .end local v2    # "ins":I
    .end local v3    # "next":J
    goto :goto_4

    .line 76
    .end local v5    # "n":I
    :cond_1
    iget-object v2, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/mimax/ai/engine/Vsrc$Seg;

    .line 77
    .local v14, "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    iget-wide v2, v14, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    sub-long v15, v9, v2

    .line 78
    .local v15, "rel":J
    int-to-long v2, v12

    iget-wide v4, v14, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    sub-long/2addr v4, v15

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v6, v2

    .line 79
    .local v6, "n":I
    iget-boolean v2, v14, Lcom/mimax/ai/engine/Vsrc$Seg;->zero:Z

    if-eqz v2, :cond_4

    .line 80
    iget v2, v14, Lcom/mimax/ai/engine/Vsrc$Seg;->fill:I

    if-nez v2, :cond_2

    add-int v2, v11, v6

    invoke-static {v7, v11, v2, v1}, Ljava/util/Arrays;->fill([BIIB)V

    move/from16 v17, v6

    goto :goto_3

    .line 81
    :cond_2
    const/4 v1, 0x0

    .local v1, "k":I
    :goto_2
    if-ge v1, v6, :cond_3

    add-int v2, v11, v1

    iget v3, v14, Lcom/mimax/ai/engine/Vsrc$Seg;->fill:I

    int-to-long v4, v1

    add-long/2addr v4, v15

    const-wide/16 v17, 0x3

    and-long v4, v4, v17

    long-to-int v4, v4

    mul-int/lit8 v4, v4, 0x8

    ushr-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v7, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    move/from16 v17, v6

    .end local v1    # "k":I
    goto :goto_3

    .line 82
    :cond_4
    iget-object v1, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->parent:Lcom/mimax/ai/engine/Vsrc;

    iget-wide v2, v14, Lcom/mimax/ai/engine/Vsrc$Seg;->src:J

    add-long/2addr v2, v15

    move-object/from16 v4, p3

    move v5, v11

    move/from16 v17, v6

    .end local v6    # "n":I
    .local v17, "n":I
    invoke-virtual/range {v1 .. v6}, Lcom/mimax/ai/engine/Vsrc;->readAt(J[BII)V

    .line 84
    .end local v14    # "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    .end local v15    # "rel":J
    :goto_3
    move/from16 v5, v17

    .end local v17    # "n":I
    .restart local v5    # "n":I
    :goto_4
    int-to-long v1, v5

    add-long/2addr v9, v1

    add-int/2addr v11, v5

    sub-int/2addr v12, v5

    .line 85
    .end local v5    # "n":I
    .end local v13    # "i":I
    goto/16 :goto_0

    .line 86
    :cond_5
    return-void

    .line 67
    .end local v9    # "off":J
    .end local v11    # "bo":I
    .end local v12    # "len":I
    .restart local p1    # "off":J
    .restart local p4    # "bo":I
    .restart local p5    # "len":I
    :cond_6
    new-instance v4, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0642\u0631\u0627\u0621\u0629 \u062e\u0627\u0631\u062c \u062d\u062f\u0648\u062f \u0627\u0644\u0645\u0635\u062f\u0631 \u0627\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a (\u0627\u0644\u0625\u0632\u0627\u062d\u0629 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u060c \u0627\u0644\u0637\u0648\u0644 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v8}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v4
.end method

.method public size()J
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    return-wide v0
.end method

.method public writeTo(Ljava/io/RandomAccessFile;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 19
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .param p2, "dstOff"    # J
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p5, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    const/high16 v3, 0x100000

    new-array v3, v3, [B

    .line 91
    .local v3, "buf":[B
    const-wide/16 v4, 0x0

    .line 92
    .local v4, "done":J
    iget-object v6, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->segs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/mimax/ai/engine/Vsrc$Seg;

    .line 93
    .local v11, "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    iget-boolean v6, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->zero:Z

    if-eqz v6, :cond_0

    iget v6, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->fill:I

    if-nez v6, :cond_0

    iget-wide v6, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    add-long/2addr v4, v6

    goto/16 :goto_4

    .line 94
    :cond_0
    iget-boolean v6, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->zero:Z

    if-eqz v6, :cond_5

    .line 95
    iget-wide v6, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    .local v6, "left":J
    const-wide/16 v8, 0x0

    .line 96
    .local v8, "rel":J
    iget-wide v13, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    add-long v13, p2, v13

    invoke-virtual {v1, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 97
    :goto_1
    const-wide/16 v13, 0x0

    cmp-long v13, v6, v13

    if-lez v13, :cond_4

    .line 98
    if-eqz p4, :cond_1

    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 99
    :cond_1
    array-length v13, v3

    int-to-long v13, v13

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    long-to-int v13, v13

    .line 100
    .local v13, "n":I
    const/4 v14, 0x0

    .local v14, "k":I
    :goto_2
    if-ge v14, v13, :cond_2

    iget v15, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->fill:I

    move/from16 v16, v13

    .end local v13    # "n":I
    .local v16, "n":I
    int-to-long v12, v14

    add-long/2addr v12, v8

    const-wide/16 v17, 0x3

    and-long v12, v12, v17

    long-to-int v12, v12

    mul-int/lit8 v12, v12, 0x8

    ushr-int v12, v15, v12

    int-to-byte v12, v12

    aput-byte v12, v3, v14

    add-int/lit8 v14, v14, 0x1

    move/from16 v13, v16

    goto :goto_2

    .end local v16    # "n":I
    .restart local v13    # "n":I
    :cond_2
    move/from16 v16, v13

    .line 101
    .end local v13    # "n":I
    .end local v14    # "k":I
    .restart local v16    # "n":I
    move/from16 v12, v16

    const/4 v13, 0x0

    .end local v16    # "n":I
    .local v12, "n":I
    invoke-virtual {v1, v3, v13, v12}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 102
    int-to-long v13, v12

    sub-long/2addr v6, v13

    int-to-long v13, v12

    add-long/2addr v8, v13

    int-to-long v13, v12

    add-long/2addr v4, v13

    .line 103
    if-eqz v2, :cond_3

    iget-wide v13, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    invoke-interface {v2, v4, v5, v13, v14}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    .line 104
    .end local v12    # "n":I
    :cond_3
    goto :goto_1

    .line 105
    .end local v6    # "left":J
    .end local v8    # "rel":J
    :cond_4
    goto :goto_4

    .line 106
    :cond_5
    const-wide/16 v6, 0x0

    move-wide v12, v4

    move-wide v14, v6

    .end local v4    # "done":J
    .local v12, "done":J
    .local v14, "o":J
    :goto_3
    iget-wide v4, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    cmp-long v4, v14, v4

    if-gez v4, :cond_8

    .line 107
    if-eqz p4, :cond_6

    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 108
    :cond_6
    array-length v4, v3

    int-to-long v4, v4

    iget-wide v6, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    sub-long/2addr v6, v14

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v9, v4

    .line 109
    .local v9, "n":I
    iget-object v4, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->parent:Lcom/mimax/ai/engine/Vsrc;

    iget-wide v5, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->src:J

    add-long/2addr v5, v14

    const/4 v8, 0x0

    move-object v7, v3

    move/from16 v16, v9

    .end local v9    # "n":I
    .restart local v16    # "n":I
    invoke-virtual/range {v4 .. v9}, Lcom/mimax/ai/engine/Vsrc;->readAt(J[BII)V

    .line 110
    iget-wide v4, v11, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    add-long v4, p2, v4

    add-long/2addr v4, v14

    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 111
    move/from16 v4, v16

    const/4 v5, 0x0

    .end local v16    # "n":I
    .local v4, "n":I
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 112
    int-to-long v6, v4

    add-long/2addr v14, v6

    int-to-long v6, v4

    add-long/2addr v12, v6

    .line 113
    if-eqz v2, :cond_7

    iget-wide v6, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    invoke-interface {v2, v12, v13, v6, v7}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    .line 114
    .end local v4    # "n":I
    :cond_7
    goto :goto_3

    .line 106
    :cond_8
    move-wide v4, v12

    .line 116
    .end local v11    # "g":Lcom/mimax/ai/engine/Vsrc$Seg;
    .end local v12    # "done":J
    .end local v14    # "o":J
    .local v4, "done":J
    :goto_4
    goto/16 :goto_0

    .line 117
    :cond_9
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    add-long v8, p2, v8

    cmp-long v6, v6, v8

    if-gez v6, :cond_a

    iget-wide v6, v0, Lcom/mimax/ai/engine/Vsrc$Ext;->size:J

    add-long v6, p2, v6

    invoke-virtual {v1, v6, v7}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 118
    :cond_a
    return-void
.end method
