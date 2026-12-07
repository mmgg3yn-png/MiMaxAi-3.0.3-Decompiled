.class public final Lcom/mimax/ai/engine/Lz4;
.super Ljava/lang/Object;
.source "Lz4.java"


# static fields
.field public static final FRAME_MAGIC:I = 0x184d2204

.field public static final LEGACY_MAGIC:I = 0x184c2102


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decodeBlock([BII[BII)I
    .locals 7
    .param p0, "src"    # [B
    .param p1, "sp"    # I
    .param p2, "send"    # I
    .param p3, "dst"    # [B
    .param p4, "dp"    # I
    .param p5, "dmax"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    nop

    :goto_0
    if-ge p1, p2, :cond_c

    .line 14
    add-int/lit8 v0, p1, 0x1

    .end local p1    # "sp":I
    .local v0, "sp":I
    aget-byte p1, p0, p1

    const/16 v1, 0xff

    and-int/2addr p1, v1

    .local p1, "token":I
    ushr-int/lit8 v2, p1, 0x4

    .line 15
    .local v2, "lit":I
    const-string v3, "\u0643\u062a\u0644\u0629 LZ4 \u062a\u0627\u0644\u0641\u0629"

    const/16 v4, 0xf

    if-ne v2, v4, :cond_2

    :goto_1
    if-ge v0, p2, :cond_1

    add-int/lit8 v5, v0, 0x1

    .end local v0    # "sp":I
    .local v5, "sp":I
    aget-byte v0, p0, v0

    and-int/2addr v0, v1

    .local v0, "s":I
    add-int/2addr v2, v0

    if-eq v0, v1, :cond_0

    move v0, v5

    goto :goto_2

    :cond_0
    move v0, v5

    goto :goto_1

    .end local v5    # "sp":I
    .local v0, "sp":I
    :cond_1
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 16
    :cond_2
    :goto_2
    add-int v5, v0, v2

    if-gt v5, p2, :cond_b

    add-int v5, p4, v2

    if-gt v5, p5, :cond_b

    .line 17
    invoke-static {p0, v0, p3, p4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 18
    add-int/2addr v0, v2

    add-int/2addr p4, v2

    .line 19
    if-lt v0, p2, :cond_3

    move p1, v0

    goto :goto_6

    .line 20
    :cond_3
    add-int/lit8 v5, v0, 0x2

    if-gt v5, p2, :cond_a

    .line 21
    aget-byte v5, p0, v0

    and-int/2addr v5, v1

    add-int/lit8 v6, v0, 0x1

    aget-byte v6, p0, v6

    and-int/2addr v6, v1

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    .line 22
    .local v5, "off":I
    add-int/lit8 v0, v0, 0x2

    .line 23
    if-eqz v5, :cond_9

    if-gt v5, p4, :cond_9

    .line 24
    and-int/lit8 v6, p1, 0xf

    .line 25
    .local v6, "ml":I
    if-ne v6, v4, :cond_6

    :goto_3
    if-ge v0, p2, :cond_5

    add-int/lit8 v4, v0, 0x1

    .end local v0    # "sp":I
    .local v4, "sp":I
    aget-byte v0, p0, v0

    and-int/2addr v0, v1

    .local v0, "s":I
    add-int/2addr v6, v0

    if-eq v0, v1, :cond_4

    move v0, v4

    goto :goto_4

    :cond_4
    move v0, v4

    goto :goto_3

    .end local v4    # "sp":I
    .local v0, "sp":I
    :cond_5
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 26
    :cond_6
    :goto_4
    add-int/lit8 v6, v6, 0x4

    .line 27
    add-int v1, p4, v6

    if-gt v1, p5, :cond_8

    .line 28
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v6, :cond_7

    sub-int v3, p4, v5

    aget-byte v3, p3, v3

    aput-byte v3, p3, p4

    add-int/lit8 p4, p4, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 29
    .end local v1    # "i":I
    .end local v2    # "lit":I
    .end local v5    # "off":I
    .end local v6    # "ml":I
    .end local p1    # "token":I
    :cond_7
    move p1, v0

    goto :goto_0

    .line 27
    .restart local v2    # "lit":I
    .restart local v5    # "off":I
    .restart local v6    # "ml":I
    .restart local p1    # "token":I
    :cond_8
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0643\u062a\u0644\u0629 LZ4 \u062a\u0627\u0644\u0641\u0629 (match)"

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 23
    .end local v6    # "ml":I
    :cond_9
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0643\u062a\u0644\u0629 LZ4 \u062a\u0627\u0644\u0641\u0629 (offset \u063a\u064a\u0631 \u0635\u0627\u0644\u062d)"

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 20
    .end local v5    # "off":I
    :cond_a
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0643\u062a\u0644\u0629 LZ4 \u062a\u0627\u0644\u0641\u0629 (offset)"

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 16
    :cond_b
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0643\u062a\u0644\u0629 LZ4 \u062a\u0627\u0644\u0641\u0629 (literals)"

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 30
    .end local v0    # "sp":I
    .end local v2    # "lit":I
    .local p1, "sp":I
    :cond_c
    :goto_6
    return p4
.end method

.method public static decompress(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 25
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/mimax/ai/engine/Lz4;->u32(Ljava/io/InputStream;Z)I

    move-result v3

    .line 54
    .local v3, "magic":I
    const/4 v4, 0x1

    const v5, 0x184c2102

    if-ne v3, v5, :cond_3

    .line 55
    const/high16 v6, 0x800000

    new-array v6, v6, [B

    .local v6, "dst":[B
    const v7, 0x800400

    new-array v13, v7, [B

    .line 57
    .local v13, "cb":[B
    :goto_0
    invoke-static {v0, v4}, Lcom/mimax/ai/engine/Lz4;->u32(Ljava/io/InputStream;Z)I

    move-result v14

    .line 58
    .local v14, "sz":I
    const/4 v7, -0x2

    if-ne v14, v7, :cond_0

    return-void

    .line 59
    :cond_0
    if-ne v14, v5, :cond_1

    goto :goto_0

    .line 60
    :cond_1
    if-lez v14, :cond_2

    array-length v7, v13

    if-gt v14, v7, :cond_2

    .line 61
    invoke-static {v0, v13, v14}, Lcom/mimax/ai/engine/Lz4;->full(Ljava/io/InputStream;[BI)V

    .line 62
    const/4 v11, 0x0

    array-length v12, v6

    const/4 v8, 0x0

    move-object v7, v13

    move v9, v14

    move-object v10, v6

    invoke-static/range {v7 .. v12}, Lcom/mimax/ai/engine/Lz4;->decodeBlock([BII[BII)I

    move-result v7

    invoke-virtual {v1, v6, v2, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 63
    .end local v14    # "sz":I
    goto :goto_0

    .line 60
    .restart local v14    # "sz":I
    :cond_2
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v4, "\u062d\u062c\u0645 \u0643\u062a\u0644\u0629 LZ4 Legacy \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v2, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2

    .line 65
    .end local v6    # "dst":[B
    .end local v13    # "cb":[B
    .end local v14    # "sz":I
    :cond_3
    const v5, 0x184d2204

    if-ne v3, v5, :cond_15

    .line 66
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->read()I

    move-result v5

    .local v5, "flg":I
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->read()I

    move-result v6

    .line 67
    .local v6, "bd":I
    if-ltz v5, :cond_14

    if-ltz v6, :cond_14

    .line 68
    shr-int/lit8 v7, v5, 0x6

    and-int/lit8 v7, v7, 0x3

    if-ne v7, v4, :cond_13

    .line 69
    shr-int/lit8 v7, v5, 0x5

    and-int/2addr v7, v4

    if-eqz v7, :cond_4

    move v7, v4

    goto :goto_1

    :cond_4
    move v7, v2

    .local v7, "indep":Z
    :goto_1
    shr-int/lit8 v8, v5, 0x4

    and-int/2addr v8, v4

    if-eqz v8, :cond_5

    move v8, v4

    goto :goto_2

    :cond_5
    move v8, v2

    .local v8, "bchk":Z
    :goto_2
    shr-int/lit8 v9, v5, 0x3

    and-int/2addr v9, v4

    if-eqz v9, :cond_6

    move v9, v4

    goto :goto_3

    :cond_6
    move v9, v2

    .local v9, "csize":Z
    :goto_3
    shr-int/lit8 v10, v5, 0x2

    and-int/2addr v10, v4

    if-eqz v10, :cond_7

    move v10, v4

    goto :goto_4

    :cond_7
    move v10, v2

    .line 70
    .local v10, "cchk":Z
    :goto_4
    and-int/lit8 v11, v5, 0x1

    if-nez v11, :cond_12

    .line 72
    shr-int/lit8 v11, v6, 0x4

    and-int/lit8 v11, v11, 0x7

    packed-switch v11, :pswitch_data_0

    .line 77
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u062d\u062c\u0645 \u0643\u062a\u0644\u0629 LZ4 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :pswitch_0
    const/high16 v11, 0x400000

    .local v11, "bmax":I
    goto :goto_5

    .line 75
    .end local v11    # "bmax":I
    :pswitch_1
    const/high16 v11, 0x100000

    .restart local v11    # "bmax":I
    goto :goto_5

    .line 74
    .end local v11    # "bmax":I
    :pswitch_2
    const/high16 v11, 0x40000

    .restart local v11    # "bmax":I
    goto :goto_5

    .line 73
    .end local v11    # "bmax":I
    :pswitch_3
    const/high16 v11, 0x10000

    .line 79
    .restart local v11    # "bmax":I
    :goto_5
    const/16 v12, 0x8

    new-array v13, v12, [B

    .line 80
    .local v13, "skip":[B
    if-eqz v9, :cond_8

    invoke-static {v0, v13, v12}, Lcom/mimax/ai/engine/Lz4;->full(Ljava/io/InputStream;[BI)V

    .line 81
    :cond_8
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->read()I

    .line 82
    const/high16 v12, 0x10000

    add-int v14, v11, v12

    new-array v14, v14, [B

    .local v14, "win":[B
    add-int/lit8 v15, v11, 0x10

    new-array v15, v15, [B

    .line 83
    .local v15, "cb":[B
    const/16 v16, 0x0

    .line 85
    .local v16, "dp":I
    :goto_6
    invoke-static {v0, v2}, Lcom/mimax/ai/engine/Lz4;->u32(Ljava/io/InputStream;Z)I

    move-result v21

    .line 86
    .local v21, "bsz":I
    const/4 v4, 0x4

    if-nez v21, :cond_a

    .line 99
    .end local v21    # "bsz":I
    if-eqz v10, :cond_9

    invoke-static {v0, v13, v4}, Lcom/mimax/ai/engine/Lz4;->full(Ljava/io/InputStream;[BI)V

    .line 100
    :cond_9
    return-void

    .line 87
    .restart local v21    # "bsz":I
    :cond_a
    const/high16 v17, -0x80000000

    and-int v17, v21, v17

    if-eqz v17, :cond_b

    const/16 v17, 0x1

    goto :goto_7

    :cond_b
    move/from16 v17, v2

    :goto_7
    move/from16 v22, v17

    .line 88
    .local v22, "unc":Z
    const v17, 0x7fffffff

    and-int v12, v21, v17

    .line 89
    .local v12, "len":I
    if-gt v12, v11, :cond_11

    .line 90
    invoke-static {v0, v15, v12}, Lcom/mimax/ai/engine/Lz4;->full(Ljava/io/InputStream;[BI)V

    .line 91
    if-eqz v8, :cond_c

    invoke-static {v0, v13, v4}, Lcom/mimax/ai/engine/Lz4;->full(Ljava/io/InputStream;[BI)V

    .line 92
    :cond_c
    if-eqz v7, :cond_d

    const/16 v16, 0x0

    :cond_d
    move/from16 v4, v16

    .line 93
    .end local v16    # "dp":I
    .local v4, "dp":I
    move/from16 v23, v4

    .line 94
    .local v23, "start":I
    if-eqz v22, :cond_e

    invoke-static {v15, v2, v14, v4, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v16, v4, v12

    move-object/from16 v24, v15

    move/from16 v2, v16

    .local v16, "end":I
    goto :goto_8

    .line 95
    .end local v16    # "end":I
    :cond_e
    const/16 v16, 0x0

    array-length v2, v14

    move-object/from16 v24, v15

    .end local v15    # "cb":[B
    .local v24, "cb":[B
    move/from16 v17, v12

    move-object/from16 v18, v14

    move/from16 v19, v4

    move/from16 v20, v2

    invoke-static/range {v15 .. v20}, Lcom/mimax/ai/engine/Lz4;->decodeBlock([BII[BII)I

    move-result v16

    move/from16 v2, v16

    .line 96
    .local v2, "end":I
    :goto_8
    move/from16 v15, v23

    .end local v23    # "start":I
    .local v15, "start":I
    sub-int v0, v2, v15

    invoke-virtual {v1, v14, v15, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 97
    if-nez v7, :cond_10

    const/high16 v0, 0x10000

    if-le v2, v0, :cond_f

    sub-int v1, v2, v0

    move/from16 v16, v2

    const/4 v2, 0x0

    .end local v2    # "end":I
    .restart local v16    # "end":I
    invoke-static {v14, v1, v14, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/high16 v1, 0x10000

    move/from16 v16, v1

    .end local v16    # "end":I
    .local v1, "end":I
    goto :goto_9

    .end local v1    # "end":I
    .restart local v2    # "end":I
    :cond_f
    move/from16 v16, v2

    const/4 v2, 0x0

    .end local v2    # "end":I
    .restart local v16    # "end":I
    :goto_9
    move/from16 v1, v16

    .end local v4    # "dp":I
    .local v1, "dp":I
    goto :goto_a

    .end local v1    # "dp":I
    .end local v16    # "end":I
    .restart local v2    # "end":I
    .restart local v4    # "dp":I
    :cond_10
    move/from16 v16, v2

    const/high16 v0, 0x10000

    const/4 v2, 0x0

    .end local v2    # "end":I
    .restart local v16    # "end":I
    move/from16 v16, v4

    .line 98
    .end local v4    # "dp":I
    .end local v12    # "len":I
    .end local v15    # "start":I
    .end local v21    # "bsz":I
    .end local v22    # "unc":Z
    .local v16, "dp":I
    :goto_a
    move-object/from16 v1, p1

    move v12, v0

    move-object/from16 v15, v24

    const/4 v4, 0x1

    move-object/from16 v0, p0

    goto :goto_6

    .line 89
    .end local v24    # "cb":[B
    .restart local v12    # "len":I
    .local v15, "cb":[B
    .restart local v21    # "bsz":I
    .restart local v22    # "unc":Z
    :cond_11
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0643\u062a\u0644\u0629 LZ4 \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0639\u0644\u0646"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    .end local v11    # "bmax":I
    .end local v12    # "len":I
    .end local v13    # "skip":[B
    .end local v14    # "win":[B
    .end local v15    # "cb":[B
    .end local v16    # "dp":I
    .end local v21    # "bsz":I
    .end local v22    # "unc":Z
    :cond_12
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v1, "LZ4 \u0645\u0639 \u0642\u0627\u0645\u0648\u0633 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    .end local v7    # "indep":Z
    .end local v8    # "bchk":Z
    .end local v9    # "csize":Z
    .end local v10    # "cchk":Z
    :cond_13
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v1, "\u0625\u0635\u062f\u0627\u0631 LZ4 Frame \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 67
    :cond_14
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u062a\u0631\u0648\u064a\u0633\u0629 LZ4 \u0645\u0628\u062a\u0648\u0631\u0629"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 65
    .end local v5    # "flg":I
    .end local v6    # "bd":I
    :cond_15
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0644\u064a\u0633\u062a \u0628\u064a\u0627\u0646\u0627\u062a LZ4"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static full(Ljava/io/InputStream;[BI)V
    .locals 5
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "b"    # [B
    .param p2, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    const/4 v0, 0x0

    .line 43
    .local v0, "o":I
    :goto_0
    if-ge v0, p2, :cond_1

    sub-int v1, p2, v0

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .local v1, "r":I
    if-ltz v1, :cond_0

    add-int/2addr v0, v1

    .end local v1    # "r":I
    goto :goto_0

    .restart local v1    # "r":I
    :cond_0
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0628\u064a\u0627\u0646\u0627\u062a LZ4 \u0645\u0628\u062a\u0648\u0631\u0629"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v2

    .line 44
    .end local v1    # "r":I
    :cond_1
    return-void
.end method

.method public static isLz4([B)Z
    .locals 4
    .param p0, "h"    # [B

    .line 47
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 48
    :cond_0
    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v0, v3

    const/4 v3, 0x2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v0, v3

    const/4 v3, 0x3

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v0, v3

    .line 49
    .local v0, "m":I
    const v3, 0x184d2204

    if-eq v0, v3, :cond_1

    const v3, 0x184c2102

    if-ne v0, v3, :cond_2

    :cond_1
    move v2, v1

    :cond_2
    return v2
.end method

.method static u32(Ljava/io/InputStream;Z)I
    .locals 7
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "eofOk"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 35
    .local v0, "b0":I
    const/4 v1, 0x1

    const-string v2, "\u0628\u064a\u0627\u0646\u0627\u062a LZ4 \u0645\u0628\u062a\u0648\u0631\u0629"

    if-gez v0, :cond_1

    if-eqz p1, :cond_0

    const/4 v1, -0x2

    return v1

    :cond_0
    new-instance v3, Lcom/mimax/ai/engine/Io$Corrupt;

    invoke-direct {v3, v2, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v3

    .line 36
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    .local v3, "b1":I
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v4

    .local v4, "b2":I
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v5

    .line 37
    .local v5, "b3":I
    or-int v6, v3, v4

    or-int/2addr v6, v5

    if-ltz v6, :cond_2

    .line 38
    shl-int/lit8 v1, v3, 0x8

    or-int/2addr v1, v0

    shl-int/lit8 v2, v4, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v5, 0x18

    or-int/2addr v1, v2

    return v1

    .line 37
    :cond_2
    new-instance v6, Lcom/mimax/ai/engine/Io$Corrupt;

    invoke-direct {v6, v2, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v6
.end method
