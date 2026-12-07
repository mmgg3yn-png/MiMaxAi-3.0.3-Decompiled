.class public final Lcom/mimax/ai/engine/Sparse;
.super Ljava/lang/Object;
.source "Sparse.java"


# static fields
.field static final CRC32:I = 0xcac4

.field static final DONT_CARE:I = 0xcac3

.field static final FILL:I = 0xcac2

.field public static final MAGIC:I = -0x12d900c6

.field static final RAW:I = 0xcac1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static classify([BI[I)I
    .locals 7
    .param p0, "b"    # [B
    .param p1, "n"    # I
    .param p2, "fillOut"    # [I

    .line 97
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    const/4 v3, 0x2

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v1, v4

    const/4 v4, 0x3

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    or-int/2addr v1, v4

    .line 98
    .local v1, "w":I
    const/4 v4, 0x4

    .local v4, "i":I
    :goto_0
    if-ge v4, p1, :cond_1

    .line 99
    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v4, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    add-int/lit8 v6, v4, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v5, v6

    add-int/lit8 v6, v4, 0x3

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v5, v6

    .line 100
    .local v5, "x":I
    if-eq v5, v1, :cond_0

    return v3

    .line 98
    .end local v5    # "x":I
    :cond_0
    add-int/lit8 v4, v4, 0x4

    goto :goto_0

    .line 102
    .end local v4    # "i":I
    :cond_1
    aput v1, p2, v0

    .line 103
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    return v0
.end method

.method public static fromRaw(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J
    .locals 44
    .param p0, "raw"    # Ljava/io/File;
    .param p1, "out"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 109
    const/16 v4, 0x1000

    .line 110
    .local v4, "blk":I
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v5

    .local v5, "size":J
    const-wide/16 v7, 0x1000

    add-long v9, v5, v7

    const-wide/16 v11, 0x1

    sub-long/2addr v9, v11

    div-long/2addr v9, v7

    .line 111
    .local v9, "blocks":J
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    .line 112
    .local v13, "dir":Ljava/io/File;
    if-eqz v13, :cond_0

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    .line 113
    :cond_0
    invoke-static {v13, v5, v6}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 114
    const/4 v14, 0x0

    .line 116
    .local v14, "ok":Z
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v0

    .line 117
    .local v15, "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v11, "r"

    invoke-direct {v0, v1, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v12, v0

    .line 118
    .local v12, "r":Ljava/io/RandomAccessFile;
    const/16 v0, 0x1000

    :try_start_0
    new-array v7, v0, [B

    .line 119
    .local v7, "b":[B
    const/4 v8, 0x1

    new-array v0, v8, [I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_18

    .line 120
    .local v0, "fv":[I
    const-wide/16 v21, -0x1

    .local v21, "curType":J
    const-wide/16 v23, 0x0

    .local v23, "curFill":J
    const-wide/16 v25, 0x0

    .line 121
    .local v25, "curCnt":J
    const-wide/16 v27, 0x0

    .local v27, "i":J
    :goto_0
    cmp-long v29, v27, v9

    const-wide/16 v30, 0x2

    const-wide/32 v33, 0xcac1

    move-wide/from16 v36, v9

    .end local v9    # "blocks":J
    .local v36, "blocks":J
    if-gez v29, :cond_9

    .line 122
    if-eqz p3, :cond_1

    :try_start_1
    invoke-virtual/range {p3 .. p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 123
    :cond_1
    const-wide/16 v8, 0x1000

    mul-long v18, v27, v8

    move-object/from16 v29, v11

    sub-long v10, v5, v18

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v8, v10

    .line 124
    .local v8, "n":I
    const/4 v9, 0x0

    invoke-static {v7, v9}, Ljava/util/Arrays;->fill([BB)V

    .line 125
    invoke-virtual {v12, v7, v9, v8}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 126
    const/16 v9, 0x1000

    invoke-static {v7, v9, v0}, Lcom/mimax/ai/engine/Sparse;->classify([BI[I)I

    move-result v10

    move v9, v10

    .line 127
    .local v9, "k":I
    const/4 v10, 0x2

    if-ne v9, v10, :cond_2

    move-wide/from16 v41, v33

    goto :goto_1

    :cond_2
    const-wide/32 v41, 0xcac2

    .local v41, "type":J
    :goto_1
    if-ne v9, v10, :cond_3

    const-wide/16 v10, 0x0

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    aget v10, v0, v11

    int-to-long v10, v10

    .line 128
    .local v10, "fill":J
    :goto_2
    const-wide/16 v39, 0x0

    cmp-long v43, v25, v39

    if-lez v43, :cond_5

    cmp-long v43, v21, v41

    if-nez v43, :cond_5

    cmp-long v33, v41, v33

    if-nez v33, :cond_4

    const-wide/32 v33, 0x100000

    cmp-long v33, v25, v33

    if-gez v33, :cond_5

    goto :goto_3

    :cond_4
    cmp-long v33, v23, v10

    if-nez v33, :cond_5

    :goto_3
    const/16 v33, 0x1

    goto :goto_4

    :cond_5
    const/16 v33, 0x0

    .line 129
    .local v33, "same":Z
    :goto_4
    if-eqz v33, :cond_6

    const-wide/16 v16, 0x1

    add-long v25, v25, v16

    move-object/from16 v43, v0

    goto :goto_6

    .line 131
    :cond_6
    const-wide/16 v39, 0x0

    cmp-long v34, v25, v39

    if-lez v34, :cond_7

    move-object/from16 v43, v0

    const/4 v0, 0x3

    .end local v0    # "fv":[I
    .local v43, "fv":[I
    new-array v0, v0, [J

    const/16 v34, 0x0

    aput-wide v21, v0, v34

    const/16 v32, 0x1

    aput-wide v25, v0, v32

    const/16 v34, 0x2

    aput-wide v23, v0, v34

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .end local v43    # "fv":[I
    .restart local v0    # "fv":[I
    :cond_7
    move-object/from16 v43, v0

    .line 132
    .end local v0    # "fv":[I
    .restart local v43    # "fv":[I
    :goto_5
    move-wide/from16 v21, v41

    move-wide/from16 v23, v10

    const-wide/16 v25, 0x1

    .line 134
    :goto_6
    if-eqz v3, :cond_8

    const-wide/16 v34, 0x3ff

    and-long v34, v27, v34

    const-wide/16 v38, 0x0

    cmp-long v0, v34, v38

    if-nez v0, :cond_8

    move-object v0, v7

    move/from16 v35, v8

    const-wide/16 v18, 0x1000

    .end local v7    # "b":[B
    .end local v8    # "n":I
    .local v0, "b":[B
    .local v35, "n":I
    mul-long v7, v27, v18

    move/from16 v38, v9

    move-wide/from16 v39, v10

    .end local v9    # "k":I
    .end local v10    # "fill":J
    .local v38, "k":I
    .local v39, "fill":J
    mul-long v9, v5, v30

    invoke-interface {v3, v7, v8, v9, v10}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    goto :goto_7

    .end local v0    # "b":[B
    .end local v35    # "n":I
    .end local v38    # "k":I
    .end local v39    # "fill":J
    .restart local v7    # "b":[B
    .restart local v8    # "n":I
    .restart local v9    # "k":I
    .restart local v10    # "fill":J
    :cond_8
    move-object v0, v7

    move/from16 v35, v8

    move/from16 v38, v9

    move-wide/from16 v39, v10

    .line 121
    .end local v7    # "b":[B
    .end local v8    # "n":I
    .end local v9    # "k":I
    .end local v10    # "fill":J
    .end local v33    # "same":Z
    .end local v41    # "type":J
    .restart local v0    # "b":[B
    :goto_7
    const-wide/16 v7, 0x1

    add-long v27, v27, v7

    move-object v7, v0

    move-object/from16 v11, v29

    move-wide/from16 v9, v36

    move-object/from16 v0, v43

    const/4 v8, 0x1

    goto/16 :goto_0

    .line 117
    .end local v0    # "b":[B
    .end local v21    # "curType":J
    .end local v23    # "curFill":J
    .end local v25    # "curCnt":J
    .end local v27    # "i":J
    .end local v43    # "fv":[I
    :catchall_0
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-object v8, v13

    move/from16 v29, v14

    move-object v2, v0

    goto/16 :goto_1a

    .line 121
    .local v0, "fv":[I
    .restart local v7    # "b":[B
    .restart local v21    # "curType":J
    .restart local v23    # "curFill":J
    .restart local v25    # "curCnt":J
    .restart local v27    # "i":J
    :cond_9
    move-object/from16 v43, v0

    move-object v0, v7

    move-object/from16 v29, v11

    .line 136
    .end local v7    # "b":[B
    .end local v27    # "i":J
    .local v0, "b":[B
    .restart local v43    # "fv":[I
    const-wide/16 v8, 0x0

    cmp-long v10, v25, v8

    if-lez v10, :cond_a

    const/4 v8, 0x3

    new-array v8, v8, [J

    const/4 v9, 0x0

    aput-wide v21, v8, v9

    const/4 v9, 0x1

    aput-wide v25, v8, v9

    const/4 v7, 0x2

    aput-wide v23, v8, v7

    invoke-interface {v15, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    .end local v0    # "b":[B
    .end local v21    # "curType":J
    .end local v23    # "curFill":J
    .end local v25    # "curCnt":J
    .end local v43    # "fv":[I
    :cond_a
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V

    .line 139
    .end local v12    # "r":Ljava/io/RandomAccessFile;
    :try_start_2
    new-instance v0, Ljava/io/RandomAccessFile;

    move-object/from16 v8, v29

    invoke-direct {v0, v1, v8}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_17

    move-object v8, v0

    .line 140
    .local v8, "r":Ljava/io/RandomAccessFile;
    :try_start_3
    new-instance v0, Ljava/io/DataOutputStream;

    new-instance v9, Ljava/io/BufferedOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v11, 0x100000

    invoke-direct {v9, v10, v11}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v0, v9}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_14

    move-object v9, v0

    .line 141
    .local v9, "o":Ljava/io/DataOutputStream;
    const/16 v0, 0x1c

    :try_start_4
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    sget-object v12, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v10, v12}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 142
    .local v10, "h":Ljava/nio/ByteBuffer;
    const v12, -0x12d900c6

    invoke-virtual {v10, v12}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v12

    const/4 v7, 0x1

    invoke-virtual {v12, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v12

    const/4 v7, 0x0

    invoke-virtual {v12, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v7, 0xc

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 143
    const/16 v12, 0x1000

    invoke-virtual {v0, v12}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_11

    move-object v12, v8

    move-wide/from16 v7, v36

    .end local v8    # "r":Ljava/io/RandomAccessFile;
    .end local v36    # "blocks":J
    .local v7, "blocks":J
    .restart local v12    # "r":Ljava/io/RandomAccessFile;
    long-to-int v11, v7

    :try_start_5
    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 144
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 145
    const-wide/16 v20, 0x0

    .line 146
    .local v20, "done":J
    const/high16 v0, 0x100000

    new-array v0, v0, [B

    .line 147
    .local v0, "buf":[B
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_8
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v17
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_10

    if-eqz v17, :cond_15

    :try_start_6
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, [J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    .line 148
    .local v17, "ch":[J
    if-eqz p3, :cond_b

    :try_start_7
    invoke-virtual/range {p3 .. p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_9

    .line 139
    .end local v0    # "buf":[B
    .end local v10    # "h":Ljava/nio/ByteBuffer;
    .end local v17    # "ch":[J
    .end local v20    # "done":J
    :catchall_1
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-wide/from16 v36, v7

    move-object v7, v12

    move-object v8, v13

    move/from16 v29, v14

    move-object v2, v0

    goto/16 :goto_15

    .line 149
    .restart local v0    # "buf":[B
    .restart local v10    # "h":Ljava/nio/ByteBuffer;
    .restart local v17    # "ch":[J
    .restart local v20    # "done":J
    :cond_b
    :goto_9
    const/16 v22, 0x0

    :try_start_8
    aget-wide v23, v17, v22
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    cmp-long v22, v23, v33

    if-nez v22, :cond_c

    const/16 v22, 0x1

    goto :goto_a

    :cond_c
    const/16 v22, 0x0

    .line 150
    .local v22, "isRaw":Z
    :goto_a
    if-eqz v22, :cond_d

    const/16 v23, 0x1

    :try_start_9
    aget-wide v24, v17, v23
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    const-wide/16 v18, 0x1000

    mul-long v24, v24, v18

    goto :goto_b

    :cond_d
    const-wide/16 v24, 0x4

    :goto_b
    move-wide/from16 v23, v24

    .line 151
    .local v23, "dataLen":J
    if-eqz v22, :cond_e

    const/16 v25, 0xc

    goto :goto_c

    :cond_e
    const/16 v25, 0x10

    :goto_c
    :try_start_a
    invoke-static/range {v25 .. v25}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_b

    move/from16 v25, v4

    .end local v4    # "blk":I
    .local v25, "blk":I
    :try_start_b
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 152
    .local v1, "ch0":Ljava/nio/ByteBuffer;
    move-object/from16 v26, v10

    move-object/from16 v27, v11

    const/4 v4, 0x0

    .end local v10    # "h":Ljava/nio/ByteBuffer;
    .local v26, "h":Ljava/nio/ByteBuffer;
    aget-wide v10, v17, v4

    long-to-int v10, v10

    int-to-short v10, v10

    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v10
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    move-object/from16 v28, v12

    const/4 v4, 0x1

    .end local v12    # "r":Ljava/io/RandomAccessFile;
    .local v28, "r":Ljava/io/RandomAccessFile;
    :try_start_c
    aget-wide v11, v17, v4

    long-to-int v4, v11

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    const-wide/16 v10, 0xc

    add-long v10, v23, v10

    long-to-int v10, v10

    invoke-virtual {v4, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 153
    if-nez v22, :cond_f

    const/4 v4, 0x2

    :try_start_d
    aget-wide v10, v17, v4

    long-to-int v10, v10

    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    goto :goto_d

    .line 139
    .end local v0    # "buf":[B
    .end local v1    # "ch0":Ljava/nio/ByteBuffer;
    .end local v17    # "ch":[J
    .end local v20    # "done":J
    .end local v22    # "isRaw":Z
    .end local v23    # "dataLen":J
    .end local v26    # "h":Ljava/nio/ByteBuffer;
    :catchall_2
    move-exception v0

    move-object v1, v2

    move-wide/from16 v36, v7

    move-object v8, v13

    move/from16 v29, v14

    move-object/from16 v7, v28

    move-object v2, v0

    goto/16 :goto_15

    .line 153
    .restart local v0    # "buf":[B
    .restart local v1    # "ch0":Ljava/nio/ByteBuffer;
    .restart local v17    # "ch":[J
    .restart local v20    # "done":J
    .restart local v22    # "isRaw":Z
    .restart local v23    # "dataLen":J
    .restart local v26    # "h":Ljava/nio/ByteBuffer;
    :cond_f
    const/4 v4, 0x2

    .line 154
    :goto_d
    :try_start_e
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/DataOutputStream;->write([B)V

    .line 155
    if-eqz v22, :cond_14

    .line 156
    const/4 v10, 0x1

    aget-wide v11, v17, v10
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    const-wide/16 v18, 0x1000

    mul-long v11, v11, v18

    move-object v10, v13

    move/from16 v29, v14

    move-wide/from16 v13, v20

    .line 157
    .end local v14    # "ok":Z
    .end local v20    # "done":J
    .local v10, "dir":Ljava/io/File;
    .local v11, "left":J
    .local v13, "done":J
    .local v29, "ok":Z
    :goto_e
    const-wide/16 v20, 0x0

    cmp-long v35, v11, v20

    if-lez v35, :cond_13

    .line 158
    if-eqz p3, :cond_10

    :try_start_f
    invoke-virtual/range {p3 .. p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    goto :goto_f

    .line 139
    .end local v0    # "buf":[B
    .end local v1    # "ch0":Ljava/nio/ByteBuffer;
    .end local v11    # "left":J
    .end local v13    # "done":J
    .end local v17    # "ch":[J
    .end local v22    # "isRaw":Z
    .end local v23    # "dataLen":J
    .end local v26    # "h":Ljava/nio/ByteBuffer;
    :catchall_3
    move-exception v0

    move-object v1, v2

    move-wide/from16 v36, v7

    move-object v8, v10

    move-object/from16 v7, v28

    move-object v2, v0

    goto/16 :goto_15

    .line 159
    .restart local v0    # "buf":[B
    .restart local v1    # "ch0":Ljava/nio/ByteBuffer;
    .restart local v11    # "left":J
    .restart local v13    # "done":J
    .restart local v17    # "ch":[J
    .restart local v22    # "isRaw":Z
    .restart local v23    # "dataLen":J
    .restart local v26    # "h":Ljava/nio/ByteBuffer;
    :cond_10
    :goto_f
    :try_start_10
    array-length v4, v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    move-wide/from16 v36, v7

    .end local v7    # "blocks":J
    .restart local v36    # "blocks":J
    int-to-long v7, v4

    :try_start_11
    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v4, v7

    .line 160
    .local v4, "n":I
    const/4 v7, 0x0

    invoke-static {v0, v7, v4, v7}, Ljava/util/Arrays;->fill([BIIB)V

    .line 161
    int-to-long v7, v4

    move-object/from16 v35, v1

    .end local v1    # "ch0":Ljava/nio/ByteBuffer;
    .local v35, "ch0":Ljava/nio/ByteBuffer;
    sub-long v1, v5, v13

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 162
    .local v1, "avail":J
    cmp-long v20, v1, v7

    if-lez v20, :cond_11

    move-object/from16 v7, v28

    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .local v7, "r":Ljava/io/RandomAccessFile;
    :try_start_12
    invoke-virtual {v7, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    long-to-int v8, v1

    move-wide/from16 v20, v1

    const/4 v1, 0x0

    .end local v1    # "avail":J
    .local v20, "avail":J
    invoke-virtual {v7, v0, v1, v8}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    goto :goto_10

    .line 139
    .end local v0    # "buf":[B
    .end local v4    # "n":I
    .end local v11    # "left":J
    .end local v13    # "done":J
    .end local v17    # "ch":[J
    .end local v20    # "avail":J
    .end local v22    # "isRaw":Z
    .end local v23    # "dataLen":J
    .end local v26    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "ch0":Ljava/nio/ByteBuffer;
    :catchall_4
    move-exception v0

    move-object/from16 v1, p1

    move-object v2, v0

    move-object v8, v10

    goto/16 :goto_15

    .line 162
    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .restart local v0    # "buf":[B
    .restart local v1    # "avail":J
    .restart local v4    # "n":I
    .restart local v11    # "left":J
    .restart local v13    # "done":J
    .restart local v17    # "ch":[J
    .restart local v22    # "isRaw":Z
    .restart local v23    # "dataLen":J
    .restart local v26    # "h":Ljava/nio/ByteBuffer;
    .restart local v28    # "r":Ljava/io/RandomAccessFile;
    .restart local v35    # "ch0":Ljava/nio/ByteBuffer;
    :cond_11
    move-wide/from16 v20, v1

    move-object/from16 v7, v28

    const/4 v1, 0x0

    .line 163
    .end local v1    # "avail":J
    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .restart local v7    # "r":Ljava/io/RandomAccessFile;
    .restart local v20    # "avail":J
    :goto_10
    :try_start_13
    invoke-virtual {v9, v0, v1, v4}, Ljava/io/DataOutputStream;->write([BII)V

    .line 164
    int-to-long v1, v4

    add-long/2addr v13, v1

    int-to-long v1, v4

    sub-long/2addr v11, v1

    .line 165
    if-eqz v3, :cond_12

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    add-long/2addr v1, v5

    move-object v8, v10

    move-wide/from16 v41, v11

    .end local v10    # "dir":Ljava/io/File;
    .end local v11    # "left":J
    .local v8, "dir":Ljava/io/File;
    .local v41, "left":J
    mul-long v10, v5, v30

    :try_start_14
    invoke-interface {v3, v1, v2, v10, v11}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    goto :goto_11

    .end local v8    # "dir":Ljava/io/File;
    .end local v41    # "left":J
    .restart local v10    # "dir":Ljava/io/File;
    .restart local v11    # "left":J
    :cond_12
    move-object v8, v10

    move-wide/from16 v41, v11

    .line 166
    .end local v4    # "n":I
    .end local v10    # "dir":Ljava/io/File;
    .end local v11    # "left":J
    .end local v20    # "avail":J
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v41    # "left":J
    :goto_11
    move-object/from16 v2, p1

    move-object/from16 v28, v7

    move-object v10, v8

    move-object/from16 v1, v35

    move-wide/from16 v7, v36

    move-wide/from16 v11, v41

    const/4 v4, 0x2

    goto :goto_e

    .line 139
    .end local v0    # "buf":[B
    .end local v8    # "dir":Ljava/io/File;
    .end local v13    # "done":J
    .end local v17    # "ch":[J
    .end local v22    # "isRaw":Z
    .end local v23    # "dataLen":J
    .end local v26    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "ch0":Ljava/nio/ByteBuffer;
    .end local v41    # "left":J
    .restart local v10    # "dir":Ljava/io/File;
    :catchall_5
    move-exception v0

    move-object v8, v10

    move-object/from16 v1, p1

    move-object v2, v0

    .end local v10    # "dir":Ljava/io/File;
    .restart local v8    # "dir":Ljava/io/File;
    goto/16 :goto_15

    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .end local v8    # "dir":Ljava/io/File;
    .restart local v10    # "dir":Ljava/io/File;
    .restart local v28    # "r":Ljava/io/RandomAccessFile;
    :catchall_6
    move-exception v0

    move-object v8, v10

    move-object/from16 v7, v28

    move-object/from16 v1, p1

    move-object v2, v0

    .end local v10    # "dir":Ljava/io/File;
    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .restart local v7    # "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    goto/16 :goto_15

    .end local v8    # "dir":Ljava/io/File;
    .end local v36    # "blocks":J
    .local v7, "blocks":J
    .restart local v10    # "dir":Ljava/io/File;
    .restart local v28    # "r":Ljava/io/RandomAccessFile;
    :catchall_7
    move-exception v0

    move-wide/from16 v36, v7

    move-object v8, v10

    move-object/from16 v7, v28

    move-object/from16 v1, p1

    move-object v2, v0

    .end local v10    # "dir":Ljava/io/File;
    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v36    # "blocks":J
    goto/16 :goto_15

    .line 157
    .end local v8    # "dir":Ljava/io/File;
    .end local v36    # "blocks":J
    .restart local v0    # "buf":[B
    .local v1, "ch0":Ljava/nio/ByteBuffer;
    .local v7, "blocks":J
    .restart local v10    # "dir":Ljava/io/File;
    .restart local v11    # "left":J
    .restart local v13    # "done":J
    .restart local v17    # "ch":[J
    .restart local v22    # "isRaw":Z
    .restart local v23    # "dataLen":J
    .restart local v26    # "h":Ljava/nio/ByteBuffer;
    .restart local v28    # "r":Ljava/io/RandomAccessFile;
    :cond_13
    move-object/from16 v35, v1

    move-wide/from16 v36, v7

    move-object v8, v10

    move-object/from16 v7, v28

    .line 167
    .end local v1    # "ch0":Ljava/nio/ByteBuffer;
    .end local v10    # "dir":Ljava/io/File;
    .end local v11    # "left":J
    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v35    # "ch0":Ljava/nio/ByteBuffer;
    .restart local v36    # "blocks":J
    move-wide/from16 v20, v13

    const/4 v1, 0x1

    goto :goto_12

    .end local v8    # "dir":Ljava/io/File;
    .end local v29    # "ok":Z
    .end local v35    # "ch0":Ljava/nio/ByteBuffer;
    .end local v36    # "blocks":J
    .restart local v1    # "ch0":Ljava/nio/ByteBuffer;
    .local v7, "blocks":J
    .local v13, "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    .local v20, "done":J
    .restart local v28    # "r":Ljava/io/RandomAccessFile;
    :cond_14
    move-object/from16 v35, v1

    move-wide/from16 v36, v7

    move-object v8, v13

    move/from16 v29, v14

    move-object/from16 v7, v28

    .end local v1    # "ch0":Ljava/nio/ByteBuffer;
    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v29    # "ok":Z
    .restart local v35    # "ch0":Ljava/nio/ByteBuffer;
    .restart local v36    # "blocks":J
    const/4 v1, 0x1

    aget-wide v10, v17, v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    const-wide/16 v12, 0x1000

    mul-long/2addr v10, v12

    add-long v20, v20, v10

    .line 168
    .end local v17    # "ch":[J
    .end local v22    # "isRaw":Z
    .end local v23    # "dataLen":J
    .end local v35    # "ch0":Ljava/nio/ByteBuffer;
    :goto_12
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v12, v7

    move-object v13, v8

    move/from16 v4, v25

    move-object/from16 v10, v26

    move-object/from16 v11, v27

    move/from16 v14, v29

    move-wide/from16 v7, v36

    goto/16 :goto_8

    .line 139
    .end local v0    # "buf":[B
    .end local v20    # "done":J
    .end local v26    # "h":Ljava/nio/ByteBuffer;
    :catchall_8
    move-exception v0

    move-object/from16 v1, p1

    move-object v2, v0

    goto/16 :goto_15

    .end local v8    # "dir":Ljava/io/File;
    .end local v29    # "ok":Z
    .end local v36    # "blocks":J
    .local v7, "blocks":J
    .restart local v13    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    .restart local v28    # "r":Ljava/io/RandomAccessFile;
    :catchall_9
    move-exception v0

    move-wide/from16 v36, v7

    move-object v8, v13

    move/from16 v29, v14

    move-object/from16 v7, v28

    move-object/from16 v1, p1

    move-object v2, v0

    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .end local v28    # "r":Ljava/io/RandomAccessFile;
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v29    # "ok":Z
    .restart local v36    # "blocks":J
    goto/16 :goto_15

    .end local v8    # "dir":Ljava/io/File;
    .end local v29    # "ok":Z
    .end local v36    # "blocks":J
    .local v7, "blocks":J
    .restart local v12    # "r":Ljava/io/RandomAccessFile;
    .restart local v13    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    :catchall_a
    move-exception v0

    move-wide/from16 v36, v7

    move-object v7, v12

    move-object v8, v13

    move/from16 v29, v14

    move-object/from16 v1, p1

    move-object v2, v0

    .end local v12    # "r":Ljava/io/RandomAccessFile;
    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v29    # "ok":Z
    .restart local v36    # "blocks":J
    goto/16 :goto_15

    .end local v8    # "dir":Ljava/io/File;
    .end local v25    # "blk":I
    .end local v29    # "ok":Z
    .end local v36    # "blocks":J
    .local v4, "blk":I
    .local v7, "blocks":J
    .restart local v12    # "r":Ljava/io/RandomAccessFile;
    .restart local v13    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    :catchall_b
    move-exception v0

    move/from16 v25, v4

    move-wide/from16 v36, v7

    move-object v7, v12

    move-object v8, v13

    move/from16 v29, v14

    move-object/from16 v1, p1

    goto/16 :goto_14

    .line 169
    .restart local v0    # "buf":[B
    .local v10, "h":Ljava/nio/ByteBuffer;
    .restart local v20    # "done":J
    :cond_15
    move/from16 v25, v4

    move-wide/from16 v36, v7

    move-object/from16 v26, v10

    move-object v7, v12

    move-object v8, v13

    move/from16 v29, v14

    .end local v4    # "blk":I
    .end local v10    # "h":Ljava/nio/ByteBuffer;
    .end local v12    # "r":Ljava/io/RandomAccessFile;
    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v25    # "blk":I
    .restart local v26    # "h":Ljava/nio/ByteBuffer;
    .restart local v29    # "ok":Z
    .restart local v36    # "blocks":J
    const/4 v14, 0x1

    .line 170
    .end local v0    # "buf":[B
    .end local v20    # "done":J
    .end local v26    # "h":Ljava/nio/ByteBuffer;
    .end local v29    # "ok":Z
    .restart local v14    # "ok":Z
    :try_start_15
    invoke-virtual {v9}, Ljava/io/DataOutputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_f

    .end local v9    # "o":Ljava/io/DataOutputStream;
    :try_start_16
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_e

    .line 171
    .end local v7    # "r":Ljava/io/RandomAccessFile;
    if-nez v14, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 174
    :cond_16
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    move-object v2, v0

    .line 175
    .local v2, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :try_start_17
    invoke-static {v2}, Lcom/mimax/ai/engine/Sparse;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v0

    .line 176
    .local v0, "e":Lcom/mimax/ai/engine/Vsrc$Ext;
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$Ext;->size()J

    move-result-wide v9
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    const-wide/16 v11, 0x1000

    mul-long v11, v11, v36

    cmp-long v4, v9, v11

    if-nez v4, :cond_17

    .line 177
    .end local v0    # "e":Lcom/mimax/ai/engine/Vsrc$Ext;
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 178
    .end local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v9

    return-wide v9

    .line 176
    .restart local v0    # "e":Lcom/mimax/ai/engine/Vsrc$Ext;
    .restart local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :cond_17
    :try_start_18
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    new-instance v4, Ljava/io/IOException;

    const-string v7, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 Sparse \u0627\u0644\u0646\u0627\u062a\u062c"

    invoke-direct {v4, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v5    # "size":J
    .end local v8    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .end local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .end local v25    # "blk":I
    .end local v36    # "blocks":J
    .end local p0    # "raw":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v4
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_c

    .line 174
    .end local v0    # "e":Lcom/mimax/ai/engine/Vsrc$Ext;
    .restart local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v5    # "size":J
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    .restart local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .restart local v25    # "blk":I
    .restart local v36    # "blocks":J
    .restart local p0    # "raw":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_c
    move-exception v0

    move-object v4, v0

    :try_start_19
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_d

    goto :goto_13

    :catchall_d
    move-exception v0

    move-object v7, v0

    invoke-virtual {v4, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13
    throw v4

    .line 171
    .end local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :catchall_e
    move-exception v0

    move-object/from16 v1, p1

    goto/16 :goto_19

    .line 139
    .restart local v7    # "r":Ljava/io/RandomAccessFile;
    :catchall_f
    move-exception v0

    move-object/from16 v1, p1

    move-object v2, v0

    goto :goto_17

    .end local v8    # "dir":Ljava/io/File;
    .end local v25    # "blk":I
    .end local v36    # "blocks":J
    .restart local v4    # "blk":I
    .local v7, "blocks":J
    .restart local v9    # "o":Ljava/io/DataOutputStream;
    .restart local v12    # "r":Ljava/io/RandomAccessFile;
    .restart local v13    # "dir":Ljava/io/File;
    :catchall_10
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-wide/from16 v36, v7

    move-object v7, v12

    move-object v8, v13

    move/from16 v29, v14

    :goto_14
    move-object v2, v0

    .end local v4    # "blk":I
    .end local v12    # "r":Ljava/io/RandomAccessFile;
    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .local v7, "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v25    # "blk":I
    .restart local v29    # "ok":Z
    .restart local v36    # "blocks":J
    goto :goto_15

    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .end local v25    # "blk":I
    .end local v29    # "ok":Z
    .restart local v4    # "blk":I
    .local v8, "r":Ljava/io/RandomAccessFile;
    .restart local v13    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    :catchall_11
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-object v7, v8

    move-object v8, v13

    move/from16 v29, v14

    move-object v2, v0

    .end local v4    # "blk":I
    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .restart local v7    # "r":Ljava/io/RandomAccessFile;
    .local v8, "dir":Ljava/io/File;
    .restart local v25    # "blk":I
    .restart local v29    # "ok":Z
    :goto_15
    :try_start_1a
    invoke-virtual {v9}, Ljava/io/DataOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v0

    move-object v4, v0

    :try_start_1b
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v5    # "size":J
    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .end local v8    # "dir":Ljava/io/File;
    .end local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .end local v25    # "blk":I
    .end local v29    # "ok":Z
    .end local v36    # "blocks":J
    .end local p0    # "raw":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_16
    throw v2
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_13

    .end local v9    # "o":Ljava/io/DataOutputStream;
    .restart local v5    # "size":J
    .restart local v7    # "r":Ljava/io/RandomAccessFile;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .restart local v25    # "blk":I
    .restart local v29    # "ok":Z
    .restart local v36    # "blocks":J
    .restart local p0    # "raw":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_13
    move-exception v0

    move-object v2, v0

    move/from16 v14, v29

    goto :goto_17

    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .end local v25    # "blk":I
    .end local v29    # "ok":Z
    .restart local v4    # "blk":I
    .local v8, "r":Ljava/io/RandomAccessFile;
    .restart local v13    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    :catchall_14
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-object v7, v8

    move-object v8, v13

    move/from16 v29, v14

    move-object v2, v0

    .end local v4    # "blk":I
    .end local v13    # "dir":Ljava/io/File;
    .restart local v7    # "r":Ljava/io/RandomAccessFile;
    .local v8, "dir":Ljava/io/File;
    .restart local v25    # "blk":I
    :goto_17
    :try_start_1c
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_15

    goto :goto_18

    :catchall_15
    move-exception v0

    move-object v4, v0

    :try_start_1d
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v5    # "size":J
    .end local v8    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .end local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .end local v25    # "blk":I
    .end local v36    # "blocks":J
    .end local p0    # "raw":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_18
    throw v2
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_16

    .line 171
    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .restart local v5    # "size":J
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v14    # "ok":Z
    .restart local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .restart local v25    # "blk":I
    .restart local v36    # "blocks":J
    .restart local p0    # "raw":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_16
    move-exception v0

    goto :goto_19

    .end local v8    # "dir":Ljava/io/File;
    .end local v25    # "blk":I
    .restart local v4    # "blk":I
    .restart local v13    # "dir":Ljava/io/File;
    :catchall_17
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-object v8, v13

    move/from16 v29, v14

    .end local v4    # "blk":I
    .end local v13    # "dir":Ljava/io/File;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v25    # "blk":I
    :goto_19
    if-nez v14, :cond_18

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 172
    :cond_18
    throw v0

    .line 117
    .end local v8    # "dir":Ljava/io/File;
    .end local v25    # "blk":I
    .end local v36    # "blocks":J
    .restart local v4    # "blk":I
    .local v9, "blocks":J
    .restart local v12    # "r":Ljava/io/RandomAccessFile;
    .restart local v13    # "dir":Ljava/io/File;
    :catchall_18
    move-exception v0

    move-object v1, v2

    move/from16 v25, v4

    move-wide/from16 v36, v9

    move-object v8, v13

    move/from16 v29, v14

    move-object v2, v0

    .end local v4    # "blk":I
    .end local v9    # "blocks":J
    .end local v13    # "dir":Ljava/io/File;
    .end local v14    # "ok":Z
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v25    # "blk":I
    .restart local v29    # "ok":Z
    .restart local v36    # "blocks":J
    :goto_1a
    :try_start_1e
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_19

    goto :goto_1b

    :catchall_19
    move-exception v0

    move-object v4, v0

    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1b
    throw v2

    .line 108
    .end local v5    # "size":J
    .end local v8    # "dir":Ljava/io/File;
    .end local v12    # "r":Ljava/io/RandomAccessFile;
    .end local v15    # "chunks":Ljava/util/List;, "Ljava/util/List<[J>;"
    .end local v25    # "blk":I
    .end local v29    # "ok":Z
    .end local v36    # "blocks":J
    :cond_19
    move-object v1, v2

    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0623\u0635\u0644\u064a"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static isSparse(Lcom/mimax/ai/engine/Vsrc;)Z
    .locals 4
    .param p0, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x4

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    const-wide/16 v2, 0x0

    const/4 v0, 0x4

    invoke-virtual {p0, v2, v3, v0}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    const v2, -0x12d900c6

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public static open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Vsrc$Ext;
    .locals 58
    .param p0, "file"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v1

    .line 24
    .local v1, "fsz":J
    const-wide/16 v3, 0x1c

    cmp-long v3, v1, v3

    const/4 v4, 0x1

    if-ltz v3, :cond_10

    .line 25
    const-wide/16 v5, 0x0

    const/16 v3, 0x1c

    invoke-virtual {v0, v5, v6, v3}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 26
    .local v7, "h":Ljava/nio/ByteBuffer;
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    const v10, -0x12d900c6

    if-ne v9, v10, :cond_f

    .line 27
    const/4 v9, 0x4

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v10

    const v11, 0xffff

    and-int/2addr v10, v11

    .local v10, "major":I
    const/16 v12, 0x8

    invoke-virtual {v7, v12}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v13

    and-int/2addr v13, v11

    .local v13, "fileHdr":I
    const/16 v14, 0xa

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v14

    and-int/2addr v14, v11

    .line 28
    .local v14, "chunkHdr":I
    const/16 v15, 0xc

    invoke-virtual {v7, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v12

    int-to-long v11, v12

    const-wide v18, 0xffffffffL

    and-long v11, v11, v18

    .local v11, "blk":J
    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    int-to-long v8, v9

    and-long v8, v8, v18

    .local v8, "totalBlks":J
    const/16 v5, 0x14

    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    int-to-long v5, v5

    and-long v5, v5, v18

    .line 29
    .local v5, "totalChunks":J
    if-ne v10, v4, :cond_e

    .line 30
    if-lt v13, v3, :cond_d

    if-lt v14, v15, :cond_d

    .line 31
    const-wide/16 v22, 0x0

    cmp-long v3, v11, v22

    if-eqz v3, :cond_c

    const-wide/16 v24, 0x4

    rem-long v26, v11, v24

    cmp-long v3, v26, v22

    if-nez v3, :cond_c

    .line 32
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 33
    .local v3, "segs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Vsrc$Seg;>;"
    move-wide/from16 v27, v5

    .end local v5    # "totalChunks":J
    .local v27, "totalChunks":J
    int-to-long v4, v13

    .local v4, "pos":J
    const-wide/16 v29, 0x0

    .line 34
    .local v29, "vblocks":J
    const-wide/16 v31, 0x0

    move-wide/from16 v54, v29

    move-object/from16 v29, v7

    move-wide/from16 v6, v54

    move-wide/from16 v56, v8

    move-wide/from16 v8, v31

    move-wide/from16 v30, v56

    .end local v7    # "h":Ljava/nio/ByteBuffer;
    .local v6, "vblocks":J
    .local v8, "i":J
    .local v29, "h":Ljava/nio/ByteBuffer;
    .local v30, "totalBlks":J
    :goto_0
    cmp-long v32, v8, v27

    if-gez v32, :cond_a

    .line 35
    move-wide/from16 v32, v8

    .end local v8    # "i":J
    .local v32, "i":J
    int-to-long v8, v14

    add-long/2addr v8, v4

    cmp-long v8, v8, v1

    if-gtz v8, :cond_9

    .line 36
    invoke-virtual {v0, v4, v5, v15}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 37
    .local v8, "c":Ljava/nio/ByteBuffer;
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v34

    const v9, 0xffff

    and-int v15, v34, v9

    .line 38
    .local v15, "type":I
    move/from16 v35, v13

    const/4 v9, 0x4

    .end local v13    # "fileHdr":I
    .local v35, "fileHdr":I
    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    move/from16 v36, v10

    .end local v10    # "major":I
    .local v36, "major":I
    int-to-long v9, v13

    and-long v9, v9, v18

    const/16 v13, 0x8

    .local v9, "csz":J
    invoke-virtual {v8, v13}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    move/from16 v16, v14

    .end local v14    # "chunkHdr":I
    .local v16, "chunkHdr":I
    int-to-long v13, v0

    and-long v13, v13, v18

    .line 39
    .local v13, "tsz":J
    move-wide/from16 v37, v1

    move/from16 v0, v16

    .end local v1    # "fsz":J
    .end local v16    # "chunkHdr":I
    .local v0, "chunkHdr":I
    .local v37, "fsz":J
    int-to-long v1, v0

    cmp-long v1, v13, v1

    const-string v2, " \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    if-ltz v1, :cond_8

    .line 40
    move-wide/from16 v39, v4

    .end local v4    # "pos":J
    .local v39, "pos":J
    int-to-long v4, v0

    sub-long v4, v13, v4

    .local v4, "dataLen":J
    mul-long v48, v6, v11

    .local v48, "v":J
    mul-long v50, v9, v11

    .line 41
    .local v50, "len":J
    packed-switch v15, :pswitch_data_0

    .line 60
    move/from16 v17, v0

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    .end local v0    # "chunkHdr":I
    .end local v32    # "i":J
    .local v11, "i":J
    .local v17, "chunkHdr":I
    .local v52, "blk":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0646\u0648\u0639 \u062c\u0632\u0621 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0639\u0646\u062f \u0627\u0644\u062c\u0632\u0621 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    .end local v17    # "chunkHdr":I
    .end local v52    # "blk":J
    .restart local v0    # "chunkHdr":I
    .local v11, "blk":J
    .restart local v32    # "i":J
    :pswitch_0
    cmp-long v1, v4, v24

    if-nez v1, :cond_0

    const-wide/16 v22, 0x0

    cmp-long v1, v9, v22

    if-nez v1, :cond_0

    move-object/from16 v16, v8

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    const/4 v2, 0x0

    move-wide/from16 v32, v6

    move-object/from16 v6, p0

    goto/16 :goto_1

    :cond_0
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    move-object/from16 v16, v8

    .end local v8    # "c":Ljava/nio/ByteBuffer;
    .local v16, "c":Ljava/nio/ByteBuffer;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v52, v11

    .end local v11    # "blk":J
    .restart local v52    # "blk":J
    const-string v11, "\u062c\u0632\u0621 CRC \u0631\u0642\u0645 "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-wide/from16 v11, v32

    .end local v32    # "i":J
    .local v11, "i":J
    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 53
    .end local v16    # "c":Ljava/nio/ByteBuffer;
    .end local v52    # "blk":J
    .restart local v8    # "c":Ljava/nio/ByteBuffer;
    .local v11, "blk":J
    .restart local v32    # "i":J
    :pswitch_1
    move-object/from16 v16, v8

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    .end local v8    # "c":Ljava/nio/ByteBuffer;
    .end local v32    # "i":J
    .local v11, "i":J
    .restart local v16    # "c":Ljava/nio/ByteBuffer;
    .restart local v52    # "blk":J
    const-wide/16 v1, 0x0

    cmp-long v8, v4, v1

    if-nez v8, :cond_1

    .line 54
    new-instance v8, Lcom/mimax/ai/engine/Vsrc$Seg;

    const/16 v46, 0x0

    move-object/from16 v41, v8

    move-wide/from16 v42, v48

    move-wide/from16 v44, v50

    invoke-direct/range {v41 .. v46}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJI)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    const/4 v2, 0x0

    move-wide/from16 v32, v6

    move-object/from16 v6, p0

    goto/16 :goto_1

    .line 53
    :cond_1
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u062c\u0632\u0621 DONT_CARE \u0631\u0642\u0645 "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " \u064a\u062d\u062a\u0648\u064a \u0628\u064a\u0627\u0646\u0627\u062a"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 48
    .end local v16    # "c":Ljava/nio/ByteBuffer;
    .end local v52    # "blk":J
    .restart local v8    # "c":Ljava/nio/ByteBuffer;
    .local v11, "blk":J
    .restart local v32    # "i":J
    :pswitch_2
    move-object/from16 v16, v8

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    const-wide/16 v1, 0x0

    .end local v8    # "c":Ljava/nio/ByteBuffer;
    .end local v32    # "i":J
    .local v11, "i":J
    .restart local v16    # "c":Ljava/nio/ByteBuffer;
    .restart local v52    # "blk":J
    cmp-long v8, v4, v24

    if-nez v8, :cond_3

    .line 49
    add-long v22, v39, v13

    cmp-long v8, v22, v37

    if-gtz v8, :cond_2

    .line 50
    new-instance v8, Lcom/mimax/ai/engine/Vsrc$Seg;

    int-to-long v1, v0

    add-long v1, v39, v1

    move-wide/from16 v32, v6

    const/4 v7, 0x4

    move-object/from16 v6, p0

    .end local v6    # "vblocks":J
    .local v32, "vblocks":J
    invoke-virtual {v6, v1, v2, v7}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v46

    move-object/from16 v41, v8

    move-wide/from16 v42, v48

    move-wide/from16 v44, v50

    invoke-direct/range {v41 .. v46}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJI)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    goto :goto_1

    .line 49
    .end local v32    # "vblocks":J
    .restart local v6    # "vblocks":J
    :cond_2
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0635\u0648\u0631\u0629 Sparse \u0645\u0628\u062a\u0648\u0631\u0629 \u0639\u0646\u062f \u062c\u0632\u0621 FILL \u0631\u0642\u0645 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    invoke-direct {v1, v2, v7}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v1

    .line 48
    :cond_3
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062c\u0632\u0621 FILL \u0631\u0642\u0645 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u0628\u062d\u062c\u0645 \u0628\u064a\u0627\u0646\u0627\u062a \u063a\u064a\u0631 \u0635\u062d\u064a\u062d"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 43
    .end local v16    # "c":Ljava/nio/ByteBuffer;
    .end local v52    # "blk":J
    .restart local v8    # "c":Ljava/nio/ByteBuffer;
    .local v11, "blk":J
    .local v32, "i":J
    :pswitch_3
    move-object/from16 v16, v8

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    const/4 v2, 0x0

    move-wide/from16 v32, v6

    const/4 v7, 0x4

    move-object/from16 v6, p0

    .end local v6    # "vblocks":J
    .end local v8    # "c":Ljava/nio/ByteBuffer;
    .local v11, "i":J
    .restart local v16    # "c":Ljava/nio/ByteBuffer;
    .local v32, "vblocks":J
    .restart local v52    # "blk":J
    cmp-long v1, v4, v50

    if-nez v1, :cond_7

    .line 44
    add-long v20, v39, v13

    cmp-long v1, v20, v37

    if-gtz v1, :cond_6

    .line 45
    new-instance v1, Lcom/mimax/ai/engine/Vsrc$Seg;

    int-to-long v7, v0

    add-long v46, v39, v7

    move-object/from16 v41, v1

    move-wide/from16 v42, v48

    move-wide/from16 v44, v50

    invoke-direct/range {v41 .. v47}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJJ)V

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    nop

    .line 62
    :goto_1
    const v1, 0xcac4

    if-eq v15, v1, :cond_4

    add-long v7, v32, v9

    move-wide/from16 v32, v7

    .line 63
    :cond_4
    add-long v7, v39, v13

    .line 64
    .end local v39    # "pos":J
    .local v7, "pos":J
    cmp-long v1, v7, v37

    if-gtz v1, :cond_5

    .line 34
    .end local v4    # "dataLen":J
    .end local v9    # "csz":J
    .end local v13    # "tsz":J
    .end local v15    # "type":I
    .end local v16    # "c":Ljava/nio/ByteBuffer;
    .end local v48    # "v":J
    .end local v50    # "len":J
    const-wide/16 v4, 0x1

    add-long/2addr v4, v11

    move v14, v0

    move-object v0, v6

    move/from16 v13, v35

    move/from16 v10, v36

    move-wide/from16 v1, v37

    move-wide/from16 v11, v52

    const/16 v15, 0xc

    move-wide/from16 v54, v7

    move-wide/from16 v6, v32

    move-wide v8, v4

    move-wide/from16 v4, v54

    .end local v11    # "i":J
    .local v4, "i":J
    goto/16 :goto_0

    .line 64
    .local v4, "dataLen":J
    .restart local v9    # "csz":J
    .restart local v11    # "i":J
    .restart local v13    # "tsz":J
    .restart local v15    # "type":I
    .restart local v16    # "c":Ljava/nio/ByteBuffer;
    .restart local v48    # "v":J
    .restart local v50    # "len":J
    :cond_5
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u0635\u0648\u0631\u0629 Sparse \u0645\u0628\u062a\u0648\u0631\u0629"

    move/from16 v17, v0

    const/4 v0, 0x1

    .end local v0    # "chunkHdr":I
    .restart local v17    # "chunkHdr":I
    invoke-direct {v1, v2, v0}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v1

    .line 44
    .end local v7    # "pos":J
    .end local v17    # "chunkHdr":I
    .restart local v0    # "chunkHdr":I
    .restart local v39    # "pos":J
    :cond_6
    move/from16 v17, v0

    .end local v0    # "chunkHdr":I
    .restart local v17    # "chunkHdr":I
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0635\u0648\u0631\u0629 Sparse \u0645\u0628\u062a\u0648\u0631\u0629: \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062c\u0632\u0621 RAW \u0631\u0642\u0645 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0646\u0627\u0642\u0635\u0629"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 43
    .end local v17    # "chunkHdr":I
    .restart local v0    # "chunkHdr":I
    :cond_7
    move/from16 v17, v0

    .end local v0    # "chunkHdr":I
    .restart local v17    # "chunkHdr":I
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u062c\u0645 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062c\u0632\u0621 RAW \u0631\u0642\u0645 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 \u0639\u062f\u062f \u0643\u062a\u0644\u0647"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 39
    .end local v16    # "c":Ljava/nio/ByteBuffer;
    .end local v17    # "chunkHdr":I
    .end local v39    # "pos":J
    .end local v48    # "v":J
    .end local v50    # "len":J
    .end local v52    # "blk":J
    .restart local v0    # "chunkHdr":I
    .local v4, "pos":J
    .restart local v6    # "vblocks":J
    .restart local v8    # "c":Ljava/nio/ByteBuffer;
    .local v11, "blk":J
    .local v32, "i":J
    :cond_8
    move/from16 v17, v0

    move-wide/from16 v39, v4

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    .end local v0    # "chunkHdr":I
    .end local v4    # "pos":J
    .end local v32    # "i":J
    .local v11, "i":J
    .restart local v17    # "chunkHdr":I
    .restart local v39    # "pos":J
    .restart local v52    # "blk":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062d\u062c\u0645 \u0627\u0644\u062c\u0632\u0621 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 35
    .end local v8    # "c":Ljava/nio/ByteBuffer;
    .end local v9    # "csz":J
    .end local v15    # "type":I
    .end local v17    # "chunkHdr":I
    .end local v35    # "fileHdr":I
    .end local v36    # "major":I
    .end local v37    # "fsz":J
    .end local v39    # "pos":J
    .end local v52    # "blk":J
    .restart local v1    # "fsz":J
    .restart local v4    # "pos":J
    .restart local v10    # "major":I
    .local v11, "blk":J
    .local v13, "fileHdr":I
    .restart local v14    # "chunkHdr":I
    .restart local v32    # "i":J
    :cond_9
    move-wide/from16 v37, v1

    move-wide/from16 v39, v4

    move-wide/from16 v52, v11

    move-wide/from16 v11, v32

    move-wide/from16 v32, v6

    move-object v6, v0

    .end local v1    # "fsz":J
    .end local v4    # "pos":J
    .end local v6    # "vblocks":J
    .local v11, "i":J
    .local v32, "vblocks":J
    .restart local v37    # "fsz":J
    .restart local v39    # "pos":J
    .restart local v52    # "blk":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0635\u0648\u0631\u0629 Sparse \u0645\u0628\u062a\u0648\u0631\u0629: \u062a\u0631\u0648\u064a\u0633\u0629 \u0627\u0644\u062c\u0632\u0621 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0645\u0646 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v27

    .end local v27    # "totalChunks":J
    .local v4, "totalChunks":J
    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u062e\u0627\u0631\u062c \u0627\u0644\u0645\u0644\u0641"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 34
    .end local v32    # "vblocks":J
    .end local v37    # "fsz":J
    .end local v39    # "pos":J
    .end local v52    # "blk":J
    .restart local v1    # "fsz":J
    .local v4, "pos":J
    .restart local v6    # "vblocks":J
    .local v8, "i":J
    .local v11, "blk":J
    .restart local v27    # "totalChunks":J
    :cond_a
    move-wide/from16 v37, v1

    move-wide/from16 v39, v4

    move-wide/from16 v32, v6

    move/from16 v36, v10

    move-wide/from16 v52, v11

    move/from16 v35, v13

    move/from16 v17, v14

    move-wide/from16 v4, v27

    move-object v6, v0

    move-wide v11, v8

    .line 66
    .end local v1    # "fsz":J
    .end local v6    # "vblocks":J
    .end local v8    # "i":J
    .end local v10    # "major":I
    .end local v11    # "blk":J
    .end local v13    # "fileHdr":I
    .end local v14    # "chunkHdr":I
    .end local v27    # "totalChunks":J
    .local v4, "totalChunks":J
    .restart local v17    # "chunkHdr":I
    .restart local v32    # "vblocks":J
    .restart local v35    # "fileHdr":I
    .restart local v36    # "major":I
    .restart local v37    # "fsz":J
    .restart local v39    # "pos":J
    .restart local v52    # "blk":J
    cmp-long v0, v32, v30

    if-nez v0, :cond_b

    .line 67
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$Ext;

    mul-long v1, v32, v52

    invoke-direct {v0, v6, v3, v1, v2}, Lcom/mimax/ai/engine/Vsrc$Ext;-><init>(Lcom/mimax/ai/engine/Vsrc;Ljava/util/List;J)V

    return-object v0

    .line 66
    :cond_b
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0645\u062c\u0645\u0648\u0639 \u0643\u062a\u0644 \u0627\u0644\u0623\u062c\u0632\u0627\u0621 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v7, v32

    .end local v32    # "vblocks":J
    .local v7, "vblocks":J
    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 \u0627\u0644\u062a\u0631\u0648\u064a\u0633\u0629 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v9, v30

    .end local v30    # "totalBlks":J
    .local v9, "totalBlks":J
    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 31
    .end local v3    # "segs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Vsrc$Seg;>;"
    .end local v4    # "totalChunks":J
    .end local v9    # "totalBlks":J
    .end local v17    # "chunkHdr":I
    .end local v29    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "fileHdr":I
    .end local v36    # "major":I
    .end local v37    # "fsz":J
    .end local v39    # "pos":J
    .end local v52    # "blk":J
    .restart local v1    # "fsz":J
    .restart local v5    # "totalChunks":J
    .local v7, "h":Ljava/nio/ByteBuffer;
    .local v8, "totalBlks":J
    .restart local v10    # "major":I
    .restart local v11    # "blk":J
    .restart local v13    # "fileHdr":I
    .restart local v14    # "chunkHdr":I
    :cond_c
    move-wide/from16 v37, v1

    move-wide v4, v5

    move-object/from16 v29, v7

    move/from16 v36, v10

    move-wide/from16 v52, v11

    move/from16 v35, v13

    move/from16 v17, v14

    move-object v6, v0

    move-wide v9, v8

    .end local v1    # "fsz":J
    .end local v5    # "totalChunks":J
    .end local v7    # "h":Ljava/nio/ByteBuffer;
    .end local v8    # "totalBlks":J
    .end local v10    # "major":I
    .end local v11    # "blk":J
    .end local v13    # "fileHdr":I
    .end local v14    # "chunkHdr":I
    .restart local v4    # "totalChunks":J
    .restart local v9    # "totalBlks":J
    .restart local v17    # "chunkHdr":I
    .restart local v29    # "h":Ljava/nio/ByteBuffer;
    .restart local v35    # "fileHdr":I
    .restart local v36    # "major":I
    .restart local v37    # "fsz":J
    .restart local v52    # "blk":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u062c\u0645 \u0627\u0644\u0643\u062a\u0644\u0629 \u0641\u064a Sparse \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v52

    .end local v52    # "blk":J
    .local v2, "blk":J
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 30
    .end local v2    # "blk":J
    .end local v4    # "totalChunks":J
    .end local v9    # "totalBlks":J
    .end local v17    # "chunkHdr":I
    .end local v29    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "fileHdr":I
    .end local v36    # "major":I
    .end local v37    # "fsz":J
    .restart local v1    # "fsz":J
    .restart local v5    # "totalChunks":J
    .restart local v7    # "h":Ljava/nio/ByteBuffer;
    .restart local v8    # "totalBlks":J
    .restart local v10    # "major":I
    .restart local v11    # "blk":J
    .restart local v13    # "fileHdr":I
    .restart local v14    # "chunkHdr":I
    :cond_d
    move-wide/from16 v37, v1

    move-wide v4, v5

    move-object/from16 v29, v7

    move/from16 v36, v10

    move-wide v2, v11

    move/from16 v35, v13

    move/from16 v17, v14

    move-object v6, v0

    move-wide v9, v8

    .end local v1    # "fsz":J
    .end local v5    # "totalChunks":J
    .end local v7    # "h":Ljava/nio/ByteBuffer;
    .end local v8    # "totalBlks":J
    .end local v10    # "major":I
    .end local v11    # "blk":J
    .end local v13    # "fileHdr":I
    .end local v14    # "chunkHdr":I
    .restart local v2    # "blk":J
    .restart local v4    # "totalChunks":J
    .restart local v9    # "totalBlks":J
    .restart local v17    # "chunkHdr":I
    .restart local v29    # "h":Ljava/nio/ByteBuffer;
    .restart local v35    # "fileHdr":I
    .restart local v36    # "major":I
    .restart local v37    # "fsz":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0623\u062d\u062c\u0627\u0645 \u062a\u0631\u0648\u064a\u0633\u0629 Sparse \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 29
    .end local v2    # "blk":J
    .end local v4    # "totalChunks":J
    .end local v9    # "totalBlks":J
    .end local v17    # "chunkHdr":I
    .end local v29    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "fileHdr":I
    .end local v36    # "major":I
    .end local v37    # "fsz":J
    .restart local v1    # "fsz":J
    .restart local v5    # "totalChunks":J
    .restart local v7    # "h":Ljava/nio/ByteBuffer;
    .restart local v8    # "totalBlks":J
    .restart local v10    # "major":I
    .restart local v11    # "blk":J
    .restart local v13    # "fileHdr":I
    .restart local v14    # "chunkHdr":I
    :cond_e
    move-wide/from16 v37, v1

    move-object/from16 v29, v7

    move/from16 v36, v10

    move-object v6, v0

    .end local v1    # "fsz":J
    .end local v7    # "h":Ljava/nio/ByteBuffer;
    .end local v10    # "major":I
    .restart local v29    # "h":Ljava/nio/ByteBuffer;
    .restart local v36    # "major":I
    .restart local v37    # "fsz":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0625\u0635\u062f\u0627\u0631 Sparse \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v7, v36

    .end local v36    # "major":I
    .local v7, "major":I
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 26
    .end local v5    # "totalChunks":J
    .end local v8    # "totalBlks":J
    .end local v11    # "blk":J
    .end local v13    # "fileHdr":I
    .end local v14    # "chunkHdr":I
    .end local v29    # "h":Ljava/nio/ByteBuffer;
    .end local v37    # "fsz":J
    .restart local v1    # "fsz":J
    .local v7, "h":Ljava/nio/ByteBuffer;
    :cond_f
    move-object v6, v0

    move-wide/from16 v37, v1

    .end local v1    # "fsz":J
    .restart local v37    # "fsz":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0644\u064a\u0633\u062a \u0635\u0648\u0631\u0629 Sparse"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 24
    .end local v7    # "h":Ljava/nio/ByteBuffer;
    .end local v37    # "fsz":J
    .restart local v1    # "fsz":J
    :cond_10
    move-object v6, v0

    move-wide/from16 v37, v1

    .end local v1    # "fsz":J
    .restart local v37    # "fsz":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u062a\u0631\u0648\u064a\u0633\u0629 Sparse \u0645\u0628\u062a\u0648\u0631\u0629 (\u0627\u0644\u0645\u0644\u0641 \u0623\u0642\u0635\u0631 \u0645\u0646 28 \u0628\u0627\u064a\u062a)"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0xcac1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static toRaw(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J
    .locals 10
    .param p0, "in"    # Ljava/io/File;
    .param p1, "out"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 73
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    invoke-direct {v0, p0}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    .line 74
    .local v0, "fs":Lcom/mimax/ai/engine/Vsrc$FileV;
    const/4 v1, 0x0

    .line 76
    .local v1, "ok":Z
    :try_start_0
    invoke-static {v0}, Lcom/mimax/ai/engine/Sparse;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v2

    .line 77
    .local v2, "ex":Lcom/mimax/ai/engine/Vsrc$Ext;
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    move-object v8, v3

    .line 78
    .local v8, "dir":Ljava/io/File;
    if-eqz v8, :cond_0

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 79
    :cond_0
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$Ext;->size()J

    move-result-wide v3

    invoke-static {v8, v3, v4}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 80
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v4, "rw"

    invoke-direct {v3, p1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v9, v3

    .line 81
    .local v9, "raf":Ljava/io/RandomAccessFile;
    const-wide/16 v3, 0x0

    :try_start_1
    invoke-virtual {v9, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 82
    const-wide/16 v4, 0x0

    move-object v3, v9

    move-object v6, p3

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/mimax/ai/engine/Vsrc$Ext;->writeTo(Ljava/io/RandomAccessFile;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V

    .line 83
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$Ext;->size()J

    move-result-wide v3

    invoke-virtual {v9, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    :try_start_2
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V

    .line 85
    .end local v9    # "raf":Ljava/io/RandomAccessFile;
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$Ext;->size()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_2

    .line 86
    const/4 v1, 0x1

    .line 87
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$Ext;->size()J

    move-result-wide v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 89
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 90
    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 87
    :cond_1
    return-wide v3

    .line 85
    :cond_2
    :try_start_3
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u062d\u062c\u0645 \u0627\u0644\u0646\u0627\u062a\u062c "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 \u0627\u0644\u0645\u062a\u0648\u0642\u0639 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$Ext;->size()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "fs":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v1    # "ok":Z
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 80
    .restart local v0    # "fs":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v1    # "ok":Z
    .restart local v9    # "raf":Ljava/io/RandomAccessFile;
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_0
    move-exception v3

    :try_start_4
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v4

    :try_start_5
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "fs":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v1    # "ok":Z
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_0
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 89
    .end local v2    # "ex":Lcom/mimax/ai/engine/Vsrc$Ext;
    .end local v8    # "dir":Ljava/io/File;
    .end local v9    # "raf":Ljava/io/RandomAccessFile;
    .restart local v0    # "fs":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v1    # "ok":Z
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_2
    move-exception v2

    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 90
    if-nez v1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 91
    :cond_3
    throw v2

    .line 72
    .end local v0    # "fs":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v1    # "ok":Z
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0623\u0635\u0644\u064a"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
