.class public final Lcom/mimax/ai/engine/Cpio;
.super Ljava/lang/Object;
.source "Cpio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Cpio$Entry;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extractAll(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)I
    .locals 17
    .param p0, "cpio"    # Ljava/io/File;
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    move-object/from16 v1, p0

    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/Cpio;->index(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 78
    .local v2, "idx":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    .line 79
    const/4 v3, 0x0

    .line 80
    .local v3, "n":I
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v0, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 81
    .local v4, "r":Ljava/io/RandomAccessFile;
    const/high16 v0, 0x10000

    :try_start_0
    new-array v0, v0, [B

    move-object v5, v0

    .line 82
    .local v5, "buf":[B
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Cpio$Entry;

    move-object v7, v0

    .line 83
    .local v7, "e":Lcom/mimax/ai/engine/Cpio$Entry;
    if-eqz p2, :cond_0

    invoke-virtual/range {p2 .. p2}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 84
    :cond_0
    iget-object v0, v7, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    .line 85
    .local v0, "rel":Ljava/lang/String;
    :goto_1
    const-string v8, "./"

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    move-object v0, v8

    goto :goto_1

    :cond_1
    move-object v8, v0

    .line 86
    .end local v0    # "rel":Ljava/lang/String;
    .local v8, "rel":Ljava/lang/String;
    :goto_2
    const-string v0, "/"

    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_2

    .line 87
    :cond_2
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "."

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v0, :cond_3

    move-object/from16 v9, p1

    move-object v11, v5

    move-object/from16 v16, v6

    goto/16 :goto_8

    .line 88
    :cond_3
    move-object/from16 v9, p1

    :try_start_1
    invoke-static {v9, v8}, Lcom/mimax/ai/engine/Io;->safeChild(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    move-object v10, v0

    .line 89
    .local v10, "f":Ljava/io/File;
    invoke-virtual {v7}, Lcom/mimax/ai/engine/Cpio$Entry;->isDir()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    move-object v11, v5

    move-object/from16 v16, v6

    goto/16 :goto_7

    .line 90
    :cond_4
    invoke-virtual {v7}, Lcom/mimax/ai/engine/Cpio$Entry;->isReg()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 91
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 92
    :cond_5
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    invoke-direct {v12, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v12}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object v12, v0

    .line 93
    .local v12, "o":Ljava/io/OutputStream;
    :try_start_2
    iget-wide v13, v7, Lcom/mimax/ai/engine/Cpio$Entry;->dataOff:J

    invoke-virtual {v4, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 94
    iget-wide v13, v7, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    .local v13, "left":J
    :goto_3
    const-wide/16 v15, 0x0

    cmp-long v0, v13, v15

    if-lez v0, :cond_6

    .line 95
    array-length v0, v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v16, v12

    .end local v12    # "o":Ljava/io/OutputStream;
    .local v16, "o":Ljava/io/OutputStream;
    int-to-long v11, v0

    :try_start_3
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-int v0, v11

    .line 96
    .local v0, "k":I
    const/4 v11, 0x0

    invoke-virtual {v4, v5, v11, v0}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 97
    move-object/from16 v12, v16

    .end local v16    # "o":Ljava/io/OutputStream;
    .restart local v12    # "o":Ljava/io/OutputStream;
    :try_start_4
    invoke-virtual {v12, v5, v11, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 98
    move-object v11, v5

    move-object/from16 v16, v6

    .end local v5    # "buf":[B
    .local v11, "buf":[B
    int-to-long v5, v0

    sub-long/2addr v13, v5

    .line 99
    .end local v0    # "k":I
    move-object v5, v11

    move-object/from16 v6, v16

    goto :goto_3

    .line 92
    .end local v11    # "buf":[B
    .end local v12    # "o":Ljava/io/OutputStream;
    .end local v13    # "left":J
    .restart local v5    # "buf":[B
    .restart local v16    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    move-object v11, v5

    move-object/from16 v12, v16

    move-object v5, v0

    .end local v5    # "buf":[B
    .end local v16    # "o":Ljava/io/OutputStream;
    .restart local v11    # "buf":[B
    .restart local v12    # "o":Ljava/io/OutputStream;
    goto :goto_4

    .line 94
    .end local v11    # "buf":[B
    .restart local v5    # "buf":[B
    .restart local v13    # "left":J
    :cond_6
    move-object v11, v5

    move-object/from16 v16, v6

    .line 100
    .end local v5    # "buf":[B
    .end local v13    # "left":J
    .restart local v11    # "buf":[B
    :try_start_5
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 101
    .end local v12    # "o":Ljava/io/OutputStream;
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 92
    .end local v11    # "buf":[B
    .restart local v5    # "buf":[B
    .restart local v12    # "o":Ljava/io/OutputStream;
    :catchall_1
    move-exception v0

    move-object v11, v5

    move-object v5, v0

    .end local v5    # "buf":[B
    .restart local v11    # "buf":[B
    :goto_4
    :try_start_6
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v6, v0

    :try_start_7
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "idx":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .end local v3    # "n":I
    .end local v4    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "cpio":Ljava/io/File;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_5
    throw v5

    .line 102
    .end local v11    # "buf":[B
    .end local v12    # "o":Ljava/io/OutputStream;
    .restart local v2    # "idx":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .restart local v3    # "n":I
    .restart local v4    # "r":Ljava/io/RandomAccessFile;
    .restart local v5    # "buf":[B
    .restart local p0    # "cpio":Ljava/io/File;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_7
    move-object v11, v5

    move-object/from16 v16, v6

    .end local v5    # "buf":[B
    .restart local v11    # "buf":[B
    invoke-virtual {v7}, Lcom/mimax/ai/engine/Cpio$Entry;->isLink()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v0, :cond_9

    .line 104
    :try_start_8
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 105
    :cond_8
    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v1, v7}, Lcom/mimax/ai/engine/Cpio;->linkTarget(Ljava/io/File;Lcom/mimax/ai/engine/Cpio$Entry;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-array v12, v6, [Ljava/lang/String;

    invoke-static {v5, v12}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v5

    new-array v6, v6, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v0, v5, v6}, Ljava/nio/file/Files;->createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_6

    .line 106
    :catchall_3
    move-exception v0

    :goto_6
    nop

    .line 108
    .end local v7    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .end local v8    # "rel":Ljava/lang/String;
    .end local v10    # "f":Ljava/io/File;
    :cond_9
    :goto_7
    move-object v5, v11

    move-object/from16 v6, v16

    goto/16 :goto_0

    .line 80
    .end local v11    # "buf":[B
    :catchall_4
    move-exception v0

    goto :goto_9

    .line 87
    .restart local v5    # "buf":[B
    .restart local v7    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .restart local v8    # "rel":Ljava/lang/String;
    :cond_a
    move-object/from16 v9, p1

    move-object v11, v5

    move-object/from16 v16, v6

    .line 82
    .end local v5    # "buf":[B
    .end local v7    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .end local v8    # "rel":Ljava/lang/String;
    .restart local v11    # "buf":[B
    :goto_8
    move-object v5, v11

    move-object/from16 v6, v16

    goto/16 :goto_0

    .end local v11    # "buf":[B
    .restart local v5    # "buf":[B
    :cond_b
    move-object/from16 v9, p1

    move-object v11, v5

    .line 109
    .end local v5    # "buf":[B
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 110
    .end local v4    # "r":Ljava/io/RandomAccessFile;
    return v3

    .line 80
    .restart local v4    # "r":Ljava/io/RandomAccessFile;
    :catchall_5
    move-exception v0

    move-object/from16 v9, p1

    :goto_9
    move-object v5, v0

    :try_start_9
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_a

    :catchall_6
    move-exception v0

    move-object v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a
    throw v5
.end method

.method static hex([BI)J
    .locals 4
    .param p0, "h"    # [B
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    :try_start_0
    new-instance v0, Ljava/lang/String;

    mul-int/lit8 v1, p1, 0x8

    add-int/lit8 v1, v1, 0x6

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v3, 0x8

    invoke-direct {v0, p0, v1, v3, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 29
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u062a\u0631\u0648\u064a\u0633\u0629 cpio \u062a\u0627\u0644\u0641\u0629"

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static index(Ljava/io/File;)Ljava/util/List;
    .locals 25
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Cpio$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v0

    .line 35
    .local v1, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    move-object/from16 v3, p0

    invoke-direct {v0, v3, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .line 36
    .local v2, "r":Ljava/io/RandomAccessFile;
    const-wide/16 v4, 0x0

    .local v4, "pos":J
    :try_start_0
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    .line 37
    .local v6, "len":J
    const/16 v0, 0x6e

    new-array v0, v0, [B

    .line 38
    .local v0, "h":[B
    const/4 v8, 0x0

    .line 39
    .local v8, "trailer":Z
    :goto_0
    const-wide/16 v9, 0x6e

    add-long v11, v4, v9

    cmp-long v11, v11, v6

    const/4 v12, 0x1

    if-gtz v11, :cond_6

    .line 40
    invoke-virtual {v2, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 41
    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 42
    new-instance v11, Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v14, 0x6

    const/4 v15, 0x0

    invoke-direct {v11, v0, v15, v14, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 43
    .local v11, "magic":Ljava/lang/String;
    const-string v13, "070701"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1

    const-string v13, "070702"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    goto :goto_1

    :cond_0
    new-instance v9, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u062a\u0648\u0642\u064a\u0639 cpio \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0639\u0646\u062f "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " (\u0644\u064a\u0633 newc)"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v9

    .line 44
    .restart local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "f":Ljava/io/File;
    :cond_1
    :goto_1
    new-instance v13, Lcom/mimax/ai/engine/Cpio$Entry;

    invoke-direct {v13}, Lcom/mimax/ai/engine/Cpio$Entry;-><init>()V

    .line 45
    .local v13, "e":Lcom/mimax/ai/engine/Cpio$Entry;
    const/16 v16, 0x0

    move/from16 v9, v16

    .local v9, "i":I
    :goto_2
    const/16 v10, 0xd

    if-ge v9, v10, :cond_2

    iget-object v10, v13, Lcom/mimax/ai/engine/Cpio$Entry;->hdr:[J

    invoke-static {v0, v9}, Lcom/mimax/ai/engine/Cpio;->hex([BI)J

    move-result-wide v19

    aput-wide v19, v10, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 46
    .end local v9    # "i":I
    :cond_2
    iget-object v9, v13, Lcom/mimax/ai/engine/Cpio$Entry;->hdr:[J

    aget-wide v14, v9, v12

    iput-wide v14, v13, Lcom/mimax/ai/engine/Cpio$Entry;->mode:J

    iget-object v9, v13, Lcom/mimax/ai/engine/Cpio$Entry;->hdr:[J

    const/4 v10, 0x6

    aget-wide v14, v9, v10

    iput-wide v14, v13, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    .line 47
    iget-object v9, v13, Lcom/mimax/ai/engine/Cpio$Entry;->hdr:[J

    const/16 v10, 0xb

    aget-wide v14, v9, v10

    move-wide v9, v14

    .line 48
    .local v9, "ns":J
    const-wide/16 v14, 0x1

    cmp-long v14, v9, v14

    if-ltz v14, :cond_5

    const-wide/16 v14, 0x1000

    cmp-long v14, v9, v14

    if-gtz v14, :cond_5

    .line 49
    long-to-int v14, v9

    new-array v14, v14, [B

    .line 50
    .local v14, "nb":[B
    invoke-virtual {v2, v14}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 51
    new-instance v15, Ljava/lang/String;

    array-length v12, v14

    const/16 v19, 0x1

    add-int/lit8 v12, v12, -0x1

    move-object/from16 v20, v0

    .end local v0    # "h":[B
    .local v20, "h":[B
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v3, 0x0

    invoke-direct {v15, v14, v3, v12, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v15, v13, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    .line 52
    const-wide/16 v15, 0x6e

    add-long/2addr v15, v4

    add-long/2addr v15, v9

    const-wide/16 v17, 0x3

    add-long v15, v15, v17

    const-wide/16 v21, -0x4

    move-wide/from16 v23, v4

    .end local v4    # "pos":J
    .local v23, "pos":J
    and-long v3, v15, v21

    .line 53
    .local v3, "dataStart":J
    iput-wide v3, v13, Lcom/mimax/ai/engine/Cpio$Entry;->dataOff:J

    .line 54
    move v0, v8

    move-wide v15, v9

    .end local v8    # "trailer":Z
    .end local v9    # "ns":J
    .local v0, "trailer":Z
    .local v15, "ns":J
    iget-wide v8, v13, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    add-long/2addr v8, v3

    add-long v8, v8, v17

    and-long v8, v8, v21

    .line 55
    .end local v23    # "pos":J
    .local v8, "pos":J
    iget-object v5, v13, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    const-string v10, "TRAILER!!!"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v0, 0x1

    move-wide v4, v8

    move v8, v0

    goto :goto_3

    .line 56
    :cond_3
    move-wide/from16 v17, v8

    .end local v8    # "pos":J
    .local v17, "pos":J
    iget-wide v8, v13, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    add-long/2addr v8, v3

    cmp-long v5, v8, v6

    if-gtz v5, :cond_4

    .line 57
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    move-object/from16 v3, p0

    move v8, v0

    move-wide/from16 v4, v17

    move-object/from16 v0, v20

    .end local v3    # "dataStart":J
    .end local v11    # "magic":Ljava/lang/String;
    .end local v13    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .end local v14    # "nb":[B
    .end local v15    # "ns":J
    goto/16 :goto_0

    .line 56
    .restart local v3    # "dataStart":J
    .restart local v11    # "magic":Ljava/lang/String;
    .restart local v13    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .restart local v14    # "nb":[B
    .restart local v15    # "ns":J
    :cond_4
    new-instance v5, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0623\u0631\u0634\u064a\u0641 cpio \u0645\u0628\u062a\u0648\u0631 \u0623\u062b\u0646\u0627\u0621 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v13, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    invoke-direct {v5, v8, v9}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v5

    .line 48
    .end local v3    # "dataStart":J
    .end local v14    # "nb":[B
    .end local v15    # "ns":J
    .end local v17    # "pos":J
    .end local v20    # "h":[B
    .local v0, "h":[B
    .restart local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    .restart local v4    # "pos":J
    .local v8, "trailer":Z
    .restart local v9    # "ns":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_5
    move-object/from16 v20, v0

    move-wide/from16 v23, v4

    move v0, v8

    move-wide v15, v9

    .end local v4    # "pos":J
    .end local v8    # "trailer":Z
    .end local v9    # "ns":J
    .local v0, "trailer":Z
    .restart local v15    # "ns":J
    .restart local v20    # "h":[B
    .restart local v23    # "pos":J
    new-instance v3, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v4, "\u0637\u0648\u0644 \u0627\u0633\u0645 cpio \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a"

    invoke-direct {v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    .end local v11    # "magic":Ljava/lang/String;
    .end local v13    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .end local v15    # "ns":J
    .end local v20    # "h":[B
    .end local v23    # "pos":J
    .local v0, "h":[B
    .restart local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    .restart local v4    # "pos":J
    .restart local v8    # "trailer":Z
    .restart local p0    # "f":Ljava/io/File;
    :cond_6
    move-object/from16 v20, v0

    move-wide/from16 v23, v4

    move v0, v8

    .line 59
    .end local v0    # "h":[B
    .restart local v20    # "h":[B
    :goto_3
    if-eqz v8, :cond_7

    .line 60
    .end local v4    # "pos":J
    .end local v6    # "len":J
    .end local v8    # "trailer":Z
    .end local v20    # "h":[B
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 61
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    return-object v1

    .line 59
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    .restart local v4    # "pos":J
    .restart local v6    # "len":J
    .restart local v8    # "trailer":Z
    .restart local v20    # "h":[B
    :cond_7
    :try_start_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0623\u0631\u0634\u064a\u0641 cpio \u0628\u0644\u0627 TRAILER (\u0645\u0628\u062a\u0648\u0631)"

    const/4 v9, 0x1

    invoke-direct {v0, v3, v9}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    .end local v4    # "pos":J
    .end local v6    # "len":J
    .end local v8    # "trailer":Z
    .end local v20    # "h":[B
    .restart local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "f":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v3
.end method

.method public static linkTarget(Ljava/io/File;Lcom/mimax/ai/engine/Cpio$Entry;)Ljava/lang/String;
    .locals 3
    .param p0, "f"    # Ljava/io/File;
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/lang/String;

    const-wide/16 v1, 0x1000

    invoke-static {p0, p1, v1, v2}, Lcom/mimax/ai/engine/Cpio;->read(Ljava/io/File;Lcom/mimax/ai/engine/Cpio$Entry;J)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method static pad4(Ljava/io/OutputStream;J)V
    .locals 8
    .param p0, "o"    # Ljava/io/OutputStream;
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    const-wide/16 v0, 0x0

    .local v0, "i":J
    :goto_0
    const-wide/16 v2, 0x4

    const-wide/16 v4, 0x3

    and-long v6, p1, v4

    sub-long/2addr v2, v6

    and-long/2addr v2, v4

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    .end local v0    # "i":J
    :cond_0
    return-void
.end method

.method public static read(Ljava/io/File;Lcom/mimax/ai/engine/Cpio$Entry;J)[B
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;
    .param p2, "max"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-wide v0, p1, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    cmp-long v0, v0, p2

    if-gtz v0, :cond_0

    .line 66
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    .local v0, "r":Ljava/io/RandomAccessFile;
    :try_start_0
    iget-wide v1, p1, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 68
    .local v1, "b":[B
    iget-wide v2, p1, Lcom/mimax/ai/engine/Cpio$Entry;->dataOff:J

    invoke-virtual {v0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 69
    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    nop

    .line 71
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 70
    return-object v1

    .line 66
    .end local v1    # "b":[B
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1

    .line 65
    .end local v0    # "r":Ljava/io/RandomAccessFile;
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0645\u0644\u0641 \u0643\u0628\u064a\u0631 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u0644\u0644\u0639\u0631\u0636"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static rewrite(Ljava/io/File;Ljava/util/List;Ljava/util/Map;Ljava/util/Set;Ljava/io/File;)V
    .locals 19
    .param p0, "src"    # Ljava/io/File;
    .param p4, "out"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Cpio$Entry;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    .local p1, "idx":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .local p2, "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .local p3, "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v1, p2

    move-object/from16 v2, p3

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    move-object/from16 v4, p0

    invoke-direct {v0, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .local v3, "r":Ljava/io/RandomAccessFile;
    :try_start_0
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    move-object/from16 v6, p4

    :try_start_1
    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v7, 0x10000

    invoke-direct {v0, v5, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    move-object v5, v0

    .line 118
    .local v5, "o":Ljava/io/OutputStream;
    :try_start_2
    new-array v0, v7, [B

    .line 119
    .local v0, "buf":[B
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-string v10, "%08X"

    const/16 v11, 0xd

    const-string v12, "070701"

    if-eqz v8, :cond_9

    :try_start_3
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimax/ai/engine/Cpio$Entry;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 120
    .local v8, "e":Lcom/mimax/ai/engine/Cpio$Entry;
    if-eqz v2, :cond_0

    :try_start_4
    iget-object v14, v8, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-interface {v2, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v14, :cond_0

    goto :goto_0

    .line 117
    .end local v0    # "buf":[B
    .end local v8    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v15, v3

    goto/16 :goto_a

    .line 121
    .restart local v0    # "buf":[B
    .restart local v8    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    :cond_0
    if-nez v1, :cond_1

    const/4 v14, 0x0

    goto :goto_1

    :cond_1
    :try_start_5
    iget-object v14, v8, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 122
    .local v14, "rep":[B
    :goto_1
    if-eqz v14, :cond_2

    :try_start_6
    array-length v15, v14
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object/from16 v16, v14

    .end local v14    # "rep":[B
    .local v16, "rep":[B
    int-to-long v13, v15

    goto :goto_2

    .end local v16    # "rep":[B
    .restart local v14    # "rep":[B
    :cond_2
    move-object/from16 v16, v14

    .end local v14    # "rep":[B
    .restart local v16    # "rep":[B
    :try_start_7
    iget-wide v13, v8, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    .line 123
    .local v13, "size":J
    :goto_2
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v8, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v15, "\u0000"

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    .line 124
    .local v9, "nb":[B
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object v12, v15

    .line 125
    .local v12, "h":Ljava/lang/StringBuilder;
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_3
    const-wide/16 v17, 0x0

    if-ge v15, v11, :cond_6

    .line 126
    const/4 v11, 0x6

    if-ne v15, v11, :cond_3

    move-wide/from16 v17, v13

    goto :goto_5

    :cond_3
    const/16 v11, 0xb

    if-ne v15, v11, :cond_4

    :try_start_8
    array-length v11, v9

    int-to-long v1, v11

    move-wide/from16 v17, v1

    goto :goto_5

    :cond_4
    const/16 v1, 0xc

    if-ne v15, v1, :cond_5

    :goto_4
    goto :goto_5

    :cond_5
    iget-object v1, v8, Lcom/mimax/ai/engine/Cpio$Entry;->hdr:[J

    aget-wide v17, v1, v15

    goto :goto_4

    :goto_5
    move-wide/from16 v1, v17

    .line 127
    .local v1, "v":J
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 125
    nop

    .end local v1    # "v":J
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/16 v11, 0xd

    goto :goto_3

    .line 129
    .end local v15    # "i":I
    :cond_6
    :try_start_9
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/io/OutputStream;->write([B)V

    .line 130
    invoke-virtual {v5, v9}, Ljava/io/OutputStream;->write([B)V

    .line 131
    array-length v1, v9

    add-int/lit8 v1, v1, 0x6e

    int-to-long v1, v1

    invoke-static {v5, v1, v2}, Lcom/mimax/ai/engine/Cpio;->pad4(Ljava/io/OutputStream;J)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 132
    if-eqz v16, :cond_7

    move-object/from16 v1, v16

    .end local v16    # "rep":[B
    .local v1, "rep":[B
    :try_start_a
    invoke-virtual {v5, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    move-object/from16 v16, v1

    move-object v15, v3

    goto :goto_7

    .line 134
    .end local v1    # "rep":[B
    .restart local v16    # "rep":[B
    :cond_7
    move-object/from16 v1, v16

    .end local v16    # "rep":[B
    .restart local v1    # "rep":[B
    :try_start_b
    iget-wide v10, v8, Lcom/mimax/ai/engine/Cpio$Entry;->dataOff:J

    invoke-virtual {v3, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 135
    iget-wide v10, v8, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    .local v10, "left":J
    :goto_6
    cmp-long v2, v10, v17

    if-lez v2, :cond_8

    .line 136
    array-length v2, v0

    move-object/from16 v16, v1

    .end local v1    # "rep":[B
    .restart local v16    # "rep":[B
    int-to-long v1, v2

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 137
    .local v1, "k":I
    const/4 v2, 0x0

    invoke-virtual {v3, v0, v2, v1}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 138
    invoke-virtual {v5, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 139
    move-object v15, v3

    .end local v3    # "r":Ljava/io/RandomAccessFile;
    .local v15, "r":Ljava/io/RandomAccessFile;
    int-to-long v2, v1

    sub-long/2addr v10, v2

    .line 140
    .end local v1    # "k":I
    move-object v3, v15

    move-object/from16 v1, v16

    goto :goto_6

    .line 135
    .end local v15    # "r":Ljava/io/RandomAccessFile;
    .end local v16    # "rep":[B
    .local v1, "rep":[B
    .restart local v3    # "r":Ljava/io/RandomAccessFile;
    :cond_8
    move-object/from16 v16, v1

    move-object v15, v3

    .line 142
    .end local v1    # "rep":[B
    .end local v3    # "r":Ljava/io/RandomAccessFile;
    .end local v10    # "left":J
    .restart local v15    # "r":Ljava/io/RandomAccessFile;
    .restart local v16    # "rep":[B
    :goto_7
    :try_start_c
    invoke-static {v5, v13, v14}, Lcom/mimax/ai/engine/Cpio;->pad4(Ljava/io/OutputStream;J)V

    .line 143
    .end local v8    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .end local v9    # "nb":[B
    .end local v12    # "h":Ljava/lang/StringBuilder;
    .end local v13    # "size":J
    .end local v16    # "rep":[B
    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object v3, v15

    goto/16 :goto_0

    .line 144
    .end local v15    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "r":Ljava/io/RandomAccessFile;
    :cond_9
    move-object v15, v3

    .end local v3    # "r":Ljava/io/RandomAccessFile;
    .restart local v15    # "r":Ljava/io/RandomAccessFile;
    const-string v1, "TRAILER!!!\u0000"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 145
    .local v1, "tn":[B
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 146
    .local v2, "h":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_8
    const/16 v7, 0xd

    if-ge v3, v7, :cond_c

    const/4 v8, 0x4

    if-ne v3, v8, :cond_a

    const/4 v8, 0x1

    move v9, v8

    const/16 v8, 0xb

    goto :goto_9

    :cond_a
    const/16 v8, 0xb

    if-ne v3, v8, :cond_b

    array-length v9, v1

    goto :goto_9

    :cond_b
    const/4 v9, 0x0

    :goto_9
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v10, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 147
    .end local v3    # "i":I
    :cond_c
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/OutputStream;->write([B)V

    .line 148
    invoke-virtual {v5, v1}, Ljava/io/OutputStream;->write([B)V

    .line 149
    array-length v3, v1

    add-int/lit8 v3, v3, 0x6e

    int-to-long v7, v3

    invoke-static {v5, v7, v8}, Lcom/mimax/ai/engine/Cpio;->pad4(Ljava/io/OutputStream;J)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 150
    .end local v0    # "buf":[B
    .end local v1    # "tn":[B
    .end local v2    # "h":Ljava/lang/StringBuilder;
    :try_start_d
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .end local v5    # "o":Ljava/io/OutputStream;
    invoke-virtual {v15}, Ljava/io/RandomAccessFile;->close()V

    .line 151
    .end local v15    # "r":Ljava/io/RandomAccessFile;
    return-void

    .line 117
    .restart local v5    # "o":Ljava/io/OutputStream;
    .restart local v15    # "r":Ljava/io/RandomAccessFile;
    :catchall_1
    move-exception v0

    move-object v1, v0

    goto :goto_a

    .end local v15    # "r":Ljava/io/RandomAccessFile;
    .local v3, "r":Ljava/io/RandomAccessFile;
    :catchall_2
    move-exception v0

    move-object v15, v3

    move-object v1, v0

    .end local v3    # "r":Ljava/io/RandomAccessFile;
    .restart local v15    # "r":Ljava/io/RandomAccessFile;
    :goto_a
    :try_start_e
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    goto :goto_b

    :catchall_3
    move-exception v0

    move-object v2, v0

    :try_start_f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v15    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "idx":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .end local p2    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .end local p3    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p4    # "out":Ljava/io/File;
    :goto_b
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .end local v5    # "o":Ljava/io/OutputStream;
    .restart local v15    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "idx":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Cpio$Entry;>;"
    .restart local p2    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .restart local p3    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p4    # "out":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object v1, v0

    goto :goto_d

    .end local v15    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "r":Ljava/io/RandomAccessFile;
    :catchall_5
    move-exception v0

    goto :goto_c

    :catchall_6
    move-exception v0

    move-object/from16 v6, p4

    :goto_c
    move-object v15, v3

    move-object v1, v0

    .end local v3    # "r":Ljava/io/RandomAccessFile;
    .restart local v15    # "r":Ljava/io/RandomAccessFile;
    :goto_d
    :try_start_10
    invoke-virtual {v15}, Ljava/io/RandomAccessFile;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_e

    :catchall_7
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v1
.end method
