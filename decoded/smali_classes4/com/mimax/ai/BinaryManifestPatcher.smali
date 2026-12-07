.class final Lcom/mimax/ai/BinaryManifestPatcher;
.super Ljava/lang/Object;
.source "BinaryManifestPatcher.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static patch([BLjava/lang/String;Ljava/lang/String;)[B
    .locals 13
    .param p0, "xml"    # [B
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 13
    if-eqz p0, :cond_5

    array-length v0, p0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_5

    .line 14
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 15
    .local v0, "input":Ljava/nio/ByteBuffer;
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    .line 16
    .local v3, "total":I
    array-length v4, p0

    if-ne v3, v4, :cond_4

    .line 17
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    array-length v5, p0

    add-int/lit16 v5, v5, 0x100

    invoke-direct {v4, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 18
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    const/4 v5, 0x0

    invoke-virtual {v4, p0, v5, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 19
    const/16 v1, 0x8

    .line 20
    .local v1, "pos":I
    const/4 v6, 0x0

    .line 21
    .local v6, "patched":Z
    :goto_0
    add-int/lit8 v7, v1, 0x8

    array-length v8, p0

    if-gt v7, v8, :cond_2

    .line 22
    invoke-static {v0, v1}, Lcom/mimax/ai/BinaryManifestPatcher;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v7

    .line 23
    .local v7, "type":I
    add-int/lit8 v8, v1, 0x4

    invoke-static {v0, v8}, Lcom/mimax/ai/BinaryManifestPatcher;->u32(Ljava/nio/ByteBuffer;I)J

    move-result-wide v8

    .line 24
    .local v8, "chunkSizeLong":J
    const-wide/16 v10, 0x8

    cmp-long v10, v8, v10

    if-ltz v10, :cond_1

    array-length v10, p0

    sub-int/2addr v10, v1

    int-to-long v10, v10

    cmp-long v10, v8, v10

    if-gtz v10, :cond_1

    .line 25
    long-to-int v10, v8

    .line 26
    .local v10, "chunkSize":I
    const/4 v11, 0x1

    if-ne v7, v11, :cond_0

    .line 27
    new-array v11, v10, [B

    .line 28
    .local v11, "chunk":[B
    invoke-static {p0, v1, v11, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 29
    invoke-static {v11, p1, p2}, Lcom/mimax/ai/BinaryManifestPatcher;->patchStringPool([BLjava/lang/String;Ljava/lang/String;)[B

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 30
    const/4 v6, 0x1

    .line 31
    .end local v11    # "chunk":[B
    goto :goto_1

    .line 32
    :cond_0
    invoke-virtual {v4, p0, v1, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 34
    :goto_1
    add-int/2addr v1, v10

    .line 35
    .end local v7    # "type":I
    .end local v8    # "chunkSizeLong":J
    .end local v10    # "chunkSize":I
    goto :goto_0

    .line 24
    .restart local v7    # "type":I
    .restart local v8    # "chunkSizeLong":J
    :cond_1
    new-instance v2, Ljava/lang/Exception;

    const-string v5, "\u0628\u0646\u064a\u0629 Manifest \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    invoke-direct {v2, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 36
    .end local v7    # "type":I
    .end local v8    # "chunkSizeLong":J
    :cond_2
    if-eqz v6, :cond_3

    array-length v5, p0

    if-ne v1, v5, :cond_3

    .line 37
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .line 38
    .local v5, "result":[B
    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    array-length v8, v5

    invoke-virtual {v7, v2, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 39
    return-object v5

    .line 36
    .end local v5    # "result":[B
    :cond_3
    new-instance v2, Ljava/lang/Exception;

    const-string v5, "\u062a\u0639\u0630\u0631 \u062a\u0639\u062f\u064a\u0644 \u0628\u064a\u0627\u0646\u0627\u062a Manifest"

    invoke-direct {v2, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 16
    .end local v1    # "pos":I
    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v6    # "patched":Z
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u062d\u062c\u0645 AndroidManifest.xml \u063a\u064a\u0631 \u0645\u062a\u0637\u0627\u0628\u0642"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 13
    .end local v0    # "input":Ljava/nio/ByteBuffer;
    .end local v3    # "total":I
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "AndroidManifest.xml \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static patchStringPool([BLjava/lang/String;Ljava/lang/String;)[B
    .locals 18
    .param p0, "chunk"    # [B
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 44
    .local v1, "b":Ljava/nio/ByteBuffer;
    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/mimax/ai/BinaryManifestPatcher;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v2

    .line 45
    .local v2, "headerSize":I
    const/16 v3, 0x8

    invoke-static {v1, v3}, Lcom/mimax/ai/BinaryManifestPatcher;->u32(Ljava/nio/ByteBuffer;I)J

    move-result-wide v3

    long-to-int v3, v3

    .line 46
    .local v3, "stringCount":I
    const/16 v4, 0xc

    invoke-static {v1, v4}, Lcom/mimax/ai/BinaryManifestPatcher;->u32(Ljava/nio/ByteBuffer;I)J

    move-result-wide v4

    long-to-int v4, v4

    .line 47
    .local v4, "styleCount":I
    const/16 v5, 0x10

    invoke-static {v1, v5}, Lcom/mimax/ai/BinaryManifestPatcher;->u32(Ljava/nio/ByteBuffer;I)J

    move-result-wide v5

    long-to-int v5, v5

    .line 48
    .local v5, "flags":I
    const/16 v6, 0x14

    invoke-static {v1, v6}, Lcom/mimax/ai/BinaryManifestPatcher;->u32(Ljava/nio/ByteBuffer;I)J

    move-result-wide v6

    long-to-int v6, v6

    .line 49
    .local v6, "stringsStart":I
    const/16 v7, 0x1c

    if-lt v2, v7, :cond_b

    if-nez v4, :cond_b

    const/4 v7, 0x1

    if-lt v3, v7, :cond_b

    mul-int/lit8 v8, v3, 0x4

    add-int/2addr v8, v2

    if-lt v6, v8, :cond_b

    array-length v8, v0

    if-gt v6, v8, :cond_b

    .line 53
    and-int/lit16 v8, v5, 0x100

    if-eqz v8, :cond_0

    move v8, v7

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 54
    .local v8, "utf8":Z
    :goto_0
    new-array v10, v3, [Ljava/lang/String;

    .line 55
    .local v10, "strings":[Ljava/lang/String;
    const/4 v11, 0x0

    .line 56
    .local v11, "packageFound":Z
    move v12, v2

    .line 57
    .local v12, "offsetsStart":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_1
    if-ge v13, v3, :cond_5

    .line 58
    mul-int/lit8 v14, v13, 0x4

    add-int/2addr v14, v12

    invoke-static {v1, v14}, Lcom/mimax/ai/BinaryManifestPatcher;->u32(Ljava/nio/ByteBuffer;I)J

    move-result-wide v14

    long-to-int v14, v14

    .line 59
    .local v14, "offset":I
    add-int v15, v6, v14

    .line 60
    .local v15, "at":I
    if-eqz v8, :cond_1

    invoke-static {v0, v15}, Lcom/mimax/ai/BinaryManifestPatcher;->readUtf8([BI)Ljava/lang/String;

    move-result-object v16

    goto :goto_2

    :cond_1
    invoke-static {v0, v15}, Lcom/mimax/ai/BinaryManifestPatcher;->readUtf16([BI)Ljava/lang/String;

    move-result-object v16

    :goto_2
    aput-object v16, v10, v13

    .line 61
    const-string v9, "com.mimax.localrunner.html"

    aget-object v7, v10, v13

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    aget-object v7, v10, v13

    .line 62
    const-string v9, "com.mimax.localrunner.python"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    .line 66
    :cond_2
    const-string v7, "MiMax Local Project"

    aget-object v9, v10, v13

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    aput-object p2, v10, v13

    goto :goto_4

    .line 63
    :cond_3
    :goto_3
    aput-object p1, v10, v13

    .line 64
    const/4 v7, 0x1

    move v11, v7

    .line 57
    .end local v14    # "offset":I
    .end local v15    # "at":I
    :cond_4
    :goto_4
    add-int/lit8 v13, v13, 0x1

    const/4 v7, 0x1

    goto :goto_1

    .line 69
    .end local v13    # "i":I
    :cond_5
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 70
    .local v7, "stringData":Ljava/io/ByteArrayOutputStream;
    new-array v9, v3, [I

    .line 71
    .local v9, "offsets":[I
    const/4 v13, 0x0

    .restart local v13    # "i":I
    :goto_5
    if-ge v13, v3, :cond_7

    .line 72
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v14

    aput v14, v9, v13

    .line 73
    if-eqz v8, :cond_6

    aget-object v14, v10, v13

    invoke-static {v7, v14}, Lcom/mimax/ai/BinaryManifestPatcher;->writeUtf8(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    goto :goto_6

    :cond_6
    aget-object v14, v10, v13

    invoke-static {v7, v14}, Lcom/mimax/ai/BinaryManifestPatcher;->writeUtf16(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 71
    :goto_6
    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    .line 75
    .end local v13    # "i":I
    :cond_7
    mul-int/lit8 v13, v3, 0x4

    add-int/2addr v13, v2

    .line 76
    .local v13, "newStringsStart":I
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v14

    add-int/2addr v14, v13

    .line 77
    .local v14, "newSize":I
    :goto_7
    and-int/lit8 v15, v14, 0x3

    if-eqz v15, :cond_8

    add-int/lit8 v14, v14, 0x1

    goto :goto_7

    .line 78
    :cond_8
    invoke-static {v14}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v15, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 79
    .local v0, "out":Ljava/nio/ByteBuffer;
    const/4 v15, 0x1

    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 80
    int-to-short v15, v2

    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 81
    invoke-virtual {v0, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 82
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 83
    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 84
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 85
    invoke-virtual {v0, v13}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 86
    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 87
    array-length v15, v9

    move-object/from16 v17, v1

    const/4 v1, 0x0

    .end local v1    # "b":Ljava/nio/ByteBuffer;
    .local v17, "b":Ljava/nio/ByteBuffer;
    :goto_8
    if-ge v1, v15, :cond_9

    move/from16 v16, v2

    .end local v2    # "headerSize":I
    .local v16, "headerSize":I
    aget v2, v9, v1

    .local v2, "offset":I
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .end local v2    # "offset":I
    add-int/lit8 v1, v1, 0x1

    move/from16 v2, v16

    goto :goto_8

    .line 88
    .end local v16    # "headerSize":I
    .local v2, "headerSize":I
    :cond_9
    move/from16 v16, v2

    .end local v2    # "headerSize":I
    .restart local v16    # "headerSize":I
    invoke-virtual {v0, v13}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 89
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 90
    if-eqz v11, :cond_a

    .line 91
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    return-object v1

    .line 90
    :cond_a
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629 \u0627\u0644\u0623\u0635\u0644\u064a \u062f\u0627\u062e\u0644 Manifest"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 49
    .end local v0    # "out":Ljava/nio/ByteBuffer;
    .end local v7    # "stringData":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "utf8":Z
    .end local v9    # "offsets":[I
    .end local v10    # "strings":[Ljava/lang/String;
    .end local v11    # "packageFound":Z
    .end local v12    # "offsetsStart":I
    .end local v13    # "newStringsStart":I
    .end local v14    # "newSize":I
    .end local v16    # "headerSize":I
    .end local v17    # "b":Ljava/nio/ByteBuffer;
    .restart local v1    # "b":Ljava/nio/ByteBuffer;
    .restart local v2    # "headerSize":I
    :cond_b
    move-object/from16 v17, v1

    move/from16 v16, v2

    .line 51
    .end local v1    # "b":Ljava/nio/ByteBuffer;
    .end local v2    # "headerSize":I
    .restart local v16    # "headerSize":I
    .restart local v17    # "b":Ljava/nio/ByteBuffer;
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0646\u0648\u0639 StringPool \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0644\u062a\u063a\u064a\u064a\u0631 \u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readLen8([BI)[I
    .locals 3
    .param p0, "d"    # [B
    .param p1, "p"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    array-length v0, p0

    const-string v1, "StringPool \u0645\u0628\u062a\u0648\u0631"

    if-ge p1, v0, :cond_2

    .line 102
    add-int/lit8 v0, p1, 0x1

    .end local p1    # "p":I
    .local v0, "p":I
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    .line 103
    .local p1, "x":I
    and-int/lit16 v2, p1, 0x80

    if-nez v2, :cond_0

    filled-new-array {p1, v0}, [I

    move-result-object v1

    return-object v1

    .line 104
    :cond_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 105
    and-int/lit8 v1, p1, 0x7f

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "p":I
    .local v2, "p":I
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    filled-new-array {v0, v2}, [I

    move-result-object v0

    return-object v0

    .line 104
    .end local v2    # "p":I
    .restart local v0    # "p":I
    :cond_1
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 101
    .end local v0    # "p":I
    .local p1, "p":I
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readUtf16([BI)Ljava/lang/String;
    .locals 4
    .param p0, "d"    # [B
    .param p1, "p"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    add-int/lit8 v0, p1, 0x2

    array-length v1, p0

    const-string v2, "StringPool \u0645\u0628\u062a\u0648\u0631"

    if-gt v0, v1, :cond_3

    .line 109
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mimax/ai/BinaryManifestPatcher;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v0

    .local v0, "n":I
    add-int/lit8 p1, p1, 0x2

    .line 110
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_1

    .line 111
    add-int/lit8 v1, p1, 0x2

    array-length v3, p0

    if-gt v1, v3, :cond_0

    .line 112
    and-int/lit16 v1, v0, 0x7fff

    shl-int/lit8 v1, v1, 0x10

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/mimax/ai/BinaryManifestPatcher;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v2

    or-int v0, v1, v2

    add-int/lit8 p1, p1, 0x2

    goto :goto_0

    .line 111
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 114
    :cond_1
    :goto_0
    if-ltz v0, :cond_2

    mul-int/lit8 v1, v0, 0x2

    add-int/2addr v1, p1

    array-length v2, p0

    if-gt v1, v2, :cond_2

    .line 115
    new-instance v1, Ljava/lang/String;

    mul-int/lit8 v2, v0, 0x2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    .line 114
    :cond_2
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "StringPool UTF-16 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 108
    .end local v0    # "n":I
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readUtf8([BI)Ljava/lang/String;
    .locals 6
    .param p0, "data"    # [B
    .param p1, "p"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    invoke-static {p0, p1}, Lcom/mimax/ai/BinaryManifestPatcher;->readLen8([BI)[I

    move-result-object v0

    .local v0, "a":[I
    const/4 v1, 0x0

    aget v2, v0, v1

    .local v2, "utf16Len":I
    const/4 v3, 0x1

    aget p1, v0, v3

    .line 96
    invoke-static {p0, p1}, Lcom/mimax/ai/BinaryManifestPatcher;->readLen8([BI)[I

    move-result-object v4

    .local v4, "c":[I
    aget v1, v4, v1

    .local v1, "byteLen":I
    aget p1, v4, v3

    .line 97
    if-ltz v1, :cond_0

    add-int v3, p1, v1

    array-length v5, p0

    if-ge v3, v5, :cond_0

    .line 98
    new-instance v3, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p0, p1, v1, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v3

    .line 97
    :cond_0
    new-instance v3, Ljava/lang/Exception;

    const-string v5, "StringPool UTF-8 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v3, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static u16(Ljava/nio/ByteBuffer;I)I
    .locals 2
    .param p0, "b"    # Ljava/nio/ByteBuffer;
    .param p1, "p"    # I

    .line 132
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method private static u32(Ljava/nio/ByteBuffer;I)J
    .locals 4
    .param p0, "b"    # Ljava/nio/ByteBuffer;
    .param p1, "p"    # I

    .line 133
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private static writeLen8(Ljava/io/ByteArrayOutputStream;I)V
    .locals 2
    .param p0, "out"    # Ljava/io/ByteArrayOutputStream;
    .param p1, "n"    # I

    .line 123
    const/16 v0, 0x7f

    if-le p1, v0, :cond_0

    shr-int/lit8 v1, p1, 0x8

    and-int/2addr v0, v1

    or-int/lit16 v0, v0, 0x80

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 125
    :goto_0
    return-void
.end method

.method private static writeUtf16(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .locals 4
    .param p0, "out"    # Ljava/io/ByteArrayOutputStream;
    .param p1, "s"    # Ljava/lang/String;

    .line 127
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 128
    .local v0, "n":I
    const/16 v1, 0x7fff

    if-le v0, v1, :cond_0

    shr-int/lit8 v2, v0, 0x10

    and-int/2addr v1, v2

    or-int/lit16 v1, v1, 0x80

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v1, v0, 0xff

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 129
    :cond_0
    and-int/lit16 v1, v0, 0xff

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 130
    :goto_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .local v1, "bytes":[B
    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {p0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {p0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 131
    return-void
.end method

.method private static writeUtf8(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .locals 3
    .param p0, "out"    # Ljava/io/ByteArrayOutputStream;
    .param p1, "s"    # Ljava/lang/String;

    .line 118
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 119
    .local v0, "bytes":[B
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p0, v1}, Lcom/mimax/ai/BinaryManifestPatcher;->writeLen8(Ljava/io/ByteArrayOutputStream;I)V

    array-length v1, v0

    invoke-static {p0, v1}, Lcom/mimax/ai/BinaryManifestPatcher;->writeLen8(Ljava/io/ByteArrayOutputStream;I)V

    .line 120
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 121
    return-void
.end method
