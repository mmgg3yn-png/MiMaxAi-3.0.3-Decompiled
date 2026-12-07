.class public final Lcom/mimax/ai/engine/Archives;
.super Ljava/lang/Object;
.source "Archives.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Archives$Item;,
        Lcom/mimax/ai/engine/Archives$Report;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static copyEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;[J)J
    .locals 14
    .param p0, "z"    # Ljava/util/zip/ZipFile;
    .param p1, "e"    # Ljava/util/zip/ZipEntry;
    .param p2, "out"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p4, "progress"    # [J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 88
    :cond_0
    const/4 v1, 0x0

    .line 89
    .local v1, "ok":Z
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    move-object v2, v0

    .line 90
    .local v2, "crc":Ljava/util/zip/CRC32;
    const-wide/16 v3, 0x0

    .line 91
    .local v3, "w":J
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    move-object v5, v0

    .local v5, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-object/from16 v7, p2

    :try_start_2
    invoke-direct {v6, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v6, v0

    .line 92
    .local v6, "o":Ljava/io/OutputStream;
    const/high16 v0, 0x10000

    :try_start_3
    new-array v0, v0, [B

    .line 94
    .local v0, "b":[B
    :goto_0
    invoke-virtual {v5, v0}, Ljava/io/InputStream;->read([B)I

    move-result v8

    move v9, v8

    .local v9, "n":I
    if-lez v8, :cond_2

    .line 95
    if-eqz p3, :cond_1

    invoke-virtual/range {p3 .. p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 96
    :cond_1
    const/4 v8, 0x0

    invoke-virtual {v6, v0, v8, v9}, Ljava/io/OutputStream;->write([BII)V

    .line 97
    invoke-virtual {v2, v0, v8, v9}, Ljava/util/zip/CRC32;->update([BII)V

    .line 98
    int-to-long v10, v9

    add-long/2addr v3, v10

    goto :goto_0

    .line 100
    :cond_2
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v10

    const-wide/16 v12, -0x1

    cmp-long v8, v10, v12

    if-eqz v8, :cond_4

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v10

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v12

    cmp-long v8, v10, v12

    if-nez v8, :cond_3

    goto :goto_1

    :cond_3
    new-instance v8, Ljava/util/zip/ZipException;

    const-string v10, "\u0645\u062c\u0645\u0648\u0639 CRC \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 (\u0627\u0644\u0645\u0644\u0641 \u062a\u0627\u0644\u0641)"

    invoke-direct {v8, v10}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    .end local v1    # "ok":Z
    .end local v2    # "crc":Ljava/util/zip/CRC32;
    .end local v3    # "w":J
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v6    # "o":Ljava/io/OutputStream;
    .end local p0    # "z":Ljava/util/zip/ZipFile;
    .end local p1    # "e":Ljava/util/zip/ZipEntry;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":[J
    throw v8

    .line 101
    .restart local v1    # "ok":Z
    .restart local v2    # "crc":Ljava/util/zip/CRC32;
    .restart local v3    # "w":J
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v6    # "o":Ljava/io/OutputStream;
    .restart local p0    # "z":Ljava/util/zip/ZipFile;
    .restart local p1    # "e":Ljava/util/zip/ZipEntry;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":[J
    :cond_4
    :goto_1
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v8, v10, v12

    if-ltz v8, :cond_6

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v10

    cmp-long v8, v3, v10

    if-nez v8, :cond_5

    goto :goto_2

    :cond_5
    new-instance v8, Ljava/util/zip/ZipException;

    const-string v10, "\u0627\u0644\u062d\u062c\u0645 \u0627\u0644\u0645\u0641\u0643\u0648\u0643 \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 \u0627\u0644\u0645\u0639\u0644\u0646"

    invoke-direct {v8, v10}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    .end local v1    # "ok":Z
    .end local v2    # "crc":Ljava/util/zip/CRC32;
    .end local v3    # "w":J
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v6    # "o":Ljava/io/OutputStream;
    .end local p0    # "z":Ljava/util/zip/ZipFile;
    .end local p1    # "e":Ljava/util/zip/ZipEntry;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":[J
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 102
    .restart local v1    # "ok":Z
    .restart local v2    # "crc":Ljava/util/zip/CRC32;
    .restart local v3    # "w":J
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v6    # "o":Ljava/io/OutputStream;
    .restart local p0    # "z":Ljava/util/zip/ZipFile;
    .restart local p1    # "e":Ljava/util/zip/ZipEntry;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":[J
    :cond_6
    :goto_2
    const/4 v1, 0x1

    .line 103
    nop

    .line 104
    :try_start_4
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v5, :cond_7

    :try_start_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 105
    :cond_7
    if-nez v1, :cond_8

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 103
    :cond_8
    return-wide v3

    .line 91
    .end local v0    # "b":[B
    .end local v9    # "n":I
    :catchall_0
    move-exception v0

    move-object v8, v0

    :try_start_6
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_7
    invoke-virtual {v8, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "ok":Z
    .end local v2    # "crc":Ljava/util/zip/CRC32;
    .end local v3    # "w":J
    .end local v5    # "in":Ljava/io/InputStream;
    .end local p0    # "z":Ljava/util/zip/ZipFile;
    .end local p1    # "e":Ljava/util/zip/ZipEntry;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":[J
    :goto_3
    throw v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v6    # "o":Ljava/io/OutputStream;
    .restart local v1    # "ok":Z
    .restart local v2    # "crc":Ljava/util/zip/CRC32;
    .restart local v3    # "w":J
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local p0    # "z":Ljava/util/zip/ZipFile;
    .restart local p1    # "e":Ljava/util/zip/ZipEntry;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":[J
    :catchall_2
    move-exception v0

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object/from16 v7, p2

    :goto_4
    move-object v6, v0

    if-eqz v5, :cond_9

    :try_start_8
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object v8, v0

    :try_start_9
    invoke-virtual {v6, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "ok":Z
    .end local v2    # "crc":Ljava/util/zip/CRC32;
    .end local v3    # "w":J
    .end local p0    # "z":Ljava/util/zip/ZipFile;
    .end local p1    # "e":Ljava/util/zip/ZipEntry;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":[J
    :cond_9
    :goto_5
    throw v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 105
    .end local v5    # "in":Ljava/io/InputStream;
    .restart local v1    # "ok":Z
    .restart local v2    # "crc":Ljava/util/zip/CRC32;
    .restart local v3    # "w":J
    .restart local p0    # "z":Ljava/util/zip/ZipFile;
    .restart local p1    # "e":Ljava/util/zip/ZipEntry;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":[J
    :catchall_5
    move-exception v0

    goto :goto_6

    :catchall_6
    move-exception v0

    move-object/from16 v7, p2

    :goto_6
    if-nez v1, :cond_a

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 106
    :cond_a
    throw v0
.end method

.method public static extract(Ljava/io/File;Ljava/io/File;Ljava/util/Set;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Archives$Report;
    .locals 18
    .param p0, "f"    # Ljava/io/File;
    .param p1, "dest"    # Ljava/io/File;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mimax/ai/engine/Io$Progress;",
            "Lcom/mimax/ai/engine/Io$Cancel;",
            ")",
            "Lcom/mimax/ai/engine/Archives$Report;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    .local p2, "only":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    new-instance v0, Lcom/mimax/ai/engine/Archives$Report;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Archives$Report;-><init>()V

    move-object v5, v0

    .line 117
    .local v5, "r":Lcom/mimax/ai/engine/Archives$Report;
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v7, p0

    invoke-direct {v0, v7, v6}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_5

    move-object v6, v0

    .line 118
    .local v6, "z":Ljava/util/zip/ZipFile;
    const-wide/16 v8, 0x0

    .line 119
    .local v8, "total":J
    :try_start_1
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    .line 120
    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v10, :cond_2

    .line 121
    :try_start_2
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/zip/ZipEntry;

    .line 122
    .local v10, "e":Ljava/util/zip/ZipEntry;
    if-eqz v2, :cond_0

    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v11

    if-nez v11, :cond_1

    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    cmp-long v11, v11, v13

    if-lez v11, :cond_1

    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-long/2addr v8, v11

    .line 124
    .end local v10    # "e":Ljava/util/zip/ZipEntry;
    :cond_1
    goto :goto_0

    .line 117
    .end local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v8    # "total":J
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v17, v6

    goto/16 :goto_6

    .line 125
    .restart local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v8    # "total":J
    :cond_2
    :try_start_3
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    .line 126
    invoke-static {v1, v8, v9}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 127
    const-wide/16 v10, 0x0

    .line 128
    .local v10, "done":J
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v12

    .line 129
    .end local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .local v12, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_1
    invoke-interface {v12}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 130
    invoke-interface {v12}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v13, v0

    .line 131
    .local v13, "e":Ljava/util/zip/ZipEntry;
    if-eqz v2, :cond_3

    :try_start_4
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    move-object/from16 v17, v6

    goto/16 :goto_5

    .line 132
    :cond_3
    if-eqz v4, :cond_4

    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 134
    :cond_4
    :try_start_5
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mimax/ai/engine/Io;->safeChild(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object v14, v0

    .line 135
    .local v14, "out":Ljava/io/File;
    :try_start_6
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const-wide/16 v15, 0x1

    if-eqz v0, :cond_5

    :try_start_7
    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    iget-wide v0, v5, Lcom/mimax/ai/engine/Archives$Report;->dirs:J

    add-long/2addr v0, v15

    iput-wide v0, v5, Lcom/mimax/ai/engine/Archives$Report;->dirs:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v17, v6

    goto :goto_5

    .line 137
    :cond_5
    const/4 v0, 0x0

    :try_start_8
    invoke-static {v6, v13, v14, v4, v0}, Lcom/mimax/ai/engine/Archives;->copyEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;[J)J

    move-result-wide v0
    :try_end_8
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_8 .. :try_end_8} :catch_3
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 138
    .local v0, "w":J
    add-long/2addr v10, v0

    move-object/from16 v17, v6

    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .local v17, "z":Ljava/util/zip/ZipFile;
    :try_start_9
    iget-wide v6, v5, Lcom/mimax/ai/engine/Archives$Report;->files:J

    add-long/2addr v6, v15

    iput-wide v6, v5, Lcom/mimax/ai/engine/Archives$Report;->files:J

    iget-wide v6, v5, Lcom/mimax/ai/engine/Archives$Report;->bytes:J

    add-long/2addr v6, v0

    iput-wide v6, v5, Lcom/mimax/ai/engine/Archives$Report;->bytes:J

    .line 139
    if-eqz v3, :cond_6

    invoke-interface {v3, v10, v11, v8, v9}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_9
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 144
    .end local v0    # "w":J
    :cond_6
    goto :goto_3

    .line 142
    :catch_0
    move-exception v0

    goto :goto_2

    .line 140
    :catch_1
    move-exception v0

    goto :goto_4

    .line 142
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    .restart local v6    # "z":Ljava/util/zip/ZipFile;
    :catch_2
    move-exception v0

    move-object/from16 v17, v6

    .line 143
    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .local v0, "ex":Ljava/io/IOException;
    .restart local v17    # "z":Ljava/util/zip/ZipFile;
    :goto_2
    :try_start_a
    iget-object v1, v5, Lcom/mimax/ai/engine/Archives$Report;->errors:Ljava/util/List;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    .end local v0    # "ex":Ljava/io/IOException;
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v14    # "out":Ljava/io/File;
    :goto_3
    move-object/from16 v7, p0

    move-object/from16 v1, p1

    move-object/from16 v6, v17

    goto/16 :goto_1

    .line 140
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    .restart local v6    # "z":Ljava/util/zip/ZipFile;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v14    # "out":Ljava/io/File;
    :catch_3
    move-exception v0

    move-object/from16 v17, v6

    .line 141
    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .local v0, "ce":Lcom/mimax/ai/engine/Io$CancelledException;
    .restart local v17    # "z":Ljava/util/zip/ZipFile;
    :goto_4
    nop

    .end local v5    # "r":Lcom/mimax/ai/engine/Archives$Report;
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "only":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0

    .line 134
    .end local v0    # "ce":Lcom/mimax/ai/engine/Io$CancelledException;
    .end local v14    # "out":Ljava/io/File;
    .restart local v5    # "r":Lcom/mimax/ai/engine/Archives$Report;
    .restart local v6    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "only":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catch_4
    move-exception v0

    move-object/from16 v17, v6

    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .local v0, "ex":Ljava/io/IOException;
    .restart local v17    # "z":Ljava/util/zip/ZipFile;
    iget-object v1, v5, Lcom/mimax/ai/engine/Archives$Report;->errors:Ljava/util/List;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 129
    .end local v0    # "ex":Ljava/io/IOException;
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    .restart local v6    # "z":Ljava/util/zip/ZipFile;
    :goto_5
    move-object/from16 v7, p0

    move-object/from16 v1, p1

    move-object/from16 v6, v17

    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .restart local v17    # "z":Ljava/util/zip/ZipFile;
    goto/16 :goto_1

    .line 117
    .end local v8    # "total":J
    .end local v10    # "done":J
    .end local v12    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :catchall_1
    move-exception v0

    move-object v1, v0

    goto :goto_6

    .line 129
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    .restart local v6    # "z":Ljava/util/zip/ZipFile;
    .restart local v8    # "total":J
    .restart local v10    # "done":J
    .restart local v12    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_7
    move-object/from16 v17, v6

    .line 146
    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .end local v8    # "total":J
    .end local v10    # "done":J
    .end local v12    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v17    # "z":Ljava/util/zip/ZipFile;
    :try_start_b
    invoke-virtual/range {v17 .. v17}, Ljava/util/zip/ZipFile;->close()V
    :try_end_b
    .catch Ljava/util/zip/ZipException; {:try_start_b .. :try_end_b} :catch_5

    .line 148
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    nop

    .line 149
    return-object v5

    .line 117
    .restart local v6    # "z":Ljava/util/zip/ZipFile;
    :catchall_2
    move-exception v0

    move-object/from16 v17, v6

    move-object v1, v0

    .end local v6    # "z":Ljava/util/zip/ZipFile;
    .restart local v17    # "z":Ljava/util/zip/ZipFile;
    :goto_6
    :try_start_c
    invoke-virtual/range {v17 .. v17}, Ljava/util/zip/ZipFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_d
    invoke-virtual {v1, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v5    # "r":Lcom/mimax/ai/engine/Archives$Report;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "only":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_7
    throw v1
    :try_end_d
    .catch Ljava/util/zip/ZipException; {:try_start_d .. :try_end_d} :catch_5

    .line 146
    .end local v17    # "z":Ljava/util/zip/ZipFile;
    .restart local v5    # "r":Lcom/mimax/ai/engine/Archives$Report;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "only":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catch_5
    move-exception v0

    .line 147
    .local v0, "e":Ljava/util/zip/ZipException;
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0623\u0631\u0634\u064a\u0641 ZIP \u062a\u0627\u0644\u0641: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/util/zip/ZipException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static extractOne(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/util/zip/ZipFile;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V

    .line 80
    .local v0, "z":Ljava/util/zip/ZipFile;
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    .line 81
    .local v1, "e":Ljava/util/zip/ZipEntry;
    if-eqz v1, :cond_0

    .line 82
    const/4 v2, 0x0

    invoke-static {v0, v1, p2, v2, v2}, Lcom/mimax/ai/engine/Archives;->copyEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;[J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    nop

    .end local v1    # "e":Ljava/util/zip/ZipEntry;
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 84
    .end local v0    # "z":Ljava/util/zip/ZipFile;
    return-void

    .line 81
    .restart local v0    # "z":Ljava/util/zip/ZipFile;
    .restart local v1    # "e":Ljava/util/zip/ZipEntry;
    :cond_0
    :try_start_1
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0644\u0645\u062f\u062e\u0644 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "out":Ljava/io/File;
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    .end local v1    # "e":Ljava/util/zip/ZipEntry;
    .restart local v0    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "out":Ljava/io/File;
    :catchall_0
    move-exception v1

    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static extractTar(Ljava/io/File;ZLjava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)I
    .locals 33
    .param p0, "f"    # Ljava/io/File;
    .param p1, "gz"    # Z
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->mkdirs()Z

    .line 223
    const/4 v1, 0x0

    .line 224
    .local v1, "count":I
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v4, 0x10000

    invoke-direct {v0, v2, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, v0

    .line 225
    .local v2, "raw":Ljava/io/InputStream;
    if-eqz p1, :cond_0

    :try_start_1
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v0, v2, v4}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 224
    :catchall_0
    move-exception v0

    move-object/from16 v14, p2

    :goto_0
    move-object v3, v0

    goto/16 :goto_18

    .line 225
    :cond_0
    move-object v0, v2

    :goto_1
    move-object v5, v0

    .line 226
    .local v5, "in":Ljava/io/InputStream;
    const/16 v6, 0x200

    :try_start_2
    new-array v0, v6, [B

    move-object v7, v0

    .line 227
    .local v7, "h":[B
    const/4 v0, 0x0

    .line 228
    .local v0, "longName":Ljava/lang/String;
    const/4 v8, 0x0

    .line 230
    .local v8, "zeros":I
    :cond_1
    :goto_2
    if-eqz p3, :cond_2

    invoke-virtual/range {p3 .. p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 231
    :cond_2
    const/4 v9, 0x0

    .line 232
    .local v9, "o":I
    :goto_3
    if-ge v9, v6, :cond_4

    rsub-int v10, v9, 0x200

    invoke-virtual {v5, v7, v9, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v10

    .local v10, "r":I
    if-gez v10, :cond_3

    goto :goto_4

    :cond_3
    add-int/2addr v9, v10

    .end local v10    # "r":I
    goto :goto_3

    .line 233
    :cond_4
    :goto_4
    if-nez v9, :cond_5

    goto :goto_7

    .line 234
    :cond_5
    if-lt v9, v6, :cond_1c

    .line 235
    const/4 v11, 0x1

    .line 236
    .local v11, "allZero":Z
    array-length v12, v7

    const/4 v13, 0x0

    move v14, v13

    :goto_5
    if-ge v14, v12, :cond_7

    aget-byte v15, v7, v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    .local v15, "b":B
    if-eqz v15, :cond_6

    const/4 v11, 0x0

    goto :goto_6

    .end local v15    # "b":B
    :cond_6
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    .line 237
    :cond_7
    :goto_6
    if-eqz v11, :cond_8

    add-int/lit8 v8, v8, 0x1

    const/4 v10, 0x2

    if-lt v8, v10, :cond_1

    .line 280
    .end local v0    # "longName":Ljava/lang/String;
    .end local v7    # "h":[B
    .end local v8    # "zeros":I
    .end local v9    # "o":I
    .end local v11    # "allZero":Z
    :goto_7
    :try_start_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .end local v5    # "in":Ljava/io/InputStream;
    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/util/zip/ZipException; {:try_start_4 .. :try_end_4} :catch_1

    .line 282
    .end local v2    # "raw":Ljava/io/InputStream;
    nop

    .line 283
    return v1

    .line 238
    .restart local v0    # "longName":Ljava/lang/String;
    .restart local v2    # "raw":Ljava/io/InputStream;
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v7    # "h":[B
    .restart local v8    # "zeros":I
    .restart local v9    # "o":I
    .restart local v11    # "allZero":Z
    :cond_8
    const/4 v8, 0x0

    .line 239
    const-wide/16 v14, 0x0

    .line 240
    .local v14, "sum":J
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_8
    const/16 v10, 0x94

    const/16 v4, 0x9c

    if-ge v12, v6, :cond_a

    if-lt v12, v10, :cond_9

    if-ge v12, v4, :cond_9

    const-wide/16 v16, 0x20

    move-wide/from16 v31, v16

    move-object/from16 v17, v7

    move-wide/from16 v6, v31

    goto :goto_9

    :cond_9
    :try_start_5
    aget-byte v4, v7, v12

    and-int/lit16 v4, v4, 0xff

    move-object/from16 v17, v7

    .end local v7    # "h":[B
    .local v17, "h":[B
    int-to-long v6, v4

    :goto_9
    add-long/2addr v14, v6

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v7, v17

    const/high16 v4, 0x10000

    const/16 v6, 0x200

    goto :goto_8

    .end local v17    # "h":[B
    .restart local v7    # "h":[B
    :cond_a
    move-object/from16 v17, v7

    .line 241
    .end local v7    # "h":[B
    .end local v12    # "i":I
    .restart local v17    # "h":[B
    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v12, 0x8

    move-object/from16 v4, v17

    .end local v17    # "h":[B
    .local v4, "h":[B
    invoke-direct {v6, v4, v10, v12, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v7, "\u0000"

    const-string v10, ""

    invoke-virtual {v6, v7, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 242
    .local v6, "cs":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1b

    invoke-static {v6, v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v19

    cmp-long v7, v19, v14

    if-nez v7, :cond_1b

    .line 243
    const/16 v7, 0x64

    invoke-static {v4, v13, v7}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v10

    .local v10, "name":Ljava/lang/String;
    const/16 v7, 0x159

    const/16 v12, 0x9b

    invoke-static {v4, v7, v12}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v7

    .line 244
    .local v7, "prefix":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v12
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    const-string v13, "/"

    if-nez v12, :cond_b

    :try_start_6
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object v10, v12

    .line 245
    :cond_b
    const/16 v12, 0x9c

    aget-byte v18, v4, v12

    if-nez v18, :cond_c

    const/16 v12, 0x30

    goto :goto_a

    :cond_c
    const/16 v18, 0x9c

    aget-byte v18, v4, v18

    move/from16 v12, v18

    :goto_a
    int-to-char v12, v12

    .line 246
    .local v12, "type":C
    invoke-static {v4}, Lcom/mimax/ai/engine/Archives;->tarSize([B)J

    move-result-wide v22

    move-wide/from16 v24, v22

    .line 247
    .local v24, "size":J
    const-wide/16 v22, 0x200

    move-object/from16 v18, v6

    move-object/from16 v26, v7

    move-wide/from16 v6, v24

    .end local v7    # "prefix":Ljava/lang/String;
    .end local v24    # "size":J
    .local v6, "size":J
    .local v18, "cs":Ljava/lang/String;
    .local v26, "prefix":Ljava/lang/String;
    rem-long v24, v6, v22

    sub-long v24, v22, v24

    rem-long v24, v24, v22

    move-wide/from16 v22, v24

    .line 248
    .local v22, "pad":J
    const/16 v3, 0x4c

    if-ne v12, v3, :cond_d

    .line 249
    long-to-int v3, v6

    new-array v3, v3, [B

    .line 250
    .local v3, "d":[B
    new-instance v13, Ljava/io/DataInputStream;

    invoke-direct {v13, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v13, v3}, Ljava/io/DataInputStream;->readFully([B)V

    .line 251
    move/from16 v25, v8

    move/from16 v24, v9

    move-wide/from16 v8, v22

    .end local v9    # "o":I
    .end local v22    # "pad":J
    .local v8, "pad":J
    .local v24, "o":I
    .local v25, "zeros":I
    invoke-static {v5, v8, v9}, Lcom/mimax/ai/engine/Archives;->skipN(Ljava/io/InputStream;J)V

    .line 252
    array-length v13, v3

    move-object/from16 v22, v10

    const/4 v10, 0x0

    .end local v10    # "name":Ljava/lang/String;
    .local v22, "name":Ljava/lang/String;
    invoke-static {v3, v10, v13}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v10

    move-object v0, v10

    .line 253
    const/16 v6, 0x200

    move-object/from16 v3, p0

    move-object v7, v4

    move/from16 v8, v25

    const/high16 v4, 0x10000

    goto/16 :goto_2

    .line 255
    .end local v3    # "d":[B
    .end local v24    # "o":I
    .end local v25    # "zeros":I
    .local v8, "zeros":I
    .restart local v9    # "o":I
    .restart local v10    # "name":Ljava/lang/String;
    .local v22, "pad":J
    :cond_d
    move/from16 v25, v8

    move/from16 v24, v9

    move-wide/from16 v8, v22

    move-object/from16 v22, v10

    .end local v9    # "o":I
    .end local v10    # "name":Ljava/lang/String;
    .local v8, "pad":J
    .local v22, "name":Ljava/lang/String;
    .restart local v24    # "o":I
    .restart local v25    # "zeros":I
    const/16 v3, 0x78

    if-eq v12, v3, :cond_1a

    const/16 v3, 0x67

    if-eq v12, v3, :cond_1a

    const/16 v3, 0x4b

    if-ne v12, v3, :cond_e

    move-object/from16 v17, v4

    move-wide/from16 v29, v6

    move/from16 v21, v11

    move/from16 v23, v12

    move-wide/from16 v27, v14

    move-object/from16 v14, p2

    goto/16 :goto_15

    .line 256
    :cond_e
    if-eqz v0, :cond_f

    move-object v10, v0

    .end local v22    # "name":Ljava/lang/String;
    .restart local v10    # "name":Ljava/lang/String;
    const/4 v0, 0x0

    move-object v3, v0

    goto :goto_b

    .end local v10    # "name":Ljava/lang/String;
    .restart local v22    # "name":Ljava/lang/String;
    :cond_f
    move-object v3, v0

    move-object/from16 v10, v22

    .line 257
    .end local v0    # "longName":Ljava/lang/String;
    .end local v22    # "name":Ljava/lang/String;
    .local v3, "longName":Ljava/lang/String;
    .restart local v10    # "name":Ljava/lang/String;
    :goto_b
    move-object/from16 v19, v3

    move-wide/from16 v27, v14

    const/16 v0, 0x64

    const/16 v3, 0x8

    .end local v3    # "longName":Ljava/lang/String;
    .end local v14    # "sum":J
    .local v19, "longName":Ljava/lang/String;
    .local v27, "sum":J
    invoke-static {v4, v0, v3}, Lcom/mimax/ai/engine/Archives;->tarOctal([BII)J

    move-result-wide v14
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    long-to-int v3, v14

    .line 258
    .local v3, "mode":I
    move-object/from16 v14, p2

    :try_start_7
    invoke-static {v14, v10}, Lcom/mimax/ai/engine/Io;->safeChild(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    move-object v15, v0

    .line 259
    .local v15, "out":Ljava/io/File;
    const/16 v0, 0x35

    if-eq v12, v0, :cond_19

    invoke-virtual {v10, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    move-object/from16 v17, v4

    move-wide/from16 v29, v6

    move/from16 v21, v11

    move/from16 v23, v12

    goto/16 :goto_14

    .line 260
    :cond_10
    const/16 v0, 0x30

    if-eq v12, v0, :cond_14

    const/16 v0, 0x37

    if-ne v12, v0, :cond_11

    move-object/from16 v17, v4

    move/from16 v21, v11

    move v4, v12

    goto :goto_f

    .line 274
    :cond_11
    const/16 v0, 0x32

    if-ne v12, v0, :cond_13

    .line 275
    const/16 v0, 0x9d

    const/16 v13, 0x64

    invoke-static {v4, v0, v13}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    move-object v13, v0

    .line 276
    .local v13, "target":Ljava/lang/String;
    :try_start_8
    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v0, :cond_12

    :try_start_9
    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object/from16 v17, v4

    move/from16 v21, v11

    goto :goto_d

    :cond_12
    :goto_c
    :try_start_a
    invoke-virtual {v15}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-object/from16 v17, v4

    move/from16 v21, v11

    const/4 v4, 0x0

    .end local v4    # "h":[B
    .end local v11    # "allZero":Z
    .restart local v17    # "h":[B
    .local v21, "allZero":Z
    :try_start_b
    new-array v11, v4, [Ljava/lang/String;

    invoke-static {v13, v11}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v11

    new-array v4, v4, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v0, v11, v4}, Ljava/nio/file/Files;->createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    goto :goto_d

    .end local v17    # "h":[B
    .end local v21    # "allZero":Z
    .restart local v4    # "h":[B
    .restart local v11    # "allZero":Z
    :catchall_3
    move-exception v0

    move-object/from16 v17, v4

    move/from16 v21, v11

    .line 277
    .end local v4    # "h":[B
    .end local v11    # "allZero":Z
    .restart local v17    # "h":[B
    .restart local v21    # "allZero":Z
    :goto_d
    move v4, v12

    .end local v12    # "type":C
    .local v4, "type":C
    add-long v11, v6, v8

    :try_start_c
    invoke-static {v5, v11, v12}, Lcom/mimax/ai/engine/Archives;->skipN(Ljava/io/InputStream;J)V

    .end local v13    # "target":Ljava/lang/String;
    goto :goto_e

    .line 278
    .end local v17    # "h":[B
    .end local v21    # "allZero":Z
    .local v4, "h":[B
    .restart local v11    # "allZero":Z
    .restart local v12    # "type":C
    :cond_13
    move-object/from16 v17, v4

    move/from16 v21, v11

    move v4, v12

    .end local v11    # "allZero":Z
    .end local v12    # "type":C
    .local v4, "type":C
    .restart local v17    # "h":[B
    .restart local v21    # "allZero":Z
    add-long v11, v6, v8

    invoke-static {v5, v11, v12}, Lcom/mimax/ai/engine/Archives;->skipN(Ljava/io/InputStream;J)V

    :goto_e
    goto/16 :goto_11

    .line 260
    .end local v17    # "h":[B
    .end local v21    # "allZero":Z
    .local v4, "h":[B
    .restart local v11    # "allZero":Z
    .restart local v12    # "type":C
    :cond_14
    move-object/from16 v17, v4

    move/from16 v21, v11

    move v4, v12

    .line 261
    .end local v11    # "allZero":Z
    .end local v12    # "type":C
    .local v4, "type":C
    .restart local v17    # "h":[B
    .restart local v21    # "allZero":Z
    :goto_f
    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 262
    :cond_15
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v11}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    move-object v11, v0

    .line 263
    .local v11, "os":Ljava/io/OutputStream;
    const/high16 v12, 0x10000

    :try_start_d
    new-array v0, v12, [B
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 264
    .local v0, "b":[B
    move-wide/from16 v22, v6

    move-wide/from16 v12, v22

    .local v12, "left":J
    :goto_10
    const-wide/16 v22, 0x0

    cmp-long v22, v12, v22

    if-lez v22, :cond_17

    .line 265
    move/from16 v23, v4

    .end local v4    # "type":C
    .local v23, "type":C
    :try_start_e
    array-length v4, v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    move-wide/from16 v29, v6

    .end local v6    # "size":J
    .local v29, "size":J
    int-to-long v6, v4

    :try_start_f
    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v4, v6

    const/4 v6, 0x0

    invoke-virtual {v5, v0, v6, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 266
    .local v4, "r":I
    if-ltz v4, :cond_16

    .line 267
    invoke-virtual {v11, v0, v6, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 268
    int-to-long v6, v4

    sub-long/2addr v12, v6

    .line 269
    .end local v4    # "r":I
    move/from16 v4, v23

    move-wide/from16 v6, v29

    goto :goto_10

    .line 266
    .restart local v4    # "r":I
    :cond_16
    new-instance v6, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v0

    .end local v0    # "b":[B
    .local v22, "b":[B
    const-string v0, "\u0623\u0631\u0634\u064a\u0641 tar \u0645\u0628\u062a\u0648\u0631 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0645\u0644\u0641 "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x1

    invoke-direct {v6, v0, v7}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "count":I
    .end local v2    # "raw":Ljava/io/InputStream;
    .end local v3    # "mode":I
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v8    # "pad":J
    .end local v10    # "name":Ljava/lang/String;
    .end local v11    # "os":Ljava/io/OutputStream;
    .end local v15    # "out":Ljava/io/File;
    .end local v17    # "h":[B
    .end local v18    # "cs":Ljava/lang/String;
    .end local v19    # "longName":Ljava/lang/String;
    .end local v21    # "allZero":Z
    .end local v23    # "type":C
    .end local v24    # "o":I
    .end local v25    # "zeros":I
    .end local v26    # "prefix":Ljava/lang/String;
    .end local v27    # "sum":J
    .end local v29    # "size":J
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "gz":Z
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v6
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 262
    .end local v4    # "r":I
    .end local v12    # "left":J
    .end local v22    # "b":[B
    .restart local v1    # "count":I
    .restart local v2    # "raw":Ljava/io/InputStream;
    .restart local v3    # "mode":I
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v8    # "pad":J
    .restart local v10    # "name":Ljava/lang/String;
    .restart local v11    # "os":Ljava/io/OutputStream;
    .restart local v15    # "out":Ljava/io/File;
    .restart local v17    # "h":[B
    .restart local v18    # "cs":Ljava/lang/String;
    .restart local v19    # "longName":Ljava/lang/String;
    .restart local v21    # "allZero":Z
    .restart local v23    # "type":C
    .restart local v24    # "o":I
    .restart local v25    # "zeros":I
    .restart local v26    # "prefix":Ljava/lang/String;
    .restart local v27    # "sum":J
    .restart local v29    # "size":J
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "gz":Z
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_4
    move-exception v0

    move-object v4, v0

    goto :goto_12

    .end local v29    # "size":J
    .restart local v6    # "size":J
    :catchall_5
    move-exception v0

    move-wide/from16 v29, v6

    move-object v4, v0

    .end local v6    # "size":J
    .restart local v29    # "size":J
    goto :goto_12

    .line 264
    .end local v23    # "type":C
    .end local v29    # "size":J
    .restart local v0    # "b":[B
    .local v4, "type":C
    .restart local v6    # "size":J
    .restart local v12    # "left":J
    :cond_17
    move-object/from16 v22, v0

    move/from16 v23, v4

    move-wide/from16 v29, v6

    .line 270
    .end local v0    # "b":[B
    .end local v4    # "type":C
    .end local v6    # "size":J
    .end local v12    # "left":J
    .restart local v23    # "type":C
    .restart local v29    # "size":J
    :try_start_10
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V

    .line 271
    .end local v11    # "os":Ljava/io/OutputStream;
    invoke-static {v5, v8, v9}, Lcom/mimax/ai/engine/Archives;->skipN(Ljava/io/InputStream;J)V

    .line 272
    and-int/lit8 v0, v3, 0x49

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    const/4 v4, 0x0

    invoke-virtual {v15, v0, v4}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 273
    :cond_18
    add-int/lit8 v1, v1, 0x1

    .line 279
    .end local v3    # "mode":I
    .end local v8    # "pad":J
    .end local v10    # "name":Ljava/lang/String;
    .end local v15    # "out":Ljava/io/File;
    .end local v18    # "cs":Ljava/lang/String;
    .end local v21    # "allZero":Z
    .end local v23    # "type":C
    .end local v24    # "o":I
    .end local v26    # "prefix":Ljava/lang/String;
    .end local v27    # "sum":J
    .end local v29    # "size":J
    :goto_11
    const/high16 v4, 0x10000

    const/16 v6, 0x200

    move-object/from16 v3, p0

    move-object/from16 v7, v17

    move-object/from16 v0, v19

    move/from16 v8, v25

    goto/16 :goto_2

    .line 262
    .restart local v3    # "mode":I
    .restart local v4    # "type":C
    .restart local v6    # "size":J
    .restart local v8    # "pad":J
    .restart local v10    # "name":Ljava/lang/String;
    .restart local v11    # "os":Ljava/io/OutputStream;
    .restart local v15    # "out":Ljava/io/File;
    .restart local v18    # "cs":Ljava/lang/String;
    .restart local v21    # "allZero":Z
    .restart local v24    # "o":I
    .restart local v26    # "prefix":Ljava/lang/String;
    .restart local v27    # "sum":J
    :catchall_6
    move-exception v0

    move/from16 v23, v4

    move-wide/from16 v29, v6

    move-object v4, v0

    .end local v4    # "type":C
    .end local v6    # "size":J
    .restart local v23    # "type":C
    .restart local v29    # "size":J
    :goto_12
    :try_start_11
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_13

    :catchall_7
    move-exception v0

    move-object v6, v0

    :try_start_12
    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "count":I
    .end local v2    # "raw":Ljava/io/InputStream;
    .end local v5    # "in":Ljava/io/InputStream;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "gz":Z
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_13
    throw v4

    .line 259
    .end local v17    # "h":[B
    .end local v21    # "allZero":Z
    .end local v23    # "type":C
    .end local v29    # "size":J
    .restart local v1    # "count":I
    .restart local v2    # "raw":Ljava/io/InputStream;
    .local v4, "h":[B
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v6    # "size":J
    .local v11, "allZero":Z
    .local v12, "type":C
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "gz":Z
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_19
    move-object/from16 v17, v4

    move-wide/from16 v29, v6

    move/from16 v21, v11

    move/from16 v23, v12

    .end local v4    # "h":[B
    .end local v6    # "size":J
    .end local v11    # "allZero":Z
    .end local v12    # "type":C
    .restart local v17    # "h":[B
    .restart local v21    # "allZero":Z
    .restart local v23    # "type":C
    .restart local v29    # "size":J
    :goto_14
    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z

    const/high16 v4, 0x10000

    const/16 v6, 0x200

    move-object/from16 v3, p0

    move-object/from16 v7, v17

    move-object/from16 v0, v19

    move/from16 v8, v25

    goto/16 :goto_2

    .line 255
    .end local v3    # "mode":I
    .end local v10    # "name":Ljava/lang/String;
    .end local v15    # "out":Ljava/io/File;
    .end local v17    # "h":[B
    .end local v19    # "longName":Ljava/lang/String;
    .end local v21    # "allZero":Z
    .end local v23    # "type":C
    .end local v27    # "sum":J
    .end local v29    # "size":J
    .local v0, "longName":Ljava/lang/String;
    .restart local v4    # "h":[B
    .restart local v6    # "size":J
    .restart local v11    # "allZero":Z
    .restart local v12    # "type":C
    .restart local v14    # "sum":J
    .local v22, "name":Ljava/lang/String;
    :cond_1a
    move-object/from16 v17, v4

    move-wide/from16 v29, v6

    move/from16 v21, v11

    move/from16 v23, v12

    move-wide/from16 v27, v14

    move-object/from16 v14, p2

    .end local v4    # "h":[B
    .end local v6    # "size":J
    .end local v11    # "allZero":Z
    .end local v12    # "type":C
    .end local v14    # "sum":J
    .restart local v17    # "h":[B
    .restart local v21    # "allZero":Z
    .restart local v23    # "type":C
    .restart local v27    # "sum":J
    .restart local v29    # "size":J
    :goto_15
    add-long v3, v29, v8

    invoke-static {v5, v3, v4}, Lcom/mimax/ai/engine/Archives;->skipN(Ljava/io/InputStream;J)V

    const/high16 v4, 0x10000

    const/16 v6, 0x200

    move-object/from16 v3, p0

    move-object/from16 v7, v17

    move/from16 v8, v25

    goto/16 :goto_2

    .line 242
    .end local v17    # "h":[B
    .end local v18    # "cs":Ljava/lang/String;
    .end local v21    # "allZero":Z
    .end local v22    # "name":Ljava/lang/String;
    .end local v23    # "type":C
    .end local v24    # "o":I
    .end local v25    # "zeros":I
    .end local v26    # "prefix":Ljava/lang/String;
    .end local v27    # "sum":J
    .end local v29    # "size":J
    .restart local v4    # "h":[B
    .local v6, "cs":Ljava/lang/String;
    .local v8, "zeros":I
    .restart local v9    # "o":I
    .restart local v11    # "allZero":Z
    .restart local v14    # "sum":J
    :cond_1b
    move-object/from16 v17, v4

    move-object/from16 v18, v6

    move/from16 v25, v8

    move/from16 v24, v9

    move/from16 v21, v11

    move-wide/from16 v27, v14

    move-object/from16 v14, p2

    .end local v4    # "h":[B
    .end local v6    # "cs":Ljava/lang/String;
    .end local v8    # "zeros":I
    .end local v9    # "o":I
    .end local v11    # "allZero":Z
    .end local v14    # "sum":J
    .restart local v17    # "h":[B
    .restart local v18    # "cs":Ljava/lang/String;
    .restart local v21    # "allZero":Z
    .restart local v24    # "o":I
    .restart local v25    # "zeros":I
    .restart local v27    # "sum":J
    new-instance v3, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v4, "\u062a\u0631\u0648\u064a\u0633\u0629 tar \u062a\u0627\u0644\u0641\u0629 (\u0645\u062c\u0645\u0648\u0639 \u0627\u0644\u062a\u062d\u0642\u0642 \u0644\u0627 \u064a\u0637\u0627\u0628\u0642)"

    invoke-direct {v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "count":I
    .end local v2    # "raw":Ljava/io/InputStream;
    .end local v5    # "in":Ljava/io/InputStream;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "gz":Z
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v3

    .line 234
    .end local v17    # "h":[B
    .end local v18    # "cs":Ljava/lang/String;
    .end local v21    # "allZero":Z
    .end local v24    # "o":I
    .end local v25    # "zeros":I
    .end local v27    # "sum":J
    .restart local v1    # "count":I
    .restart local v2    # "raw":Ljava/io/InputStream;
    .restart local v5    # "in":Ljava/io/InputStream;
    .local v7, "h":[B
    .restart local v8    # "zeros":I
    .restart local v9    # "o":I
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "gz":Z
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_1c
    move-object/from16 v14, p2

    move-object/from16 v17, v7

    move/from16 v24, v9

    .end local v7    # "h":[B
    .end local v9    # "o":I
    .restart local v17    # "h":[B
    .restart local v24    # "o":I
    new-instance v3, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v4, "\u0623\u0631\u0634\u064a\u0641 tar \u0645\u0628\u062a\u0648\u0631"

    const/4 v6, 0x1

    invoke-direct {v3, v4, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "count":I
    .end local v2    # "raw":Ljava/io/InputStream;
    .end local v5    # "in":Ljava/io/InputStream;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "gz":Z
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    .line 224
    .end local v0    # "longName":Ljava/lang/String;
    .end local v8    # "zeros":I
    .end local v17    # "h":[B
    .end local v24    # "o":I
    .restart local v1    # "count":I
    .restart local v2    # "raw":Ljava/io/InputStream;
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "gz":Z
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_8
    move-exception v0

    goto :goto_16

    :catchall_9
    move-exception v0

    move-object/from16 v14, p2

    :goto_16
    move-object v3, v0

    :try_start_13
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    goto :goto_17

    :catchall_a
    move-exception v0

    move-object v4, v0

    :try_start_14
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "count":I
    .end local v2    # "raw":Ljava/io/InputStream;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "gz":Z
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_17
    throw v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    .end local v5    # "in":Ljava/io/InputStream;
    .restart local v1    # "count":I
    .restart local v2    # "raw":Ljava/io/InputStream;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "gz":Z
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_b
    move-exception v0

    goto/16 :goto_0

    :goto_18
    :try_start_15
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    goto :goto_19

    :catchall_c
    move-exception v0

    move-object v4, v0

    :try_start_16
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "count":I
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "gz":Z
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_19
    throw v3
    :try_end_16
    .catch Ljava/util/zip/ZipException; {:try_start_16 .. :try_end_16} :catch_0

    .line 280
    .end local v2    # "raw":Ljava/io/InputStream;
    .restart local v1    # "count":I
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "gz":Z
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catch_0
    move-exception v0

    goto :goto_1a

    :catch_1
    move-exception v0

    move-object/from16 v14, p2

    .line 281
    .local v0, "e":Ljava/util/zip/ZipException;
    :goto_1a
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0645\u0644\u0641 tar.gz \u062a\u0627\u0644\u0641: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/zip/ZipException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static gunzip(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 6
    .param p0, "in"    # Ljava/io/File;
    .param p1, "out"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    const/4 v0, 0x0

    .line 302
    .local v0, "ok":Z
    :try_start_0
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 303
    .local v1, "g":Ljava/io/InputStream;
    :try_start_1
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 304
    .local v2, "o":Ljava/io/OutputStream;
    const/high16 v3, 0x10000

    :try_start_2
    new-array v3, v3, [B

    .line 306
    .local v3, "b":[B
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-lez v4, :cond_1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 307
    :cond_1
    const/4 v0, 0x1

    .line 308
    .end local v3    # "b":[B
    .end local v5    # "n":I
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v2    # "o":Ljava/io/OutputStream;
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/util/zip/ZipException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 313
    .end local v1    # "g":Ljava/io/InputStream;
    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 315
    :cond_2
    return-void

    .line 302
    .restart local v1    # "g":Ljava/io/InputStream;
    .restart local v2    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_6
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "ok":Z
    .end local v1    # "g":Ljava/io/InputStream;
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_1
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v2    # "o":Ljava/io/OutputStream;
    .restart local v0    # "ok":Z
    .restart local v1    # "g":Ljava/io/InputStream;
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_2
    move-exception v2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v3

    :try_start_8
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "ok":Z
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_2
    throw v2
    :try_end_8
    .catch Ljava/util/zip/ZipException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/EOFException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 313
    .end local v1    # "g":Ljava/io/InputStream;
    .restart local v0    # "ok":Z
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_4
    move-exception v1

    goto :goto_3

    .line 310
    :catch_0
    move-exception v1

    .line 311
    .local v1, "e":Ljava/io/EOFException;
    :try_start_9
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0628\u064a\u0627\u0646\u0627\u062a gzip \u0645\u0628\u062a\u0648\u0631\u0629"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v0    # "ok":Z
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v2

    .line 308
    .end local v1    # "e":Ljava/io/EOFException;
    .restart local v0    # "ok":Z
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catch_1
    move-exception v1

    .line 309
    .local v1, "e":Ljava/util/zip/ZipException;
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0628\u064a\u0627\u0646\u0627\u062a gzip \u062a\u0627\u0644\u0641\u0629: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/zip/ZipException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v0    # "ok":Z
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    .end local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 313
    .end local v1    # "e":Ljava/util/zip/ZipException;
    .restart local v0    # "ok":Z
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    .restart local p2    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_3
    if-nez v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 314
    :cond_3
    throw v1
.end method

.method public static gzip(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .param p0, "in"    # Ljava/io/File;
    .param p1, "out"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 319
    .local v0, "i":Ljava/io/InputStream;
    :try_start_0
    new-instance v1, Ljava/util/zip/GZIPOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 320
    .local v1, "o":Ljava/io/OutputStream;
    const/high16 v2, 0x10000

    :try_start_1
    new-array v2, v2, [B

    .line 322
    .local v2, "b":[B
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 323
    .end local v2    # "b":[B
    .end local v4    # "n":I
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v1    # "o":Ljava/io/OutputStream;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 324
    .end local v0    # "i":Ljava/io/InputStream;
    return-void

    .line 318
    .restart local v0    # "i":Ljava/io/InputStream;
    .restart local v1    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "i":Ljava/io/InputStream;
    .end local p0    # "in":Ljava/io/File;
    .end local p1    # "out":Ljava/io/File;
    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v1    # "o":Ljava/io/OutputStream;
    .restart local v0    # "i":Ljava/io/InputStream;
    .restart local p0    # "in":Ljava/io/File;
    .restart local p1    # "out":Ljava/io/File;
    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
.end method

.method public static isZip(Ljava/io/File;)Z
    .locals 7
    .param p0, "f"    # Ljava/io/File;

    .line 36
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    .local v1, "in":Ljava/io/InputStream;
    const/4 v2, 0x4

    :try_start_1
    new-array v3, v2, [B

    .line 38
    .local v3, "h":[B
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-ne v4, v2, :cond_1

    aget-byte v2, v3, v0

    const/16 v4, 0x50

    if-ne v2, v4, :cond_1

    const/4 v2, 0x1

    aget-byte v4, v3, v2

    const/16 v5, 0x4b

    if-ne v4, v5, :cond_1

    const/4 v4, 0x2

    aget-byte v5, v3, v4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_0

    aget-byte v4, v3, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x5

    if-ne v4, v5, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    move v2, v0

    .line 39
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 38
    return v2

    .line 36
    .end local v3    # "h":[B
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "f":Ljava/io/File;
    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 39
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    return v0
.end method

.method public static list(Ljava/io/File;)Ljava/util/List;
    .locals 7
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Archives$Item;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Archives$Item;>;"
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    .local v1, "z":Ljava/util/zip/ZipFile;
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 46
    .local v2, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 47
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 48
    .local v3, "e":Ljava/util/zip/ZipEntry;
    new-instance v4, Lcom/mimax/ai/engine/Archives$Item;

    invoke-direct {v4}, Lcom/mimax/ai/engine/Archives$Item;-><init>()V

    .line 49
    .local v4, "i":Lcom/mimax/ai/engine/Archives$Item;
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/mimax/ai/engine/Archives$Item;->size:J

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/mimax/ai/engine/Archives$Item;->packed:J

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/mimax/ai/engine/Archives$Item;->crc:J

    .line 50
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    iput-boolean v5, v4, Lcom/mimax/ai/engine/Archives$Item;->dir:Z

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v5

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    iput-boolean v5, v4, Lcom/mimax/ai/engine/Archives$Item;->stored:Z

    .line 51
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    nop

    .end local v3    # "e":Ljava/util/zip/ZipEntry;
    .end local v4    # "i":Lcom/mimax/ai/engine/Archives$Item;
    goto :goto_0

    .line 53
    .end local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catch Ljava/util/zip/ZipException; {:try_start_2 .. :try_end_2} :catch_0

    .line 55
    .end local v1    # "z":Ljava/util/zip/ZipFile;
    nop

    .line 56
    return-object v0

    .line 44
    .restart local v1    # "z":Ljava/util/zip/ZipFile;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Archives$Item;>;"
    .end local p0    # "f":Ljava/io/File;
    :goto_2
    throw v2
    :try_end_4
    .catch Ljava/util/zip/ZipException; {:try_start_4 .. :try_end_4} :catch_0

    .line 53
    .end local v1    # "z":Ljava/util/zip/ZipFile;
    .restart local v0    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Archives$Item;>;"
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 54
    .local v1, "e":Ljava/util/zip/ZipException;
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0623\u0631\u0634\u064a\u0641 ZIP \u062a\u0627\u0644\u0641: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/zip/ZipException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static read(Ljava/io/File;Ljava/lang/String;J)[B
    .locals 8
    .param p0, "f"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "max"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/util/zip/ZipFile;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V

    .line 62
    .local v0, "z":Ljava/util/zip/ZipFile;
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    .line 63
    .local v1, "e":Ljava/util/zip/ZipEntry;
    if-eqz v1, :cond_6

    .line 64
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    cmp-long v2, v2, p2

    if-gtz v2, :cond_5

    .line 65
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 66
    .local v2, "bo":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Ljava/util/zip/CRC32;

    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    .line 67
    .local v3, "crc":Ljava/util/zip/CRC32;
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 68
    .local v4, "in":Ljava/io/InputStream;
    const v5, 0x8000

    :try_start_1
    new-array v5, v5, [B

    .line 70
    .local v5, "b":[B
    :goto_0
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_0

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v3, v5, v6, v7}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 71
    .end local v5    # "b":[B
    .end local v7    # "n":I
    :cond_0
    if-eqz v4, :cond_1

    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 72
    .end local v4    # "in":Ljava/io/InputStream;
    :cond_1
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    new-instance v4, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0645\u062c\u0645\u0648\u0639 CRC \u0644\u0627 \u064a\u0637\u0627\u0628\u0642: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v0    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "max":J
    throw v4

    .line 73
    .restart local v0    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "max":J
    :cond_3
    :goto_1
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 74
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 73
    return-object v4

    .line 67
    .restart local v4    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v5

    if-eqz v4, :cond_4

    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    :try_start_4
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "max":J
    :cond_4
    :goto_2
    throw v5

    .line 64
    .end local v2    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "crc":Ljava/util/zip/CRC32;
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v0    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "max":J
    :cond_5
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0644\u0645\u0644\u0641 \u0643\u0628\u064a\u0631 ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") \u0644\u0644\u0645\u0639\u0627\u064a\u0646\u0629"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "max":J
    throw v2

    .line 63
    .restart local v0    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "max":J
    :cond_6
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0644\u0645\u062f\u062e\u0644 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "max":J
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 61
    .end local v1    # "e":Ljava/util/zip/ZipEntry;
    .restart local v0    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "max":J
    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
.end method

.method public static rewrite(Ljava/io/File;Ljava/util/Map;Ljava/util/Set;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 19
    .param p0, "src"    # Ljava/io/File;
    .param p3, "out"    # Ljava/io/File;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "Lcom/mimax/ai/engine/Io$Cancel;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    .local p1, "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .local p2, "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 179
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x400

    add-long/2addr v3, v5

    invoke-static {v0, v3, v4}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 180
    const/4 v3, 0x0

    .line 181
    .local v3, "ok":Z
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    move-object/from16 v5, p0

    :try_start_1
    invoke-direct {v0, v5, v4}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    move-object v4, v0

    .line 182
    .local v4, "z":Ljava/util/zip/ZipFile;
    :try_start_2
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v6, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move-object/from16 v8, p3

    :try_start_3
    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v9, 0x10000

    invoke-direct {v6, v7, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v6, v7}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move-object v6, v0

    .line 183
    .local v6, "zo":Ljava/util/zip/ZipOutputStream;
    :try_start_4
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    move-object v7, v0

    .line 184
    .local v7, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    new-array v0, v9, [B

    move-object v9, v0

    .line 185
    .local v9, "buf":[B
    :goto_0
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    const/4 v10, 0x0

    if-eqz v0, :cond_c

    .line 186
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    move-object v11, v0

    .line 187
    .local v11, "e":Ljava/util/zip/ZipEntry;
    if-eqz p4, :cond_0

    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 188
    :cond_0
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 189
    .local v12, "n":Ljava/lang/String;
    if-eqz v2, :cond_1

    invoke-interface {v2, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 190
    :cond_1
    if-nez v1, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :goto_1
    move-object v13, v0

    .line 191
    .local v13, "rep":[B
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, v12}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    move-object v14, v0

    .line 192
    .local v14, "ne":Ljava/util/zip/ZipEntry;
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getTime()J

    move-result-wide v15

    const-wide/16 v17, -0x1

    cmp-long v0, v15, v17

    if-eqz v0, :cond_3

    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getTime()J

    move-result-wide v0

    invoke-virtual {v14, v0, v1}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 193
    :cond_3
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v6, v14}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    move-object/from16 v1, p1

    goto :goto_0

    .line 194
    :cond_4
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v0

    if-nez v0, :cond_6

    .line 195
    invoke-virtual {v14, v10}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 196
    if-eqz v13, :cond_5

    .line 197
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .local v0, "cr":Ljava/util/zip/CRC32;
    invoke-virtual {v0, v13}, Ljava/util/zip/CRC32;->update([B)V

    .line 198
    array-length v1, v13

    move-object/from16 v16, v11

    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .local v16, "e":Ljava/util/zip/ZipEntry;
    int-to-long v10, v1

    invoke-virtual {v14, v10, v11}, Ljava/util/zip/ZipEntry;->setSize(J)V

    array-length v1, v13

    int-to-long v10, v1

    invoke-virtual {v14, v10, v11}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v10

    invoke-virtual {v14, v10, v11}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 199
    .end local v0    # "cr":Ljava/util/zip/CRC32;
    goto :goto_2

    .line 200
    .end local v16    # "e":Ljava/util/zip/ZipEntry;
    .restart local v11    # "e":Ljava/util/zip/ZipEntry;
    :cond_5
    move-object/from16 v16, v11

    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "e":Ljava/util/zip/ZipEntry;
    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    invoke-virtual {v14, v0, v1}, Ljava/util/zip/ZipEntry;->setSize(J)V

    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    invoke-virtual {v14, v0, v1}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v0

    invoke-virtual {v14, v0, v1}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_2

    .line 194
    .end local v16    # "e":Ljava/util/zip/ZipEntry;
    .restart local v11    # "e":Ljava/util/zip/ZipEntry;
    :cond_6
    move-object/from16 v16, v11

    .line 203
    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "e":Ljava/util/zip/ZipEntry;
    :goto_2
    invoke-virtual {v6, v14}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 204
    if-eqz v13, :cond_7

    invoke-virtual {v6, v13}, Ljava/util/zip/ZipOutputStream;->write([B)V

    move-object/from16 v1, v16

    goto :goto_4

    .line 205
    :cond_7
    move-object/from16 v1, v16

    .end local v16    # "e":Ljava/util/zip/ZipEntry;
    .local v1, "e":Ljava/util/zip/ZipEntry;
    invoke-virtual {v4, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object v10, v0

    .line 207
    .local v10, "in":Ljava/io/InputStream;
    :goto_3
    :try_start_5
    invoke-virtual {v10, v9}, Ljava/io/InputStream;->read([B)I

    move-result v0

    move v11, v0

    .local v11, "k":I
    if-lez v0, :cond_9

    if-eqz p4, :cond_8

    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    :cond_8
    const/4 v0, 0x0

    invoke-virtual {v6, v9, v0, v11}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    .line 208
    .end local v11    # "k":I
    :cond_9
    if-eqz v10, :cond_a

    :try_start_6
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 209
    .end local v10    # "in":Ljava/io/InputStream;
    :cond_a
    :goto_4
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 210
    .end local v1    # "e":Ljava/util/zip/ZipEntry;
    .end local v12    # "n":Ljava/lang/String;
    .end local v13    # "rep":[B
    .end local v14    # "ne":Ljava/util/zip/ZipEntry;
    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 205
    .restart local v1    # "e":Ljava/util/zip/ZipEntry;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v12    # "n":Ljava/lang/String;
    .restart local v13    # "rep":[B
    .restart local v14    # "ne":Ljava/util/zip/ZipEntry;
    :catchall_0
    move-exception v0

    move-object v11, v0

    if-eqz v10, :cond_b

    :try_start_7
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v15, v0

    :try_start_8
    invoke-virtual {v11, v15}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "ok":Z
    .end local v4    # "z":Ljava/util/zip/ZipFile;
    .end local v6    # "zo":Ljava/util/zip/ZipOutputStream;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .end local p2    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_b
    :goto_5
    throw v11
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 211
    .end local v1    # "e":Ljava/util/zip/ZipEntry;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v12    # "n":Ljava/lang/String;
    .end local v13    # "rep":[B
    .end local v14    # "ne":Ljava/util/zip/ZipEntry;
    .restart local v3    # "ok":Z
    .restart local v4    # "z":Ljava/util/zip/ZipFile;
    .restart local v6    # "zo":Ljava/util/zip/ZipOutputStream;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .restart local p2    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_c
    const/4 v3, 0x1

    .line 212
    .end local v7    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v9    # "buf":[B
    :try_start_9
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .end local v6    # "zo":Ljava/util/zip/ZipOutputStream;
    :try_start_a
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 213
    .end local v4    # "z":Ljava/util/zip/ZipFile;
    if-nez v3, :cond_d

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    .line 215
    :cond_d
    invoke-static/range {p3 .. p3}, Lcom/mimax/ai/engine/Archives;->test(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 216
    .local v0, "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 217
    return-void

    .line 216
    :cond_e
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0623\u0631\u0634\u064a\u0641 \u0627\u0644\u0646\u0627\u062a\u062c: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v6, 0x0

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 181
    .end local v0    # "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v4    # "z":Ljava/util/zip/ZipFile;
    .restart local v6    # "zo":Ljava/util/zip/ZipOutputStream;
    :catchall_2
    move-exception v0

    move-object v1, v0

    :try_start_b
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object v7, v0

    :try_start_c
    invoke-virtual {v1, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "ok":Z
    .end local v4    # "z":Ljava/util/zip/ZipFile;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .end local p2    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_6
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .end local v6    # "zo":Ljava/util/zip/ZipOutputStream;
    .restart local v3    # "ok":Z
    .restart local v4    # "z":Ljava/util/zip/ZipFile;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .restart local p2    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_4
    move-exception v0

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object/from16 v8, p3

    :goto_7
    move-object v1, v0

    :try_start_d
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v0

    move-object v6, v0

    :try_start_e
    invoke-virtual {v1, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "ok":Z
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .end local p2    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_8
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 213
    .end local v4    # "z":Ljava/util/zip/ZipFile;
    .restart local v3    # "ok":Z
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "replace":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .restart local p2    # "delete":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_7
    move-exception v0

    goto :goto_a

    :catchall_8
    move-exception v0

    goto :goto_9

    :catchall_9
    move-exception v0

    move-object/from16 v5, p0

    :goto_9
    move-object/from16 v8, p3

    :goto_a
    if-nez v3, :cond_f

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    .line 214
    :cond_f
    throw v0

    .line 178
    .end local v3    # "ok":Z
    :cond_10
    move-object/from16 v5, p0

    move-object/from16 v8, p3

    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642 \u0627\u0644\u0623\u0635\u0644 \u0645\u0628\u0627\u0634\u0631\u0629"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static skipN(Ljava/io/InputStream;J)V
    .locals 5
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 296
    .local v0, "b":[B
    :goto_0
    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-lez v1, :cond_1

    array-length v1, v0

    int-to-long v1, v1

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .local v1, "r":I
    if-ltz v1, :cond_0

    int-to-long v2, v1

    sub-long/2addr p1, v2

    .end local v1    # "r":I
    goto :goto_0

    .restart local v1    # "r":I
    :cond_0
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0623\u0631\u0634\u064a\u0641 tar \u0645\u0628\u062a\u0648\u0631"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v2

    .line 297
    .end local v1    # "r":I
    :cond_1
    return-void
.end method

.method static tarOctal([BII)J
    .locals 8
    .param p0, "h"    # [B
    .param p1, "off"    # I
    .param p2, "len"    # I

    .line 287
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0x80

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    aget-byte v0, p0, p1

    and-int/lit8 v0, v0, 0x7f

    int-to-long v2, v0

    .local v2, "v":J
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_0

    shl-long v4, v2, v1

    add-int v6, p1, v0

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    or-long v2, v4, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .end local v0    # "i":I
    :cond_0
    return-wide v2

    .line 288
    .end local v2    # "v":J
    :cond_1
    new-instance v0, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, p2, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "\u0000"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 289
    .local v0, "s":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-wide/16 v1, 0x0

    goto :goto_1

    :cond_2
    invoke-static {v0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    :goto_1
    return-wide v1
.end method

.method static tarSize([B)J
    .locals 2
    .param p0, "h"    # [B

    .line 292
    const/16 v0, 0x7c

    const/16 v1, 0xc

    invoke-static {p0, v0, v1}, Lcom/mimax/ai/engine/Archives;->tarOctal([BII)J

    move-result-wide v0

    return-wide v0
.end method

.method public static test(Ljava/io/File;)Ljava/util/List;
    .locals 15
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 155
    .local v0, "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_1

    .line 156
    .local v1, "z":Ljava/util/zip/ZipFile;
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 157
    .local v2, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    const/high16 v3, 0x10000

    new-array v3, v3, [B

    .line 158
    .local v3, "b":[B
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 159
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 160
    .local v4, "e":Ljava/util/zip/ZipEntry;
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 161
    :cond_0
    new-instance v5, Ljava/util/zip/CRC32;

    invoke-direct {v5}, Ljava/util/zip/CRC32;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 162
    .local v5, "crc":Ljava/util/zip/CRC32;
    const-wide/16 v6, 0x0

    .line 163
    .local v6, "w":J
    :try_start_2
    invoke-virtual {v1, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v8
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 165
    .local v8, "in":Ljava/io/InputStream;
    :goto_1
    :try_start_3
    invoke-virtual {v8, v3}, Ljava/io/InputStream;->read([B)I

    move-result v9

    move v10, v9

    .local v10, "n":I
    if-lez v9, :cond_1

    const/4 v9, 0x0

    invoke-virtual {v5, v3, v9, v10}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long v11, v10

    add-long/2addr v6, v11

    goto :goto_1

    .line 166
    :cond_1
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v11

    const-wide/16 v13, -0x1

    cmp-long v9, v11, v13

    if-eqz v9, :cond_2

    invoke-virtual {v5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v11

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v13

    cmp-long v9, v11, v13

    if-eqz v9, :cond_2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, ": CRC \u0644\u0627 \u064a\u0637\u0627\u0628\u0642"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 167
    :cond_2
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    cmp-long v9, v11, v13

    if-ltz v9, :cond_3

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    cmp-long v9, v6, v11

    if-eqz v9, :cond_3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, ": \u0627\u0644\u062d\u062c\u0645 \u0644\u0627 \u064a\u0637\u0627\u0628\u0642"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 168
    .end local v10    # "n":I
    :cond_3
    :goto_2
    if-eqz v8, :cond_5

    :try_start_4
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    .line 163
    :catchall_0
    move-exception v9

    if-eqz v8, :cond_4

    :try_start_5
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v10

    :try_start_6
    invoke-virtual {v9, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "z":Ljava/util/zip/ZipFile;
    .end local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v3    # "b":[B
    .end local v4    # "e":Ljava/util/zip/ZipEntry;
    .end local v5    # "crc":Ljava/util/zip/CRC32;
    .end local v6    # "w":J
    .end local p0    # "f":Ljava/io/File;
    :cond_4
    :goto_3
    throw v9
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 168
    .end local v8    # "in":Ljava/io/InputStream;
    .restart local v0    # "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "z":Ljava/util/zip/ZipFile;
    .restart local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v3    # "b":[B
    .restart local v4    # "e":Ljava/util/zip/ZipEntry;
    .restart local v5    # "crc":Ljava/util/zip/CRC32;
    .restart local v6    # "w":J
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v8

    .local v8, "ex":Ljava/io/IOException;
    :try_start_7
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ": "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v8}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 169
    .end local v4    # "e":Ljava/util/zip/ZipEntry;
    .end local v5    # "crc":Ljava/util/zip/CRC32;
    .end local v6    # "w":J
    .end local v8    # "ex":Ljava/io/IOException;
    :cond_5
    :goto_4
    goto/16 :goto_0

    .line 170
    .end local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v3    # "b":[B
    :cond_6
    :try_start_8
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catch Ljava/util/zip/ZipException; {:try_start_8 .. :try_end_8} :catch_1

    .line 172
    .end local v1    # "z":Ljava/util/zip/ZipFile;
    nop

    .line 173
    return-object v0

    .line 155
    .restart local v1    # "z":Ljava/util/zip/ZipFile;
    :catchall_2
    move-exception v2

    :try_start_9
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v3

    :try_start_a
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "f":Ljava/io/File;
    :goto_5
    throw v2
    :try_end_a
    .catch Ljava/util/zip/ZipException; {:try_start_a .. :try_end_a} :catch_1

    .line 170
    .end local v1    # "z":Ljava/util/zip/ZipFile;
    .restart local v0    # "errs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p0    # "f":Ljava/io/File;
    :catch_1
    move-exception v1

    .line 171
    .local v1, "e":Ljava/util/zip/ZipException;
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0623\u0631\u0634\u064a\u0641 ZIP \u062a\u0627\u0644\u0641: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/zip/ZipException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2
.end method
