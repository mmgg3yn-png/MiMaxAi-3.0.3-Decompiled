.class public final Lcom/mimax/ai/engine/BootImg;
.super Ljava/lang/Object;
.source "BootImg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/BootImg$Comp;,
        Lcom/mimax/ai/engine/BootImg$Info;,
        Lcom/mimax/ai/engine/BootImg$Result;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V
    .locals 6
    .param p0, "i"    # Lcom/mimax/ai/engine/BootImg$Info;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "off"    # J
    .param p4, "len"    # J

    .line 58
    const-wide/16 v0, 0x0

    cmp-long v0, p4, v0

    if-gtz v0, :cond_0

    return-void

    .line 59
    :cond_0
    new-instance v0, Lcom/mimax/ai/engine/BootImg$Comp;

    invoke-direct {v0}, Lcom/mimax/ai/engine/BootImg$Comp;-><init>()V

    .line 60
    .local v0, "c":Lcom/mimax/ai/engine/BootImg$Comp;
    iput-object p1, v0, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    iput-wide p2, v0, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    iput-wide p4, v0, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    .line 61
    add-long v1, p2, p4

    iget-wide v3, p0, Lcom/mimax/ai/engine/BootImg$Info;->size:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0645\u0628\u062a\u0648\u0631: \u064a\u062a\u062c\u0627\u0648\u0632 \u0646\u0647\u0627\u064a\u0629 \u0627\u0644\u0635\u0648\u0631\u0629 \u0628\u0640 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-long v2, p2, p4

    iget-wide v4, p0, Lcom/mimax/ai/engine/BootImg$Info;->size:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0627\u064a\u062a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    .line 62
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    return-void
.end method

.method static al(JJ)J
    .locals 4
    .param p0, "n"    # J
    .param p2, "p"    # J

    .line 49
    add-long v0, p0, p2

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    div-long/2addr v0, p2

    mul-long/2addr v0, p2

    return-wide v0
.end method

.method public static compression([B)Ljava/lang/String;
    .locals 10
    .param p0, "h"    # [B

    .line 146
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-lt v0, v3, :cond_0

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0x1f

    if-ne v0, v4, :cond_0

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0x8b

    if-ne v0, v4, :cond_0

    const-string v0, "gzip"

    return-object v0

    .line 147
    :cond_0
    invoke-static {p0}, Lcom/mimax/ai/engine/Lz4;->isLz4([B)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "lz4"

    return-object v0

    .line 148
    :cond_1
    array-length v0, p0

    const/16 v4, 0x5a

    const/4 v5, 0x4

    const/16 v6, 0xfd

    const/4 v7, 0x6

    const/4 v8, 0x3

    if-lt v0, v7, :cond_2

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v6, :cond_2

    aget-byte v0, p0, v1

    const/16 v9, 0x37

    if-ne v0, v9, :cond_2

    aget-byte v0, p0, v3

    const/16 v9, 0x7a

    if-ne v0, v9, :cond_2

    aget-byte v0, p0, v8

    const/16 v9, 0x58

    if-ne v0, v9, :cond_2

    aget-byte v0, p0, v5

    if-ne v0, v4, :cond_2

    const-string v0, "xz"

    return-object v0

    .line 149
    :cond_2
    array-length v0, p0

    if-lt v0, v8, :cond_3

    aget-byte v0, p0, v2

    const/16 v9, 0x42

    if-ne v0, v9, :cond_3

    aget-byte v0, p0, v1

    if-ne v0, v4, :cond_3

    aget-byte v0, p0, v3

    const/16 v4, 0x68

    if-ne v0, v4, :cond_3

    const-string v0, "bzip2"

    return-object v0

    .line 150
    :cond_3
    array-length v0, p0

    if-lt v0, v5, :cond_4

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0x28

    if-ne v0, v4, :cond_4

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0xb5

    if-ne v0, v4, :cond_4

    aget-byte v0, p0, v3

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0x2f

    if-ne v0, v4, :cond_4

    aget-byte v0, p0, v8

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v6, :cond_4

    const-string v0, "zstd"

    return-object v0

    .line 151
    :cond_4
    array-length v0, p0

    if-lt v0, v8, :cond_5

    aget-byte v0, p0, v2

    const/16 v4, 0x5d

    if-ne v0, v4, :cond_5

    aget-byte v0, p0, v1

    if-nez v0, :cond_5

    aget-byte v0, p0, v3

    if-nez v0, :cond_5

    const-string v0, "lzma"

    return-object v0

    .line 152
    :cond_5
    array-length v0, p0

    if-lt v0, v7, :cond_6

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v2, v7, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v1, "07070"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "cpio"

    return-object v0

    .line 153
    :cond_6
    const-string v0, "raw"

    return-object v0
.end method

.method static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .param p0, "a"    # Ljava/io/File;
    .param p1, "b"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .local v0, "i":Ljava/io/InputStream;
    :try_start_0
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 252
    .local v1, "o":Ljava/io/OutputStream;
    const/high16 v2, 0x100000

    :try_start_1
    new-array v2, v2, [B

    .line 254
    .local v2, "buf":[B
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

    .line 255
    .end local v2    # "buf":[B
    .end local v4    # "n":I
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v1    # "o":Ljava/io/OutputStream;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 256
    .end local v0    # "i":Ljava/io/InputStream;
    return-void

    .line 251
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
    .end local p0    # "a":Ljava/io/File;
    .end local p1    # "b":Ljava/io/File;
    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v1    # "o":Ljava/io/OutputStream;
    .restart local v0    # "i":Ljava/io/InputStream;
    .restart local p0    # "a":Ljava/io/File;
    .restart local p1    # "b":Ljava/io/File;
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

.method static copyRange(Ljava/io/RandomAccessFile;JJLjava/io/OutputStream;)V
    .locals 6
    .param p0, "r"    # Ljava/io/RandomAccessFile;
    .param p1, "off"    # J
    .param p3, "len"    # J
    .param p5, "o"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    const/high16 v0, 0x100000

    new-array v0, v0, [B

    .line 158
    .local v0, "buf":[B
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 159
    move-wide v1, p3

    .local v1, "left":J
    :goto_0
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 160
    array-length v3, v0

    int-to-long v3, v3

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 161
    .local v3, "k":I
    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4, v3}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 162
    invoke-virtual {p5, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 163
    int-to-long v4, v3

    sub-long/2addr v1, v4

    .line 164
    .end local v3    # "k":I
    goto :goto_0

    .line 165
    .end local v1    # "left":J
    :cond_0
    return-void
.end method

.method public static extract(Ljava/io/File;Lcom/mimax/ai/engine/BootImg$Info;Ljava/io/File;ZLcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/BootImg$Result;
    .locals 27
    .param p0, "img"    # Ljava/io/File;
    .param p1, "info"    # Lcom/mimax/ai/engine/BootImg$Info;
    .param p2, "outDir"    # Ljava/io/File;
    .param p3, "unpackRamdisk"    # Z
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const-string v4, " \u2192 "

    new-instance v0, Lcom/mimax/ai/engine/BootImg$Result;

    invoke-direct {v0}, Lcom/mimax/ai/engine/BootImg$Result;-><init>()V

    move-object v5, v0

    .line 176
    .local v5, "r":Lcom/mimax/ai/engine/BootImg$Result;
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->mkdirs()Z

    .line 177
    const-wide/16 v6, 0x0

    .line 178
    .local v6, "need":J
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimax/ai/engine/BootImg$Comp;

    .local v8, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-boolean v9, v8, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-nez v9, :cond_0

    iget-wide v9, v8, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    add-long/2addr v6, v9

    goto :goto_0

    .line 179
    .end local v8    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_1
    const-wide/16 v8, 0x3

    mul-long/2addr v8, v6

    invoke-static {v2, v8, v9}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 180
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v8, "r"

    move-object/from16 v9, p0

    invoke-direct {v0, v9, v8}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 181
    .local v8, "raf":Ljava/io/RandomAccessFile;
    :try_start_0
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    if-eqz v0, :cond_c

    :try_start_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/BootImg$Comp;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    move-object v13, v0

    .line 182
    .local v13, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    if-eqz v3, :cond_2

    :try_start_2
    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 180
    .end local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :catchall_0
    move-exception v0

    move-object v4, v0

    move-wide/from16 v17, v6

    move-object/from16 v22, v8

    move-object/from16 v26, v3

    move-object v3, v1

    move-object/from16 v1, v26

    goto/16 :goto_c

    .line 183
    .restart local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_2
    :goto_2
    :try_start_3
    iget-boolean v0, v13, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    const-string v14, ": "

    if-eqz v0, :cond_3

    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v13, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v10, v13, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/mimax/ai/engine/BootImg$Result;->fail(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 184
    :cond_3
    :try_start_5
    iget-wide v10, v13, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    invoke-virtual {v8, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 185
    iget-wide v10, v13, Lcom/mimax/ai/engine/BootImg$Comp;->len:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    move-wide/from16 v17, v6

    .end local v6    # "need":J
    .local v17, "need":J
    const-wide/16 v6, 0x10

    :try_start_6
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v0, v6

    new-array v0, v0, [B

    move-object v6, v0

    .line 186
    .local v6, "head":[B
    invoke-virtual {v8, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 187
    invoke-static {v6}, Lcom/mimax/ai/engine/BootImg;->compression([B)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .line 188
    .local v7, "comp":Ljava/lang/String;
    iget-object v0, v13, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    const-string v10, "ramdisk"

    invoke-virtual {v0, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    move/from16 v19, v0

    .line 189
    .local v19, "rd":Z
    iget-object v0, v13, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    const-string v10, "kernel"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    const-string v11, ".cpio"

    const-string v20, ""

    const-string v12, "raw"

    if-eqz v0, :cond_5

    :try_start_7
    const-string v0, "gzip"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ".gz"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    :cond_4
    move-object/from16 v0, v20

    goto :goto_3

    .line 180
    .end local v6    # "head":[B
    .end local v7    # "comp":Ljava/lang/String;
    .end local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v19    # "rd":Z
    :catchall_1
    move-exception v0

    move-object v4, v0

    move-object/from16 v22, v8

    move-object/from16 v26, v3

    move-object v3, v1

    move-object/from16 v1, v26

    goto/16 :goto_c

    .line 189
    .restart local v6    # "head":[B
    .restart local v7    # "comp":Ljava/lang/String;
    .restart local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v19    # "rd":Z
    :cond_5
    const-string v0, ".bin"

    if-eqz v19, :cond_8

    :try_start_8
    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_3

    :cond_6
    const-string v0, "cpio"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    move-object v0, v11

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "."

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :cond_8
    :goto_3
    move-object v10, v0

    .line 190
    .local v10, "ext":Ljava/lang/String;
    :try_start_9
    new-instance v0, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v6

    .end local v6    # "head":[B
    .local v21, "head":[B
    iget-object v6, v13, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .line 191
    .local v6, "f":Ljava/io/File;
    new-instance v15, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v15, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .local v15, "o":Ljava/io/OutputStream;
    move-object v0, v11

    move-object/from16 v22, v12

    :try_start_a
    iget-wide v11, v13, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    move-object/from16 v23, v0

    iget-wide v0, v13, Lcom/mimax/ai/engine/BootImg$Comp;->len:J
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    move-object/from16 v24, v10

    .end local v10    # "ext":Ljava/lang/String;
    .local v24, "ext":Ljava/lang/String;
    move-object v10, v8

    move-object/from16 v9, v23

    move-object/from16 v26, v22

    move-object/from16 v22, v8

    move-object/from16 v8, v26

    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    .local v22, "raf":Ljava/io/RandomAccessFile;
    move-object v3, v13

    move-object/from16 v25, v14

    .end local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .local v3, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    move-wide v13, v0

    :try_start_b
    invoke-static/range {v10 .. v15}, Lcom/mimax/ai/engine/BootImg;->copyRange(Ljava/io/RandomAccessFile;JJLjava/io/OutputStream;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :try_start_c
    invoke-virtual {v15}, Ljava/io/OutputStream;->close()V

    .line 192
    .end local v15    # "o":Ljava/io/OutputStream;
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v10, v3, Lcom/mimax/ai/engine/BootImg$Comp;->len:J
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    cmp-long v0, v0, v10

    if-eqz v0, :cond_9

    :try_start_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": \u062d\u062c\u0645 \u0627\u0644\u0646\u0627\u062a\u062c \u0644\u0627 \u064a\u0637\u0627\u0628\u0642"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/mimax/ai/engine/BootImg$Result;->fail(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    move-object/from16 v9, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p4

    move-wide/from16 v6, v17

    move-object/from16 v8, v22

    goto/16 :goto_1

    .line 180
    .end local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "comp":Ljava/lang/String;
    .end local v19    # "rd":Z
    .end local v21    # "head":[B
    .end local v24    # "ext":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v3, p1

    move-object/from16 v1, p4

    goto/16 :goto_8

    .line 193
    .restart local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v6    # "f":Ljava/io/File;
    .restart local v7    # "comp":Ljava/lang/String;
    .restart local v19    # "rd":Z
    .restart local v21    # "head":[B
    .restart local v24    # "ext":Ljava/lang/String;
    :cond_9
    :try_start_e
    iget-object v0, v5, Lcom/mimax/ai/engine/BootImg$Result;->lines:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u2713 "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v10, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, " ("

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v10, v3, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    invoke-static {v10, v11}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    if-eqz v19, :cond_a

    :try_start_f
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u060c \u0636\u063a\u0637: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    :cond_a
    move-object/from16 v8, v20

    :try_start_10
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, ")"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    .line 194
    if-eqz p3, :cond_b

    if-eqz v19, :cond_b

    .line 196
    :try_start_11
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_11
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_11 .. :try_end_11} :catch_3
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_2
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    move-object/from16 v1, p4

    :try_start_12
    invoke-static {v6, v7, v0, v1}, Lcom/mimax/ai/engine/BootImg;->toCpio(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;

    move-result-object v0

    .line 197
    .local v0, "cpio":Ljava/io/File;
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "_files"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v8, v1}, Lcom/mimax/ai/engine/Cpio;->extractAll(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)I

    move-result v8

    .line 198
    .local v8, "n":I
    iget-object v9, v5, Lcom/mimax/ai/engine/BootImg$Result;->lines:Ljava/util/List;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u2713 \u0641\u0631\u062f "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "_files/ ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u0645\u0644\u0641)"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_12
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_12 .. :try_end_12} :catch_1
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    .line 200
    .end local v0    # "cpio":Ljava/io/File;
    .end local v8    # "n":I
    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_4

    .line 199
    :catch_1
    move-exception v0

    goto :goto_5

    .line 200
    :catch_2
    move-exception v0

    move-object/from16 v1, p4

    .local v0, "e":Ljava/io/IOException;
    :goto_4
    :try_start_13
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v3, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v9, v25

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lcom/mimax/ai/engine/BootImg$Result;->fail(Ljava/lang/String;)V

    goto :goto_6

    .line 199
    .end local v0    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v0

    move-object/from16 v1, p4

    .end local v5    # "r":Lcom/mimax/ai/engine/BootImg$Result;
    .end local v17    # "need":J
    .end local v22    # "raf":Ljava/io/RandomAccessFile;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local p2    # "outDir":Ljava/io/File;
    .end local p3    # "unpackRamdisk":Z
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .local v0, "e":Lcom/mimax/ai/engine/Io$CancelledException;
    :goto_5
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    .line 194
    .end local v0    # "e":Lcom/mimax/ai/engine/Io$CancelledException;
    .restart local v5    # "r":Lcom/mimax/ai/engine/BootImg$Result;
    .restart local v17    # "need":J
    .restart local v22    # "raf":Ljava/io/RandomAccessFile;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local p2    # "outDir":Ljava/io/File;
    .restart local p3    # "unpackRamdisk":Z
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_b
    move-object/from16 v1, p4

    .line 202
    .end local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "comp":Ljava/lang/String;
    .end local v19    # "rd":Z
    .end local v21    # "head":[B
    .end local v24    # "ext":Ljava/lang/String;
    :goto_6
    move-object/from16 v9, p0

    move-object v3, v1

    move-wide/from16 v6, v17

    move-object/from16 v8, v22

    move-object/from16 v1, p1

    goto/16 :goto_1

    .line 180
    :catchall_3
    move-exception v0

    move-object/from16 v1, p4

    :goto_7
    move-object/from16 v3, p1

    :goto_8
    move-object v4, v0

    goto/16 :goto_c

    .line 191
    .restart local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v6    # "f":Ljava/io/File;
    .restart local v7    # "comp":Ljava/lang/String;
    .restart local v15    # "o":Ljava/io/OutputStream;
    .restart local v19    # "rd":Z
    .restart local v21    # "head":[B
    .restart local v24    # "ext":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object/from16 v1, p4

    move-object v4, v0

    goto :goto_9

    .end local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v22    # "raf":Ljava/io/RandomAccessFile;
    .end local v24    # "ext":Ljava/lang/String;
    .local v8, "raf":Ljava/io/RandomAccessFile;
    .restart local v10    # "ext":Ljava/lang/String;
    .restart local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :catchall_5
    move-exception v0

    move-object v1, v3

    move-object/from16 v22, v8

    move-object/from16 v24, v10

    move-object v3, v13

    move-object v4, v0

    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    .end local v10    # "ext":Ljava/lang/String;
    .end local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v22    # "raf":Ljava/io/RandomAccessFile;
    .restart local v24    # "ext":Ljava/lang/String;
    :goto_9
    :try_start_14
    invoke-virtual {v15}, Ljava/io/OutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    goto :goto_a

    :catchall_6
    move-exception v0

    move-object v8, v0

    :try_start_15
    invoke-virtual {v4, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v5    # "r":Lcom/mimax/ai/engine/BootImg$Result;
    .end local v17    # "need":J
    .end local v22    # "raf":Ljava/io/RandomAccessFile;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local p2    # "outDir":Ljava/io/File;
    .end local p3    # "unpackRamdisk":Z
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_a
    throw v4
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    .line 180
    .end local v3    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "comp":Ljava/lang/String;
    .end local v15    # "o":Ljava/io/OutputStream;
    .end local v19    # "rd":Z
    .end local v21    # "head":[B
    .end local v24    # "ext":Ljava/lang/String;
    .restart local v5    # "r":Lcom/mimax/ai/engine/BootImg$Result;
    .restart local v17    # "need":J
    .restart local v22    # "raf":Ljava/io/RandomAccessFile;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local p2    # "outDir":Ljava/io/File;
    .restart local p3    # "unpackRamdisk":Z
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_7
    move-exception v0

    goto :goto_7

    .end local v22    # "raf":Ljava/io/RandomAccessFile;
    .restart local v8    # "raf":Ljava/io/RandomAccessFile;
    :catchall_8
    move-exception v0

    move-object v1, v3

    move-object/from16 v22, v8

    move-object/from16 v3, p1

    move-object v4, v0

    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    .restart local v22    # "raf":Ljava/io/RandomAccessFile;
    goto :goto_c

    .end local v17    # "need":J
    .end local v22    # "raf":Ljava/io/RandomAccessFile;
    .local v6, "need":J
    .restart local v8    # "raf":Ljava/io/RandomAccessFile;
    :catchall_9
    move-exception v0

    move-object v1, v3

    move-wide/from16 v17, v6

    move-object/from16 v22, v8

    move-object/from16 v3, p1

    goto :goto_b

    .line 203
    :cond_c
    move-object v1, v3

    move-wide/from16 v17, v6

    move-object/from16 v22, v8

    .end local v6    # "need":J
    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    .restart local v17    # "need":J
    .restart local v22    # "raf":Ljava/io/RandomAccessFile;
    invoke-virtual/range {v22 .. v22}, Ljava/io/RandomAccessFile;->close()V

    .line 204
    .end local v22    # "raf":Ljava/io/RandomAccessFile;
    move-object/from16 v3, p1

    iget-object v0, v3, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0643\u0648\u0646\u0627\u062a \u0641\u064a \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-virtual {v5, v0}, Lcom/mimax/ai/engine/BootImg$Result;->fail(Ljava/lang/String;)V

    .line 205
    :cond_d
    return-object v5

    .line 180
    .end local v17    # "need":J
    .restart local v6    # "need":J
    .restart local v8    # "raf":Ljava/io/RandomAccessFile;
    :catchall_a
    move-exception v0

    move-wide/from16 v17, v6

    move-object/from16 v22, v8

    move-object/from16 v26, v3

    move-object v3, v1

    move-object/from16 v1, v26

    :goto_b
    move-object v4, v0

    .end local v6    # "need":J
    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    .restart local v17    # "need":J
    .restart local v22    # "raf":Ljava/io/RandomAccessFile;
    :goto_c
    :try_start_16
    invoke-virtual/range {v22 .. v22}, Ljava/io/RandomAccessFile;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    goto :goto_d

    :catchall_b
    move-exception v0

    move-object v6, v0

    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw v4
.end method

.method public static isBoot([B)Z
    .locals 4
    .param p0, "h"    # [B

    .line 38
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-lt v0, v2, :cond_0

    new-instance v0, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "ANDROID!"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public static isVendorBoot([B)Z
    .locals 4
    .param p0, "h"    # [B

    .line 39
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-lt v0, v2, :cond_0

    new-instance v0, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "VNDRBOOT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method static synthetic lambda$replaceRamdisk$0(Lcom/mimax/ai/engine/BootImg$Comp;Lcom/mimax/ai/engine/BootImg$Comp;)I
    .locals 4
    .param p0, "a"    # Lcom/mimax/ai/engine/BootImg$Comp;
    .param p1, "b"    # Lcom/mimax/ai/engine/BootImg$Comp;

    .line 304
    iget-wide v0, p0, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    iget-wide v2, p1, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    return v0
.end method

.method public static looksLikeBoot(Ljava/io/File;)Z
    .locals 5
    .param p0, "f"    # Ljava/io/File;

    .line 42
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .local v1, "in":Ljava/io/InputStream;
    const/16 v2, 0x8

    :try_start_1
    new-array v3, v2, [B

    .line 44
    .local v3, "h":[B
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 45
    .local v4, "n":I
    if-ne v4, v2, :cond_1

    invoke-static {v3}, Lcom/mimax/ai/engine/BootImg;->isBoot([B)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v3}, Lcom/mimax/ai/engine/BootImg;->isVendorBoot([B)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    :cond_0
    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v0

    .line 46
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 45
    return v2

    .line 42
    .end local v3    # "h":[B
    .end local v4    # "n":I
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

    .line 46
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    return v0
.end method

.method static osVer(I)Ljava/lang/String;
    .locals 8
    .param p0, "v"    # I

    .line 52
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 53
    :cond_0
    ushr-int/lit8 v1, p0, 0x19

    and-int/lit8 v1, v1, 0x7f

    .local v1, "a":I
    ushr-int/lit8 v2, p0, 0x12

    and-int/lit8 v2, v2, 0x7f

    .local v2, "b":I
    ushr-int/lit8 v3, p0, 0xb

    and-int/lit8 v3, v3, 0x7f

    .local v3, "c":I
    ushr-int/lit8 v4, p0, 0x4

    and-int/lit8 v4, v4, 0x7f

    add-int/lit16 v4, v4, 0x7d0

    .local v4, "y":I
    and-int/lit8 v5, p0, 0xf

    .line 54
    .local v5, "m":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " (patch "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    if-ge v5, v7, :cond_1

    const-string v0, "0"

    :cond_1
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ")"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;
    .locals 42
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Lcom/mimax/ai/engine/Io$FileSource;

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$FileSource;-><init>(Ljava/io/File;)V

    move-object v2, v0

    .line 67
    .local v2, "s":Lcom/mimax/ai/engine/Io$FileSource;
    const/16 v0, 0x1000

    const-wide/16 v3, 0x0

    :try_start_0
    invoke-virtual {v2, v3, v4, v0}, Lcom/mimax/ai/engine/Io$FileSource;->readUpTo(JI)[B

    move-result-object v0

    .line 68
    .local v0, "hb":[B
    array-length v5, v0

    const/16 v6, 0x40

    if-lt v5, v6, :cond_16

    .line 69
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 70
    .local v5, "h":Ljava/nio/ByteBuffer;
    new-instance v8, Lcom/mimax/ai/engine/BootImg$Info;

    invoke-direct {v8}, Lcom/mimax/ai/engine/BootImg$Info;-><init>()V

    .line 71
    .local v8, "i":Lcom/mimax/ai/engine/BootImg$Info;
    iget-wide v9, v2, Lcom/mimax/ai/engine/Io$FileSource;->size:J

    iput-wide v9, v8, Lcom/mimax/ai/engine/BootImg$Info;->size:J

    .line 72
    invoke-static {v0}, Lcom/mimax/ai/engine/BootImg;->isBoot([B)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const-wide/16 v15, 0x200

    const/16 v7, 0x8

    const/16 v6, 0xc

    const/4 v10, 0x3

    const/16 v11, 0x10

    const-wide/16 v3, 0x1000

    const/4 v12, 0x4

    const-wide v24, 0xffffffffL

    if-eqz v9, :cond_7

    .line 73
    :try_start_1
    const-string v9, "boot"

    iput-object v9, v8, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    .line 74
    array-length v9, v0

    const/16 v13, 0x670

    if-lt v9, v13, :cond_6

    .line 75
    const/16 v9, 0x28

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    move v14, v9

    .line 76
    .local v14, "ver":I
    if-ltz v14, :cond_5

    if-gt v14, v12, :cond_5

    .line 77
    iput v14, v8, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    .line 78
    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    int-to-long v12, v7

    and-long v12, v12, v24

    .line 79
    .local v12, "ksz":J
    const/16 v7, 0x2c

    if-lt v14, v10, :cond_1

    .line 80
    :try_start_2
    iput-wide v3, v8, Lcom/mimax/ai/engine/BootImg$Info;->pageSize:J

    .line 81
    invoke-virtual {v5, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    invoke-static {v9}, Lcom/mimax/ai/engine/BootImg;->osVer(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/mimax/ai/engine/BootImg$Info;->osVersion:Ljava/lang/String;

    .line 82
    const/16 v9, 0x600

    invoke-static {v0, v7, v9}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    .line 83
    const-wide/16 v15, 0x1000

    .line 84
    .local v15, "o":J
    const-string v10, "kernel"

    move-object v9, v8

    move-wide/from16 v30, v12

    const/4 v7, 0x4

    .end local v12    # "ksz":J
    .local v30, "ksz":J
    move-wide v11, v15

    move/from16 v32, v14

    .end local v14    # "ver":I
    .local v32, "ver":I
    move-wide/from16 v13, v30

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    move-wide/from16 v13, v30

    .end local v30    # "ksz":J
    .local v13, "ksz":J
    invoke-static {v13, v14, v3, v4}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v15, v9

    .line 85
    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-long v9, v6

    and-long v11, v9, v24

    .line 86
    .local v11, "rsz":J
    const-string v10, "ramdisk"

    move-object v9, v8

    move-wide/from16 v17, v11

    .end local v11    # "rsz":J
    .local v17, "rsz":J
    move-wide v11, v15

    move-wide/from16 v30, v13

    .end local v13    # "ksz":J
    .restart local v30    # "ksz":J
    move-wide/from16 v13, v17

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    move-wide/from16 v13, v17

    .end local v17    # "rsz":J
    .local v13, "rsz":J
    invoke-static {v13, v14, v3, v4}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v3

    add-long/2addr v15, v3

    .line 87
    move/from16 v3, v32

    .end local v32    # "ver":I
    .local v3, "ver":I
    if-lt v3, v7, :cond_0

    const-string v10, "boot_signature"

    const/16 v4, 0x62c

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    int-to-long v6, v4

    and-long v6, v6, v24

    move-object v9, v8

    move-wide v11, v15

    move-wide/from16 v17, v13

    .end local v13    # "rsz":J
    .restart local v17    # "rsz":J
    move-wide v13, v6

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .end local v17    # "rsz":J
    .restart local v13    # "rsz":J
    :cond_0
    move-wide/from16 v17, v13

    .line 88
    .end local v13    # "rsz":J
    .end local v15    # "o":J
    :goto_0
    move-object/from16 v32, v2

    goto/16 :goto_2

    .line 66
    .end local v0    # "hb":[B
    .end local v3    # "ver":I
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v8    # "i":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v30    # "ksz":J
    :catchall_0
    move-exception v0

    move-object v1, v2

    move-object v2, v0

    goto/16 :goto_c

    .line 89
    .restart local v0    # "hb":[B
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v8    # "i":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v12    # "ksz":J
    .restart local v14    # "ver":I
    :cond_1
    move-wide/from16 v30, v12

    move v3, v14

    .end local v12    # "ksz":J
    .end local v14    # "ver":I
    .restart local v3    # "ver":I
    .restart local v30    # "ksz":J
    const/16 v4, 0x24

    :try_start_3
    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    int-to-long v9, v4

    and-long v13, v9, v24

    .line 90
    .local v13, "ps":J
    cmp-long v4, v13, v15

    if-ltz v4, :cond_4

    const-wide/16 v9, 0x1

    sub-long v9, v13, v9

    and-long/2addr v9, v13

    const-wide/16 v15, 0x0

    cmp-long v4, v9, v15

    if-nez v4, :cond_4

    const-wide/32 v9, 0x100000

    cmp-long v4, v13, v9

    if-gtz v4, :cond_4

    .line 91
    iput-wide v13, v8, Lcom/mimax/ai/engine/BootImg$Info;->pageSize:J

    .line 92
    invoke-virtual {v5, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    int-to-long v9, v4

    and-long v9, v9, v24

    const/16 v4, 0x18

    .local v9, "rsz":J
    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    int-to-long v11, v4

    and-long v11, v11, v24

    .line 93
    .local v11, "ssz":J
    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    invoke-static {v4}, Lcom/mimax/ai/engine/BootImg;->osVer(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v8, Lcom/mimax/ai/engine/BootImg$Info;->osVersion:Ljava/lang/String;

    .line 94
    const/16 v4, 0x30

    const/16 v6, 0x10

    invoke-static {v0, v4, v6}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v8, Lcom/mimax/ai/engine/BootImg$Info;->name:Ljava/lang/String;

    .line 95
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v6, 0x200

    const/16 v7, 0x40

    invoke-static {v0, v7, v6}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x260

    const/16 v7, 0x400

    invoke-static {v0, v6, v7}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v8, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    .line 96
    move-wide v6, v13

    .line 97
    .local v6, "o":J
    const-string v4, "kernel"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-wide v15, v9

    .end local v9    # "rsz":J
    .local v15, "rsz":J
    move-object v9, v8

    move-object v10, v4

    move-wide/from16 v18, v11

    .end local v11    # "ssz":J
    .local v18, "ssz":J
    move-wide v11, v6

    move-object/from16 v32, v2

    move-wide v1, v13

    const/16 v4, 0x670

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v13    # "ps":J
    .local v1, "ps":J
    .local v32, "s":Lcom/mimax/ai/engine/Io$FileSource;
    move-wide/from16 v13, v30

    :try_start_4
    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    move-wide/from16 v13, v30

    .end local v30    # "ksz":J
    .local v13, "ksz":J
    invoke-static {v13, v14, v1, v2}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v6, v9

    .line 98
    const-string v10, "ramdisk"

    move-object v9, v8

    move-wide v11, v6

    move-wide/from16 v20, v13

    .end local v13    # "ksz":J
    .local v20, "ksz":J
    move-wide v13, v15

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    move-wide v13, v15

    .end local v15    # "rsz":J
    .local v13, "rsz":J
    invoke-static {v13, v14, v1, v2}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v6, v9

    .line 99
    const-string v10, "second"

    move-object v9, v8

    move-wide v11, v6

    move-wide v15, v13

    .end local v13    # "rsz":J
    .restart local v15    # "rsz":J
    move-wide/from16 v13, v18

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    move-wide/from16 v13, v18

    .end local v18    # "ssz":J
    .local v13, "ssz":J
    invoke-static {v13, v14, v1, v2}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v6, v9

    .line 100
    const/4 v9, 0x1

    if-lt v3, v9, :cond_2

    const/16 v9, 0x660

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    int-to-long v9, v9

    and-long v11, v9, v24

    .local v11, "d":J
    const-string v10, "recovery_dtbo"

    const/16 v9, 0x664

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v17

    move-object v9, v8

    move-wide/from16 v22, v11

    .end local v11    # "d":J
    .local v22, "d":J
    move-wide/from16 v11, v17

    move-wide/from16 v17, v13

    .end local v13    # "ssz":J
    .local v17, "ssz":J
    move-wide/from16 v13, v22

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    move-wide/from16 v9, v22

    .end local v22    # "d":J
    .local v9, "d":J
    invoke-static {v9, v10, v1, v2}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v11

    add-long/2addr v6, v11

    goto :goto_1

    .end local v9    # "d":J
    .end local v17    # "ssz":J
    .restart local v13    # "ssz":J
    :cond_2
    move-wide/from16 v17, v13

    .line 101
    .end local v13    # "ssz":J
    .restart local v17    # "ssz":J
    :goto_1
    const/4 v9, 0x2

    if-lt v3, v9, :cond_3

    const-string v10, "dtb"

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    int-to-long v11, v4

    and-long v13, v11, v24

    move-object v9, v8

    move-wide v11, v6

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    .line 103
    .end local v1    # "ps":J
    .end local v3    # "ver":I
    .end local v6    # "o":J
    .end local v15    # "rsz":J
    .end local v17    # "ssz":J
    .end local v20    # "ksz":J
    :cond_3
    :goto_2
    move-object/from16 v22, v0

    move-object v0, v5

    move-object/from16 v1, v32

    goto/16 :goto_b

    .line 90
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v3    # "ver":I
    .local v13, "ps":J
    .restart local v30    # "ksz":J
    :cond_4
    move-object/from16 v32, v2

    move-wide v1, v13

    move-wide/from16 v20, v30

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v13    # "ps":J
    .end local v30    # "ksz":J
    .restart local v1    # "ps":J
    .restart local v20    # "ksz":J
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    new-instance v4, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062d\u062c\u0645 \u0627\u0644\u0635\u0641\u062d\u0629 \u0641\u064a \u0627\u0644\u062a\u0631\u0648\u064a\u0633\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v4

    .line 76
    .end local v1    # "ps":J
    .end local v3    # "ver":I
    .end local v20    # "ksz":J
    .restart local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v14    # "ver":I
    .restart local p0    # "f":Ljava/io/File;
    :cond_5
    move-object/from16 v32, v2

    move v3, v14

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v14    # "ver":I
    .restart local v3    # "ver":I
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    new-instance v1, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0625\u0635\u062f\u0627\u0631 \u062a\u0631\u0648\u064a\u0633\u0629 boot \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " (\u0642\u062f \u062a\u0643\u0648\u0646 \u0635\u064a\u063a\u0629 \u062e\u0627\u0635\u0629 \u0628\u0634\u0631\u0643\u0629 \u0645\u0635\u0646\u0651\u0639\u0629)"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v1

    .line 74
    .end local v3    # "ver":I
    .restart local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :cond_6
    move-object/from16 v32, v2

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u062a\u0631\u0648\u064a\u0633\u0629 boot \u0645\u0628\u062a\u0648\u0631\u0629"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 66
    .end local v0    # "hb":[B
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v8    # "i":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 v1, v32

    goto/16 :goto_c

    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :catchall_2
    move-exception v0

    move-object/from16 v32, v2

    move-object v2, v0

    move-object/from16 v1, v32

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    goto/16 :goto_c

    .line 103
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v0    # "hb":[B
    .restart local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v8    # "i":Lcom/mimax/ai/engine/BootImg$Info;
    :cond_7
    move-object/from16 v32, v2

    move v1, v12

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :try_start_5
    invoke-static {v0}, Lcom/mimax/ai/engine/BootImg;->isVendorBoot([B)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 104
    const-string v2, "vendor_boot"

    iput-object v2, v8, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    .line 105
    array-length v2, v0

    const/16 v13, 0x840

    if-lt v2, v13, :cond_14

    .line 106
    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 107
    .local v2, "ver":I
    if-eq v2, v10, :cond_9

    if-ne v2, v1, :cond_8

    goto :goto_3

    :cond_8
    :try_start_6
    new-instance v1, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0625\u0635\u062f\u0627\u0631 vendor_boot \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 108
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :cond_9
    :goto_3
    :try_start_7
    iput v2, v8, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    .line 109
    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-long v6, v6

    and-long v6, v6, v24

    .line 110
    .local v6, "ps":J
    cmp-long v9, v6, v15

    if-ltz v9, :cond_13

    const-wide/16 v11, 0x1

    sub-long v11, v6, v11

    and-long/2addr v11, v6

    const-wide/16 v14, 0x0

    cmp-long v9, v11, v14

    if-nez v9, :cond_13

    const-wide/32 v11, 0x100000

    cmp-long v9, v6, v11

    if-gtz v9, :cond_13

    .line 111
    iput-wide v6, v8, Lcom/mimax/ai/engine/BootImg$Info;->pageSize:J

    .line 112
    const/16 v9, 0x18

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    int-to-long v11, v9

    and-long v14, v11, v24

    .local v14, "vr":J
    const/16 v9, 0x830

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    int-to-long v11, v9

    and-long v11, v11, v24

    .local v11, "hs":J
    const/16 v9, 0x834

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    move-wide/from16 v18, v14

    .end local v14    # "vr":J
    .local v18, "vr":J
    int-to-long v13, v9

    and-long v13, v13, v24

    .line 113
    .local v13, "dtb":J
    const/16 v9, 0x1c

    const/16 v15, 0x800

    invoke-static {v0, v9, v15}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    .line 114
    const/16 v9, 0x820

    const/16 v15, 0x10

    invoke-static {v0, v9, v15}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/mimax/ai/engine/BootImg$Info;->name:Ljava/lang/String;

    .line 115
    const-wide/16 v20, 0x840

    cmp-long v9, v11, v20

    if-ltz v9, :cond_12

    cmp-long v3, v11, v3

    if-gtz v3, :cond_12

    .line 116
    invoke-static {v11, v12, v6, v7}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .local v3, "o":J
    move-wide/from16 v20, v3

    .line 117
    .local v20, "vrOff":J
    if-ne v2, v10, :cond_a

    :try_start_8
    const-string v10, "vendor_ramdisk"

    move-object v9, v8

    move-wide/from16 v33, v11

    .end local v11    # "hs":J
    .local v33, "hs":J
    move-wide v11, v3

    move-wide v15, v13

    move-wide/from16 v26, v18

    .end local v13    # "dtb":J
    .end local v18    # "vr":J
    .local v15, "dtb":J
    .local v26, "vr":J
    move-wide/from16 v13, v26

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_4

    .end local v15    # "dtb":J
    .end local v26    # "vr":J
    .end local v33    # "hs":J
    .restart local v11    # "hs":J
    .restart local v13    # "dtb":J
    .restart local v18    # "vr":J
    :cond_a
    move-wide/from16 v33, v11

    move-wide v15, v13

    move-wide/from16 v26, v18

    .line 118
    .end local v11    # "hs":J
    .end local v13    # "dtb":J
    .end local v18    # "vr":J
    .restart local v15    # "dtb":J
    .restart local v26    # "vr":J
    .restart local v33    # "hs":J
    :goto_4
    move-wide/from16 v13, v26

    .end local v26    # "vr":J
    .local v13, "vr":J
    :try_start_9
    invoke-static {v13, v14, v6, v7}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v3, v9

    .line 119
    const-string v10, "dtb"

    move-object v9, v8

    move-wide v11, v3

    move-wide/from16 v18, v13

    .end local v13    # "vr":J
    .restart local v18    # "vr":J
    move-wide v13, v15

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    .line 120
    move-wide v13, v15

    .end local v15    # "dtb":J
    .local v13, "dtb":J
    invoke-static {v13, v14, v6, v7}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v3, v9

    .line 121
    if-ne v2, v1, :cond_11

    .line 122
    const/16 v1, 0x840

    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v9, v1

    and-long v11, v9, v24

    .local v11, "tsz":J
    const/16 v1, 0x844

    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v9, v1

    and-long v15, v9, v24

    .local v15, "tn":J
    const/16 v1, 0x848

    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v9, v1

    and-long v26, v9, v24

    .local v26, "te":J
    const/16 v1, 0x84c

    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    int-to-long v9, v1

    and-long v28, v9, v24

    .line 123
    .local v28, "bc":J
    const-wide/16 v9, 0x0

    cmp-long v1, v15, v9

    if-lez v1, :cond_10

    .line 124
    const-wide/16 v9, 0x6c

    cmp-long v1, v26, v9

    if-ltz v1, :cond_e

    mul-long v22, v15, v26

    cmp-long v1, v22, v11

    if-gtz v1, :cond_e

    add-long v22, v3, v11

    move-wide/from16 v30, v11

    move-object/from16 v1, v32

    .end local v11    # "tsz":J
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v1, "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v30, "tsz":J
    :try_start_a
    iget-wide v10, v1, Lcom/mimax/ai/engine/Io$FileSource;->size:J

    cmp-long v9, v22, v10

    if-lez v9, :cond_b

    move-object/from16 v22, v0

    move/from16 v23, v2

    move-object v2, v5

    move-wide/from16 v40, v6

    move-wide/from16 v5, v30

    const/16 v32, 0x0

    move-wide/from16 v30, v13

    goto/16 :goto_7

    .line 125
    :cond_b
    move-wide/from16 v10, v30

    .end local v30    # "tsz":J
    .local v10, "tsz":J
    long-to-int v9, v10

    invoke-virtual {v1, v3, v4, v9}, Lcom/mimax/ai/engine/Io$FileSource;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 126
    .local v9, "t":Ljava/nio/ByteBuffer;
    const/16 v17, 0x0

    move-object/from16 v22, v0

    move/from16 v0, v17

    .local v0, "k":I
    .local v22, "hb":[B
    :goto_5
    move-wide/from16 v30, v13

    .end local v13    # "dtb":J
    .local v30, "dtb":J
    int-to-long v12, v0

    cmp-long v12, v12, v15

    if-gez v12, :cond_d

    .line 127
    int-to-long v12, v0

    mul-long v12, v12, v26

    long-to-int v13, v12

    .line 128
    .local v13, "b":I
    const/16 v12, 0x20

    new-array v14, v12, [B

    .line 129
    .local v14, "nm":[B
    add-int/lit8 v12, v13, 0xc

    invoke-virtual {v9, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v9, v14}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 130
    move/from16 v23, v2

    const/4 v2, 0x0

    const/16 v12, 0x20

    .end local v2    # "ver":I
    .local v23, "ver":I
    invoke-static {v14, v2, v12}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v17, v12

    .line 131
    .local v17, "n":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "vendor_ramdisk_"

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_6

    :cond_c
    move-object/from16 v12, v17

    :goto_6
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v12, v13, 0x4

    invoke-virtual {v9, v12}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v12

    move-wide/from16 v35, v10

    .end local v10    # "tsz":J
    .local v35, "tsz":J
    int-to-long v10, v12

    and-long v10, v10, v24

    add-long v11, v20, v10

    invoke-virtual {v9, v13}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v10

    move-object/from16 v37, v9

    .end local v9    # "t":Ljava/nio/ByteBuffer;
    .local v37, "t":Ljava/nio/ByteBuffer;
    int-to-long v9, v10

    and-long v38, v9, v24

    move-object v9, v8

    const/16 v32, 0x0

    move-object v10, v2

    move-object v2, v5

    move-wide/from16 v40, v6

    move-wide/from16 v5, v35

    .end local v6    # "ps":J
    .end local v35    # "tsz":J
    .local v2, "h":Ljava/nio/ByteBuffer;
    .local v5, "tsz":J
    .local v40, "ps":J
    move v7, v13

    move-object/from16 v35, v14

    .end local v13    # "b":I
    .end local v14    # "nm":[B
    .local v7, "b":I
    .local v35, "nm":[B
    move-wide/from16 v13, v38

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    .line 126
    .end local v7    # "b":I
    .end local v17    # "n":Ljava/lang/String;
    .end local v35    # "nm":[B
    add-int/lit8 v0, v0, 0x1

    move-wide v10, v5

    move-wide/from16 v13, v30

    move-object/from16 v9, v37

    move-wide/from16 v6, v40

    move-object v5, v2

    move/from16 v2, v23

    goto :goto_5

    .end local v23    # "ver":I
    .end local v37    # "t":Ljava/nio/ByteBuffer;
    .end local v40    # "ps":J
    .local v2, "ver":I
    .local v5, "h":Ljava/nio/ByteBuffer;
    .restart local v6    # "ps":J
    .restart local v9    # "t":Ljava/nio/ByteBuffer;
    .restart local v10    # "tsz":J
    :cond_d
    move/from16 v23, v2

    move-object v2, v5

    move-wide/from16 v40, v6

    move-object/from16 v37, v9

    move-wide v5, v10

    .end local v0    # "k":I
    .end local v6    # "ps":J
    .end local v9    # "t":Ljava/nio/ByteBuffer;
    .end local v10    # "tsz":J
    .local v2, "h":Ljava/nio/ByteBuffer;
    .local v5, "tsz":J
    .restart local v23    # "ver":I
    .restart local v40    # "ps":J
    goto :goto_9

    .line 124
    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v22    # "hb":[B
    .end local v23    # "ver":I
    .end local v30    # "dtb":J
    .end local v40    # "ps":J
    .local v0, "hb":[B
    .local v2, "ver":I
    .local v5, "h":Ljava/nio/ByteBuffer;
    .restart local v6    # "ps":J
    .restart local v11    # "tsz":J
    .local v13, "dtb":J
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :cond_e
    move-object/from16 v22, v0

    move/from16 v23, v2

    move-object v2, v5

    move-wide/from16 v40, v6

    move-wide v5, v11

    move-wide/from16 v30, v13

    move-object/from16 v1, v32

    const/16 v32, 0x0

    .end local v0    # "hb":[B
    .end local v6    # "ps":J
    .end local v11    # "tsz":J
    .end local v13    # "dtb":J
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v2, "h":Ljava/nio/ByteBuffer;
    .local v5, "tsz":J
    .restart local v22    # "hb":[B
    .restart local v23    # "ver":I
    .restart local v30    # "dtb":J
    .restart local v40    # "ps":J
    :goto_7
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v7, "\u062c\u062f\u0648\u0644 ramdisk \u0641\u064a vendor_boot v4 \u062a\u0627\u0644\u0641 \u0623\u0648 \u0645\u0628\u062a\u0648\u0631"

    add-long v11, v3, v5

    iget-wide v9, v1, Lcom/mimax/ai/engine/Io$FileSource;->size:J

    cmp-long v9, v11, v9

    if-lez v9, :cond_f

    const/4 v9, 0x1

    goto :goto_8

    :cond_f
    move/from16 v9, v32

    :goto_8
    invoke-direct {v0, v7, v9}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v0

    .line 133
    .end local v22    # "hb":[B
    .end local v23    # "ver":I
    .end local v30    # "dtb":J
    .end local v40    # "ps":J
    .restart local v0    # "hb":[B
    .local v2, "ver":I
    .local v5, "h":Ljava/nio/ByteBuffer;
    .restart local v6    # "ps":J
    .restart local v11    # "tsz":J
    .restart local v13    # "dtb":J
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :cond_10
    move-object/from16 v22, v0

    move/from16 v23, v2

    move-object v2, v5

    move-wide/from16 v40, v6

    move-wide v5, v11

    move-wide/from16 v30, v13

    move-object/from16 v1, v32

    .end local v0    # "hb":[B
    .end local v6    # "ps":J
    .end local v11    # "tsz":J
    .end local v13    # "dtb":J
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v2, "h":Ljava/nio/ByteBuffer;
    .local v5, "tsz":J
    .restart local v22    # "hb":[B
    .restart local v23    # "ver":I
    .restart local v30    # "dtb":J
    .restart local v40    # "ps":J
    const-string v10, "vendor_ramdisk"

    move-object v9, v8

    move-wide/from16 v11, v20

    move-wide/from16 v13, v18

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V

    :goto_9
    nop

    .line 134
    move-wide/from16 v13, v40

    .end local v40    # "ps":J
    .local v13, "ps":J
    invoke-static {v5, v6, v13, v14}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    add-long/2addr v3, v9

    .line 135
    const-string v10, "bootconfig"

    move-object v9, v8

    move-wide v11, v3

    move-object v0, v2

    move-wide/from16 v24, v3

    move-wide v2, v13

    .end local v3    # "o":J
    .end local v13    # "ps":J
    .local v0, "h":Ljava/nio/ByteBuffer;
    .local v2, "ps":J
    .local v24, "o":J
    move-wide/from16 v13, v28

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/BootImg;->add(Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;JJ)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_a

    .line 121
    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v15    # "tn":J
    .end local v22    # "hb":[B
    .end local v23    # "ver":I
    .end local v24    # "o":J
    .end local v26    # "te":J
    .end local v28    # "bc":J
    .end local v30    # "dtb":J
    .local v0, "hb":[B
    .local v2, "ver":I
    .restart local v3    # "o":J
    .local v5, "h":Ljava/nio/ByteBuffer;
    .restart local v6    # "ps":J
    .local v13, "dtb":J
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :cond_11
    move-object/from16 v22, v0

    move/from16 v23, v2

    move-object v0, v5

    move-wide/from16 v30, v13

    move-object/from16 v1, v32

    move-wide v4, v3

    move-wide v2, v6

    .line 137
    .end local v2    # "ver":I
    .end local v3    # "o":J
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v6    # "ps":J
    .end local v13    # "dtb":J
    .end local v18    # "vr":J
    .end local v20    # "vrOff":J
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v33    # "hs":J
    .local v0, "h":Ljava/nio/ByteBuffer;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v22    # "hb":[B
    :goto_a
    nop

    .line 140
    :goto_b
    nop

    .line 141
    invoke-virtual {v1}, Lcom/mimax/ai/engine/Io$FileSource;->close()V

    .line 140
    return-object v8

    .line 115
    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local v22    # "hb":[B
    .local v0, "hb":[B
    .restart local v2    # "ver":I
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v6    # "ps":J
    .local v11, "hs":J
    .restart local v13    # "dtb":J
    .restart local v18    # "vr":J
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :cond_12
    move-object/from16 v22, v0

    move/from16 v23, v2

    move-object v0, v5

    move-wide v2, v6

    move-wide/from16 v33, v11

    move-wide/from16 v30, v13

    move-object/from16 v1, v32

    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v6    # "ps":J
    .end local v11    # "hs":J
    .end local v13    # "dtb":J
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v0, "h":Ljava/nio/ByteBuffer;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v2, "ps":J
    .restart local v22    # "hb":[B
    .restart local v23    # "ver":I
    .restart local v30    # "dtb":J
    .restart local v33    # "hs":J
    :try_start_b
    new-instance v4, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062d\u062c\u0645 \u062a\u0631\u0648\u064a\u0633\u0629 vendor_boot \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-wide/from16 v6, v33

    .end local v33    # "hs":J
    .local v6, "hs":J
    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v4

    .line 110
    .end local v18    # "vr":J
    .end local v22    # "hb":[B
    .end local v23    # "ver":I
    .end local v30    # "dtb":J
    .local v0, "hb":[B
    .local v2, "ver":I
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .local v6, "ps":J
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :cond_13
    move-object/from16 v22, v0

    move/from16 v23, v2

    move-object v0, v5

    move-wide v2, v6

    move-object/from16 v1, v32

    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v6    # "ps":J
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v0, "h":Ljava/nio/ByteBuffer;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v2, "ps":J
    .restart local v22    # "hb":[B
    .restart local v23    # "ver":I
    new-instance v4, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062d\u062c\u0645 \u0627\u0644\u0635\u0641\u062d\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v4

    .line 105
    .end local v2    # "ps":J
    .end local v22    # "hb":[B
    .end local v23    # "ver":I
    .local v0, "hb":[B
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :cond_14
    move-object/from16 v22, v0

    move-object v0, v5

    move-object/from16 v1, v32

    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v0, "h":Ljava/nio/ByteBuffer;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v22    # "hb":[B
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u062a\u0631\u0648\u064a\u0633\u0629 vendor_boot \u0645\u0628\u062a\u0648\u0631\u0629"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v2

    .line 138
    .end local v22    # "hb":[B
    .local v0, "hb":[B
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :cond_15
    move-object/from16 v22, v0

    move-object v0, v5

    move-object/from16 v1, v32

    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v0, "h":Ljava/nio/ByteBuffer;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v22    # "hb":[B
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u0644\u064a\u0633\u062a \u0635\u0648\u0631\u0629 \u0625\u0642\u0644\u0627\u0639 Android (ANDROID! \u0623\u0648 VNDRBOOT)"

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v2

    .line 66
    .end local v0    # "h":Ljava/nio/ByteBuffer;
    .end local v8    # "i":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v22    # "hb":[B
    .restart local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :catchall_3
    move-exception v0

    move-object/from16 v1, v32

    move-object v2, v0

    .end local v32    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    goto :goto_c

    .line 68
    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .local v0, "hb":[B
    .local v2, "s":Lcom/mimax/ai/engine/Io$FileSource;
    :cond_16
    move-object/from16 v22, v0

    move-object v1, v2

    .end local v0    # "hb":[B
    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v22    # "hb":[B
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u0627\u0644\u0645\u0644\u0641 \u0623\u0642\u0635\u0631 \u0645\u0646 \u062a\u0631\u0648\u064a\u0633\u0629 \u0627\u0644\u0625\u0642\u0644\u0627\u0639"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .end local p0    # "f":Ljava/io/File;
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 66
    .end local v22    # "hb":[B
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local p0    # "f":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object v2, v0

    goto :goto_c

    .end local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :catchall_5
    move-exception v0

    move-object v1, v2

    move-object v2, v0

    .end local v2    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    .restart local v1    # "s":Lcom/mimax/ai/engine/Io$FileSource;
    :goto_c
    :try_start_c
    invoke-virtual {v1}, Lcom/mimax/ai/engine/Io$FileSource;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_d

    :catchall_6
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw v2
.end method

.method public static ramdiskCpio(Ljava/io/File;Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)[Ljava/lang/Object;
    .locals 8
    .param p0, "img"    # Ljava/io/File;
    .param p1, "info"    # Lcom/mimax/ai/engine/BootImg$Info;
    .param p2, "compName"    # Ljava/lang/String;
    .param p3, "cacheDir"    # Ljava/io/File;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    invoke-virtual {p1, p2}, Lcom/mimax/ai/engine/BootImg$Info;->comp(Ljava/lang/String;)Lcom/mimax/ai/engine/BootImg$Comp;

    move-result-object v0

    .line 234
    .local v0, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    if-eqz v0, :cond_1

    .line 235
    iget-boolean v1, v0, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-nez v1, :cond_0

    .line 236
    invoke-virtual {p3}, Ljava/io/File;->mkdirs()Z

    .line 237
    new-instance v1, Ljava/io/File;

    const-string v2, "ramdisk.raw"

    invoke-direct {v1, p3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 238
    .local v1, "raw":Ljava/io/File;
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v2, "r":Ljava/io/RandomAccessFile;
    :try_start_0
    new-instance v7, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 239
    .local v7, "o":Ljava/io/OutputStream;
    :try_start_1
    iget-wide v3, v0, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    iget-wide v5, v0, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    invoke-static/range {v2 .. v7}, Lcom/mimax/ai/engine/BootImg;->copyRange(Ljava/io/RandomAccessFile;JJLjava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 240
    :try_start_2
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .end local v7    # "o":Ljava/io/OutputStream;
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 241
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    const-wide/16 v2, 0x10

    iget-wide v4, v0, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    new-array v2, v2, [B

    .line 242
    .local v2, "head":[B
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v3, "in":Ljava/io/InputStream;
    :try_start_3
    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 243
    .end local v3    # "in":Ljava/io/InputStream;
    invoke-static {v2}, Lcom/mimax/ai/engine/BootImg;->compression([B)Ljava/lang/String;

    move-result-object v3

    .line 244
    .local v3, "comp":Ljava/lang/String;
    new-instance v4, Ljava/io/File;

    const-string v5, "ramdisk.cpio"

    invoke-direct {v4, p3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v3, v4, p4}, Lcom/mimax/ai/engine/BootImg;->toCpio(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;

    move-result-object v4

    .line 245
    .local v4, "cpio":Ljava/io/File;
    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 242
    .end local v4    # "cpio":Ljava/io/File;
    .local v3, "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v4

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v4

    .line 238
    .end local v3    # "in":Ljava/io/InputStream;
    .local v2, "r":Ljava/io/RandomAccessFile;
    .restart local v7    # "o":Ljava/io/OutputStream;
    :catchall_2
    move-exception v3

    :try_start_5
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v4

    :try_start_6
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v1    # "raw":Ljava/io/File;
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local p2    # "compName":Ljava/lang/String;
    .end local p3    # "cacheDir":Ljava/io/File;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_1
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .end local v7    # "o":Ljava/io/OutputStream;
    .restart local v0    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v1    # "raw":Ljava/io/File;
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local p2    # "compName":Ljava/lang/String;
    .restart local p3    # "cacheDir":Ljava/io/File;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_4
    move-exception v3

    :try_start_7
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_2

    :catchall_5
    move-exception v4

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v3

    .line 235
    .end local v1    # "raw":Ljava/io/File;
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    :cond_0
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v1

    .line 234
    :cond_1
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0643\u0648\u0651\u0646 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static replaceRamdisk(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V
    .locals 32
    .param p0, "src"    # Ljava/io/File;
    .param p1, "dst"    # Ljava/io/File;
    .param p2, "newRamdisk"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v1

    .line 292
    .local v1, "info":Lcom/mimax/ai/engine/BootImg$Info;
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    const-string v2, "boot"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ramdisk"

    goto :goto_0

    :cond_0
    const-string v0, "vendor_ramdisk"

    :goto_0
    move-object v3, v0

    .line 293
    .local v3, "rname":Ljava/lang/String;
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    const-string v4, "vendor_boot"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    const/4 v5, 0x4

    if-eq v0, v5, :cond_1

    goto :goto_1

    .line 294
    :cond_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v2, "\u062a\u0639\u062f\u064a\u0644 ramdisk \u0641\u064a vendor_boot v4 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 (\u064a\u062d\u062a\u0627\u062c \u0625\u0639\u0627\u062f\u0629 \u0628\u0646\u0627\u0621 \u062c\u062f\u0648\u0644 ramdisk)"

    invoke-direct {v0, v2}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 295
    :cond_2
    :goto_1
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimax/ai/engine/BootImg$Comp;

    .local v5, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-boolean v7, v5, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-nez v7, :cond_3

    .end local v5    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    goto :goto_2

    .restart local v5    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_3
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u062a\u0639\u062f\u064a\u0644: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v5, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v5, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 296
    .end local v5    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_4
    invoke-virtual {v1, v3}, Lcom/mimax/ai/engine/BootImg$Info;->comp(Ljava/lang/String;)Lcom/mimax/ai/engine/BootImg$Comp;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 297
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 298
    iget-wide v7, v1, Lcom/mimax/ai/engine/BootImg$Info;->pageSize:J

    .local v7, "ps":J
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 299
    .local v9, "newLen":J
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v0, v11, v12}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 300
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    move-wide v11, v7

    goto :goto_3

    :cond_5
    const/16 v0, 0x840

    const/16 v5, 0x850

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v11, v0

    invoke-static {v11, v12, v7, v8}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v11

    .line 302
    .local v11, "hdrLen":J
    :goto_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    .line 303
    .local v5, "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/mimax/ai/engine/BootImg$Comp;

    .local v13, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 304
    .end local v13    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_6
    new-instance v0, Lcom/mimax/ai/engine/BootImg$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/mimax/ai/engine/BootImg$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v5, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 305
    const/4 v13, 0x0

    .line 306
    .local v13, "ok":Z
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v14, "r"

    move-object/from16 v15, p0

    invoke-direct {v0, v15, v14}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1f

    move-object v14, v0

    .local v14, "r":Ljava/io/RandomAccessFile;
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    move-object/from16 v6, p1

    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1c

    move-object/from16 v22, v0

    .line 307
    .local v22, "fo":Ljava/io/FileOutputStream;
    :try_start_2
    new-instance v0, Ljava/io/BufferedOutputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_19

    const/high16 v6, 0x100000

    move-wide/from16 v23, v11

    move-object/from16 v11, v22

    .end local v22    # "fo":Ljava/io/FileOutputStream;
    .local v11, "fo":Ljava/io/FileOutputStream;
    .local v23, "hdrLen":J
    :try_start_3
    invoke-direct {v0, v11, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_18

    move-object v6, v0

    .line 308
    .local v6, "o":Ljava/io/BufferedOutputStream;
    :try_start_4
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_15

    if-eqz v0, :cond_7

    move-wide/from16 v25, v9

    move/from16 v22, v13

    move-wide v9, v7

    goto :goto_6

    :cond_7
    move/from16 v22, v13

    .end local v13    # "ok":Z
    .local v22, "ok":Z
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v12

    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_14

    if-eqz v0, :cond_8

    const-wide/16 v17, 0x840

    goto :goto_5

    :cond_8
    const-wide/16 v17, 0x1000

    :goto_5
    move-wide/from16 v25, v9

    move-wide/from16 v9, v17

    .end local v9    # "newLen":J
    .local v25, "newLen":J
    :try_start_6
    invoke-static {v9, v10, v7, v8}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    :goto_6
    long-to-int v0, v9

    new-array v0, v0, [B

    move-object v4, v0

    .line 309
    .local v4, "hdr":[B
    const-wide/16 v9, 0x0

    invoke-virtual {v14, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 310
    invoke-virtual {v14, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 311
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    move-object v9, v0

    .line 313
    .local v9, "h":Ljava/nio/ByteBuffer;
    array-length v0, v4

    int-to-long v12, v0

    invoke-static {v12, v13, v7, v8}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v12

    .line 314
    .local v12, "pos":J
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    move-object v10, v0

    .line 315
    .local v10, "newOff":[J
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    move-object/from16 v27, v0

    .line 316
    .local v27, "newSz":[J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_7
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_13

    if-ge v0, v15, :cond_a

    .line 317
    :try_start_7
    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/mimax/ai/engine/BootImg$Comp;

    .line 318
    .local v15, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    aput-wide v12, v10, v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 319
    move-object/from16 v28, v11

    .end local v11    # "fo":Ljava/io/FileOutputStream;
    .local v28, "fo":Ljava/io/FileOutputStream;
    :try_start_8
    iget-object v11, v15, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-eqz v11, :cond_9

    move-object v11, v3

    move-object/from16 v29, v4

    move-wide/from16 v3, v25

    goto :goto_8

    :cond_9
    move-object v11, v3

    move-object/from16 v29, v4

    .end local v3    # "rname":Ljava/lang/String;
    .end local v4    # "hdr":[B
    .local v11, "rname":Ljava/lang/String;
    .local v29, "hdr":[B
    :try_start_9
    iget-wide v3, v15, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    :goto_8
    aput-wide v3, v27, v0

    .line 320
    aget-wide v3, v27, v0

    invoke-static {v3, v4, v7, v8}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    add-long/2addr v12, v3

    .line 316
    .end local v15    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v15, p0

    move-object v3, v11

    move-object/from16 v11, v28

    move-object/from16 v4, v29

    goto :goto_7

    .line 306
    .end local v0    # "i":I
    .end local v9    # "h":Ljava/nio/ByteBuffer;
    .end local v10    # "newOff":[J
    .end local v12    # "pos":J
    .end local v27    # "newSz":[J
    .end local v29    # "hdr":[B
    :catchall_0
    move-exception v0

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-wide/from16 v2, v25

    move-object v1, v0

    goto/16 :goto_17

    .end local v11    # "rname":Ljava/lang/String;
    .restart local v3    # "rname":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v11, v3

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-wide/from16 v2, v25

    move-object v1, v0

    .end local v3    # "rname":Ljava/lang/String;
    .restart local v11    # "rname":Ljava/lang/String;
    goto/16 :goto_17

    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v3    # "rname":Ljava/lang/String;
    .local v11, "fo":Ljava/io/FileOutputStream;
    :catchall_2
    move-exception v0

    move-object/from16 v28, v11

    move-object v11, v3

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-wide/from16 v2, v25

    move-object v1, v0

    .end local v3    # "rname":Ljava/lang/String;
    .local v11, "rname":Ljava/lang/String;
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    goto/16 :goto_17

    .line 316
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v0    # "i":I
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v4    # "hdr":[B
    .restart local v9    # "h":Ljava/nio/ByteBuffer;
    .restart local v10    # "newOff":[J
    .local v11, "fo":Ljava/io/FileOutputStream;
    .restart local v12    # "pos":J
    .restart local v27    # "newSz":[J
    :cond_a
    move-object/from16 v29, v4

    move-object/from16 v28, v11

    move-object v11, v3

    .line 323
    .end local v0    # "i":I
    .end local v3    # "rname":Ljava/lang/String;
    .end local v4    # "hdr":[B
    .local v11, "rname":Ljava/lang/String;
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v29    # "hdr":[B
    :try_start_a
    iget-object v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_12

    if-eqz v0, :cond_10

    .line 324
    :try_start_b
    iget v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->version:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    const/4 v2, 0x3

    if-lt v0, v2, :cond_b

    const/16 v0, 0xc

    move-wide/from16 v2, v25

    .end local v25    # "newLen":J
    .local v2, "newLen":J
    long-to-int v4, v2

    :try_start_c
    invoke-virtual {v9, v0, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    goto :goto_9

    .end local v2    # "newLen":J
    .restart local v25    # "newLen":J
    :cond_b
    move-wide/from16 v2, v25

    .end local v25    # "newLen":J
    .restart local v2    # "newLen":J
    const/16 v0, 0x10

    long-to-int v4, v2

    invoke-virtual {v9, v0, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 325
    :goto_9
    iget v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    const/4 v4, 0x1

    if-eq v0, v4, :cond_d

    iget v0, v1, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_c

    goto :goto_a

    :cond_c
    move-wide/from16 v25, v12

    goto :goto_d

    .line 326
    :cond_d
    :goto_a
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_b
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_f

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/engine/BootImg$Comp;

    iget-object v4, v4, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    const-string v15, "recovery_dtbo"

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    move-wide/from16 v25, v12

    .end local v12    # "pos":J
    .local v25, "pos":J
    aget-wide v12, v10, v0

    const/16 v4, 0x664

    invoke-virtual {v9, v4, v12, v13}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_c

    .end local v25    # "pos":J
    .restart local v12    # "pos":J
    :cond_e
    move-wide/from16 v25, v12

    .end local v12    # "pos":J
    .restart local v25    # "pos":J
    :goto_c
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v12, v25

    goto :goto_b

    .end local v25    # "pos":J
    .restart local v12    # "pos":J
    :cond_f
    move-wide/from16 v25, v12

    .end local v0    # "i":I
    .end local v12    # "pos":J
    .restart local v25    # "pos":J
    goto :goto_d

    .line 306
    .end local v9    # "h":Ljava/nio/ByteBuffer;
    .end local v10    # "newOff":[J
    .end local v25    # "pos":J
    .end local v27    # "newSz":[J
    .end local v29    # "hdr":[B
    :catchall_3
    move-exception v0

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-object v1, v0

    goto/16 :goto_17

    .end local v2    # "newLen":J
    .local v25, "newLen":J
    :catchall_4
    move-exception v0

    move-wide/from16 v2, v25

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-object v1, v0

    .end local v25    # "newLen":J
    .restart local v2    # "newLen":J
    goto/16 :goto_17

    .line 329
    .end local v2    # "newLen":J
    .restart local v9    # "h":Ljava/nio/ByteBuffer;
    .restart local v10    # "newOff":[J
    .restart local v12    # "pos":J
    .restart local v25    # "newLen":J
    .restart local v27    # "newSz":[J
    .restart local v29    # "hdr":[B
    :cond_10
    move-wide/from16 v2, v25

    move-wide/from16 v25, v12

    .end local v12    # "pos":J
    .restart local v2    # "newLen":J
    .local v25, "pos":J
    const/16 v0, 0x18

    long-to-int v4, v2

    :try_start_d
    invoke-virtual {v9, v0, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 331
    :goto_d
    move-object/from16 v4, v29

    .end local v29    # "hdr":[B
    .restart local v4    # "hdr":[B
    invoke-virtual {v6, v4}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 332
    array-length v0, v4

    int-to-long v12, v0

    .local v12, "p":J
    :goto_e
    array-length v0, v4

    move-object v15, v9

    move-object/from16 v29, v10

    .end local v9    # "h":Ljava/nio/ByteBuffer;
    .end local v10    # "newOff":[J
    .local v15, "h":Ljava/nio/ByteBuffer;
    .local v29, "newOff":[J
    int-to-long v9, v0

    invoke-static {v9, v10, v7, v8}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v9
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_11

    cmp-long v0, v12, v9

    const/4 v9, 0x0

    if-gez v0, :cond_11

    :try_start_e
    invoke-virtual {v6, v9}, Ljava/io/BufferedOutputStream;->write(I)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    const-wide/16 v9, 0x1

    add-long/2addr v12, v9

    move-object v9, v15

    move-object/from16 v10, v29

    goto :goto_e

    .line 333
    .end local v12    # "p":J
    :cond_11
    const/4 v0, 0x0

    move v10, v0

    .local v10, "i":I
    :goto_f
    :try_start_f
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_11

    if-ge v10, v0, :cond_15

    .line 334
    :try_start_10
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/BootImg$Comp;

    move-object v12, v0

    .line 335
    .local v12, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-object v0, v12, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    if-eqz v0, :cond_13

    .line 336
    :try_start_11
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v13, Ljava/io/FileInputStream;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    move-object/from16 v9, p2

    :try_start_12
    invoke-direct {v13, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    move-object v13, v0

    .line 337
    .local v13, "in":Ljava/io/InputStream;
    const/high16 v0, 0x10000

    :try_start_13
    new-array v0, v0, [B

    .line 339
    .local v0, "b":[B
    :goto_10
    invoke-virtual {v13, v0}, Ljava/io/InputStream;->read([B)I

    move-result v16
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    move/from16 v17, v16

    .local v17, "n":I
    if-lez v16, :cond_12

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move/from16 v4, v17

    const/4 v5, 0x0

    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v17    # "n":I
    .local v4, "n":I
    .local v30, "hdr":[B
    .local v31, "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :try_start_14
    invoke-virtual {v6, v0, v5, v4}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    move-object/from16 v4, v30

    move-object/from16 v5, v31

    goto :goto_10

    .line 336
    .end local v0    # "b":[B
    .end local v4    # "n":I
    :catchall_5
    move-exception v0

    move-object v4, v0

    goto :goto_11

    .line 339
    .end local v30    # "hdr":[B
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v0    # "b":[B
    .local v4, "hdr":[B
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v17    # "n":I
    :cond_12
    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move/from16 v4, v17

    .line 340
    .end local v0    # "b":[B
    .end local v4    # "hdr":[B
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v17    # "n":I
    .restart local v30    # "hdr":[B
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :try_start_15
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    .line 336
    .end local v13    # "in":Ljava/io/InputStream;
    move-object v13, v1

    goto :goto_14

    .line 306
    .end local v10    # "i":I
    .end local v12    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v15    # "h":Ljava/nio/ByteBuffer;
    .end local v25    # "pos":J
    .end local v27    # "newSz":[J
    .end local v29    # "newOff":[J
    .end local v30    # "hdr":[B
    :catchall_6
    move-exception v0

    move-object v10, v1

    move-object v1, v0

    goto/16 :goto_17

    .line 336
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v4    # "hdr":[B
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v10    # "i":I
    .restart local v12    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v13    # "in":Ljava/io/InputStream;
    .restart local v15    # "h":Ljava/nio/ByteBuffer;
    .restart local v25    # "pos":J
    .restart local v27    # "newSz":[J
    .restart local v29    # "newOff":[J
    :catchall_7
    move-exception v0

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move-object v4, v0

    .end local v4    # "hdr":[B
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v30    # "hdr":[B
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :goto_11
    :try_start_16
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    goto :goto_12

    :catchall_8
    move-exception v0

    move-object v5, v0

    :try_start_17
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v2    # "newLen":J
    .end local v6    # "o":Ljava/io/BufferedOutputStream;
    .end local v7    # "ps":J
    .end local v11    # "rname":Ljava/lang/String;
    .end local v14    # "r":Ljava/io/RandomAccessFile;
    .end local v22    # "ok":Z
    .end local v23    # "hdrLen":J
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "newRamdisk":Ljava/io/File;
    :goto_12
    throw v4
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    .line 306
    .end local v10    # "i":I
    .end local v12    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v13    # "in":Ljava/io/InputStream;
    .end local v15    # "h":Ljava/nio/ByteBuffer;
    .end local v25    # "pos":J
    .end local v27    # "newSz":[J
    .end local v29    # "newOff":[J
    .end local v30    # "hdr":[B
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v2    # "newLen":J
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v6    # "o":Ljava/io/BufferedOutputStream;
    .restart local v7    # "ps":J
    .restart local v11    # "rname":Ljava/lang/String;
    .restart local v14    # "r":Ljava/io/RandomAccessFile;
    .restart local v22    # "ok":Z
    .restart local v23    # "hdrLen":J
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "newRamdisk":Ljava/io/File;
    :catchall_9
    move-exception v0

    goto :goto_13

    :catchall_a
    move-exception v0

    move-object/from16 v9, p2

    :goto_13
    move-object/from16 v31, v5

    move-object v10, v1

    move-object v1, v0

    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto/16 :goto_17

    .line 341
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v4    # "hdr":[B
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v10    # "i":I
    .restart local v12    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    .restart local v15    # "h":Ljava/nio/ByteBuffer;
    .restart local v25    # "pos":J
    .restart local v27    # "newSz":[J
    .restart local v29    # "newOff":[J
    :cond_13
    move-object/from16 v9, p2

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    .end local v4    # "hdr":[B
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v30    # "hdr":[B
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :try_start_18
    iget-wide v4, v12, Lcom/mimax/ai/engine/BootImg$Comp;->off:J
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_c

    move-object v13, v1

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v13, "info":Lcom/mimax/ai/engine/BootImg$Info;
    :try_start_19
    iget-wide v0, v12, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    move-object/from16 v16, v14

    move-wide/from16 v17, v4

    move-wide/from16 v19, v0

    move-object/from16 v21, v6

    invoke-static/range {v16 .. v21}, Lcom/mimax/ai/engine/BootImg;->copyRange(Ljava/io/RandomAccessFile;JJLjava/io/OutputStream;)V

    .line 342
    :goto_14
    aget-wide v0, v27, v10

    .local v0, "p":J
    :goto_15
    aget-wide v4, v27, v10

    invoke-static {v4, v5, v7, v8}, Lcom/mimax/ai/engine/BootImg;->al(JJ)J

    move-result-wide v4

    cmp-long v4, v0, v4

    if-gez v4, :cond_14

    const/4 v4, 0x0

    invoke-virtual {v6, v4}, Ljava/io/BufferedOutputStream;->write(I)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    const-wide/16 v16, 0x1

    add-long v0, v0, v16

    goto :goto_15

    :cond_14
    const/4 v4, 0x0

    const-wide/16 v16, 0x1

    .line 333
    .end local v0    # "p":J
    .end local v12    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    add-int/lit8 v10, v10, 0x1

    move v9, v4

    move-object v1, v13

    move-object/from16 v4, v30

    move-object/from16 v5, v31

    goto/16 :goto_f

    .line 306
    .end local v10    # "i":I
    .end local v15    # "h":Ljava/nio/ByteBuffer;
    .end local v25    # "pos":J
    .end local v27    # "newSz":[J
    .end local v29    # "newOff":[J
    .end local v30    # "hdr":[B
    :catchall_b
    move-exception v0

    move-object v1, v0

    move-object v10, v13

    goto/16 :goto_17

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    :catchall_c
    move-exception v0

    move-object v13, v1

    move-object v1, v0

    move-object v10, v13

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    goto/16 :goto_17

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :catchall_d
    move-exception v0

    move-object/from16 v9, p2

    move-object v13, v1

    move-object/from16 v31, v5

    move-object v1, v0

    move-object v10, v13

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto/16 :goto_17

    .line 333
    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v4    # "hdr":[B
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v10    # "i":I
    .restart local v15    # "h":Ljava/nio/ByteBuffer;
    .restart local v25    # "pos":J
    .restart local v27    # "newSz":[J
    .restart local v29    # "newOff":[J
    :cond_15
    move-object/from16 v9, p2

    move-object v13, v1

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    .line 344
    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v4    # "hdr":[B
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v10    # "i":I
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v30    # "hdr":[B
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    const/4 v1, 0x1

    .line 345
    .end local v15    # "h":Ljava/nio/ByteBuffer;
    .end local v22    # "ok":Z
    .end local v25    # "pos":J
    .end local v27    # "newSz":[J
    .end local v29    # "newOff":[J
    .end local v30    # "hdr":[B
    .local v1, "ok":Z
    :try_start_1a
    invoke-virtual {v6}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_10

    .end local v6    # "o":Ljava/io/BufferedOutputStream;
    :try_start_1b
    invoke-virtual/range {v28 .. v28}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_f

    .end local v28    # "fo":Ljava/io/FileOutputStream;
    :try_start_1c
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_e

    .end local v14    # "r":Ljava/io/RandomAccessFile;
    if-nez v1, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 346
    :cond_16
    invoke-static/range {p1 .. p1}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v0

    .line 347
    .local v0, "chk":Lcom/mimax/ai/engine/BootImg$Info;
    invoke-virtual {v0, v11}, Lcom/mimax/ai/engine/BootImg$Info;->comp(Ljava/lang/String;)Lcom/mimax/ai/engine/BootImg$Comp;

    move-result-object v4

    .line 348
    .local v4, "nc":Lcom/mimax/ai/engine/BootImg$Comp;
    if-eqz v4, :cond_19

    iget-wide v5, v4, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    cmp-long v5, v5, v2

    if-nez v5, :cond_19

    iget-object v5, v0, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    move-object v10, v13

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v10, "info":Lcom/mimax/ai/engine/BootImg$Info;
    iget-object v6, v10, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ne v5, v6, :cond_1a

    .line 349
    iget-object v5, v0, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_16
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_18

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimax/ai/engine/BootImg$Comp;

    .local v6, "k":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-boolean v12, v6, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-nez v12, :cond_17

    .end local v6    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    goto :goto_16

    .restart local v6    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_17
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    new-instance v5, Ljava/io/IOException;

    const-string v12, "\u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0646\u0627\u062a\u062c\u0629 \u0645\u0628\u062a\u0648\u0631\u0629"

    invoke-direct {v5, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 350
    .end local v6    # "k":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_18
    return-void

    .line 348
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    :cond_19
    move-object v10, v13

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    new-instance v5, Ljava/io/IOException;

    const-string v6, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0646\u0627\u062a\u062c\u0629"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 345
    .end local v0    # "chk":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v4    # "nc":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    :catchall_e
    move-exception v0

    move-object v10, v13

    move v13, v1

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    goto/16 :goto_1d

    .line 306
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v14    # "r":Ljava/io/RandomAccessFile;
    :catchall_f
    move-exception v0

    move-object v10, v13

    move v13, v1

    move-object v1, v0

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    goto/16 :goto_1b

    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    :catchall_10
    move-exception v0

    move-object v10, v13

    move v13, v1

    move-object v1, v0

    .end local v13    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    goto/16 :goto_19

    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .local v1, "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .local v6, "o":Ljava/io/BufferedOutputStream;
    .restart local v22    # "ok":Z
    :catchall_11
    move-exception v0

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto :goto_17

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .local v25, "newLen":J
    :catchall_12
    move-exception v0

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-wide/from16 v2, v25

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v25    # "newLen":J
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto :goto_17

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .local v11, "fo":Ljava/io/FileOutputStream;
    .restart local v25    # "newLen":J
    :catchall_13
    move-exception v0

    move-object/from16 v9, p2

    move-object v10, v1

    move-object/from16 v31, v5

    move-object/from16 v28, v11

    move-object v11, v3

    move-wide/from16 v2, v25

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v25    # "newLen":J
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto :goto_17

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .local v9, "newLen":J
    .local v11, "fo":Ljava/io/FileOutputStream;
    :catchall_14
    move-exception v0

    move-object/from16 v31, v5

    move-object/from16 v28, v11

    move-object v11, v3

    move-wide v2, v9

    move-object/from16 v9, p2

    move-object v10, v1

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v9    # "newLen":J
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto :goto_17

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v22    # "ok":Z
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v9    # "newLen":J
    .local v11, "fo":Ljava/io/FileOutputStream;
    .local v13, "ok":Z
    :catchall_15
    move-exception v0

    move-object/from16 v31, v5

    move-object/from16 v28, v11

    move/from16 v22, v13

    move-object v11, v3

    move-wide v2, v9

    move-object/from16 v9, p2

    move-object v10, v1

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v9    # "newLen":J
    .end local v13    # "ok":Z
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v22    # "ok":Z
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :goto_17
    :try_start_1d
    invoke-virtual {v6}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_16

    goto :goto_18

    :catchall_16
    move-exception v0

    move-object v4, v0

    :try_start_1e
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "newLen":J
    .end local v7    # "ps":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v11    # "rname":Ljava/lang/String;
    .end local v14    # "r":Ljava/io/RandomAccessFile;
    .end local v22    # "ok":Z
    .end local v23    # "hdrLen":J
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "newRamdisk":Ljava/io/File;
    :goto_18
    throw v1
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_17

    .end local v6    # "o":Ljava/io/BufferedOutputStream;
    .restart local v2    # "newLen":J
    .restart local v7    # "ps":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v11    # "rname":Ljava/lang/String;
    .restart local v14    # "r":Ljava/io/RandomAccessFile;
    .restart local v22    # "ok":Z
    .restart local v23    # "hdrLen":J
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "newRamdisk":Ljava/io/File;
    :catchall_17
    move-exception v0

    move-object v1, v0

    move/from16 v13, v22

    goto :goto_19

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v22    # "ok":Z
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v9    # "newLen":J
    .local v11, "fo":Ljava/io/FileOutputStream;
    .restart local v13    # "ok":Z
    :catchall_18
    move-exception v0

    move-object/from16 v31, v5

    move-object/from16 v28, v11

    move/from16 v22, v13

    move-object v11, v3

    move-wide v2, v9

    move-object/from16 v9, p2

    move-object v10, v1

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v9    # "newLen":J
    .end local v13    # "ok":Z
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v22    # "ok":Z
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    goto :goto_19

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v23    # "hdrLen":J
    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v9    # "newLen":J
    .local v11, "hdrLen":J
    .restart local v13    # "ok":Z
    .local v22, "fo":Ljava/io/FileOutputStream;
    :catchall_19
    move-exception v0

    move-object/from16 v31, v5

    move-wide/from16 v23, v11

    move-object/from16 v28, v22

    move-object v11, v3

    move-wide v2, v9

    move/from16 v22, v13

    move-object/from16 v9, p2

    move-object v10, v1

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v9    # "newLen":J
    .end local v22    # "fo":Ljava/io/FileOutputStream;
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v23    # "hdrLen":J
    .restart local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :goto_19
    :try_start_1f
    invoke-virtual/range {v28 .. v28}, Ljava/io/FileOutputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_1a

    goto :goto_1a

    :catchall_1a
    move-exception v0

    move-object v4, v0

    :try_start_20
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "newLen":J
    .end local v7    # "ps":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v11    # "rname":Ljava/lang/String;
    .end local v13    # "ok":Z
    .end local v14    # "r":Ljava/io/RandomAccessFile;
    .end local v23    # "hdrLen":J
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "newRamdisk":Ljava/io/File;
    :goto_1a
    throw v1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_1b

    .end local v28    # "fo":Ljava/io/FileOutputStream;
    .restart local v2    # "newLen":J
    .restart local v7    # "ps":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v11    # "rname":Ljava/lang/String;
    .restart local v13    # "ok":Z
    .restart local v14    # "r":Ljava/io/RandomAccessFile;
    .restart local v23    # "hdrLen":J
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "newRamdisk":Ljava/io/File;
    :catchall_1b
    move-exception v0

    move-object v1, v0

    goto :goto_1b

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v23    # "hdrLen":J
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v9    # "newLen":J
    .local v11, "hdrLen":J
    :catchall_1c
    move-exception v0

    move-object/from16 v31, v5

    move-wide/from16 v23, v11

    move/from16 v22, v13

    move-object v11, v3

    move-wide v2, v9

    move-object/from16 v9, p2

    move-object v10, v1

    move-object v1, v0

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v9    # "newLen":J
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v23    # "hdrLen":J
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :goto_1b
    :try_start_21
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_1d

    goto :goto_1c

    :catchall_1d
    move-exception v0

    move-object v4, v0

    :try_start_22
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "newLen":J
    .end local v7    # "ps":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v11    # "rname":Ljava/lang/String;
    .end local v13    # "ok":Z
    .end local v23    # "hdrLen":J
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "newRamdisk":Ljava/io/File;
    :goto_1c
    throw v1
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_1e

    .line 345
    .end local v14    # "r":Ljava/io/RandomAccessFile;
    .restart local v2    # "newLen":J
    .restart local v7    # "ps":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v11    # "rname":Ljava/lang/String;
    .restart local v13    # "ok":Z
    .restart local v23    # "hdrLen":J
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "newRamdisk":Ljava/io/File;
    :catchall_1e
    move-exception v0

    goto :goto_1d

    .end local v2    # "newLen":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v23    # "hdrLen":J
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    .restart local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v9    # "newLen":J
    .local v11, "hdrLen":J
    :catchall_1f
    move-exception v0

    move-object/from16 v31, v5

    move-wide/from16 v23, v11

    move/from16 v22, v13

    move-object v11, v3

    move-wide v2, v9

    move-object/from16 v9, p2

    move-object v10, v1

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v3    # "rname":Ljava/lang/String;
    .end local v5    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .end local v9    # "newLen":J
    .restart local v2    # "newLen":J
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .local v11, "rname":Ljava/lang/String;
    .restart local v23    # "hdrLen":J
    .restart local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    :goto_1d
    if-nez v13, :cond_1b

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    :cond_1b
    throw v0

    .line 297
    .end local v2    # "newLen":J
    .end local v7    # "ps":J
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v11    # "rname":Ljava/lang/String;
    .end local v13    # "ok":Z
    .end local v23    # "hdrLen":J
    .end local v31    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/BootImg$Comp;>;"
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v3    # "rname":Ljava/lang/String;
    :cond_1c
    move-object v10, v1

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642 \u0627\u0644\u0623\u0635\u0644 \u0645\u0628\u0627\u0634\u0631\u0629"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 296
    .end local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    :cond_1d
    move-object v10, v1

    .end local v1    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v10    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0644\u0627 \u064a\u0648\u062c\u062f ramdisk \u0641\u064a \u0647\u0630\u0647 \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static setCmdline(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V
    .locals 12
    .param p0, "src"    # Ljava/io/File;
    .param p1, "dst"    # Ljava/io/File;
    .param p2, "cmdline"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    invoke-static {p0}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v0

    .line 261
    .local v0, "info":Lcom/mimax/ai/engine/BootImg$Info;
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 262
    .local v1, "cb":[B
    const/4 v2, -0x1

    .local v2, "off2":I
    const/4 v3, 0x0

    .line 263
    .local v3, "max2":I
    iget-object v4, v0, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    const-string v5, "vendor_boot"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x1c

    .local v4, "off":I
    const/16 v5, 0x800

    .local v5, "max":I
    goto :goto_0

    .line 264
    .end local v4    # "off":I
    .end local v5    # "max":I
    :cond_0
    iget v4, v0, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    const/4 v5, 0x3

    if-lt v4, v5, :cond_1

    const/16 v4, 0x2c

    .restart local v4    # "off":I
    const/16 v5, 0x600

    .restart local v5    # "max":I
    goto :goto_0

    .line 265
    .end local v4    # "off":I
    .end local v5    # "max":I
    :cond_1
    const/16 v4, 0x40

    .restart local v4    # "off":I
    const/16 v5, 0x200

    .restart local v5    # "max":I
    const/16 v2, 0x260

    const/16 v3, 0x400

    .line 266
    :goto_0
    array-length v6, v1

    add-int/lit8 v7, v5, -0x1

    const/4 v8, 0x0

    if-ltz v2, :cond_2

    add-int/lit8 v9, v3, -0x1

    goto :goto_1

    :cond_2
    move v9, v8

    :goto_1
    add-int/2addr v7, v9

    if-le v6, v7, :cond_4

    .line 267
    new-instance v6, Ljava/io/IOException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0633\u0637\u0631 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0623\u0637\u0648\u0644 \u0645\u0646 \u0627\u0644\u0645\u0633\u0645\u0648\u062d ("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v9, v5, -0x1

    if-ltz v2, :cond_3

    add-int/lit8 v8, v3, -0x1

    :cond_3
    add-int/2addr v9, v8

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u0628\u0627\u064a\u062a)"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 268
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    .line 269
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v6, v9, v10}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 270
    invoke-static {p0, p1}, Lcom/mimax/ai/engine/BootImg;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 271
    const/4 v6, 0x0

    .line 272
    .local v6, "ok":Z
    :try_start_0
    new-instance v7, Ljava/io/RandomAccessFile;

    const-string v9, "rw"

    invoke-direct {v7, p1, v9}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 273
    .local v7, "r":Ljava/io/RandomAccessFile;
    int-to-long v9, v4

    :try_start_1
    invoke-virtual {v7, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 274
    new-array v9, v5, [B

    invoke-virtual {v7, v9}, Ljava/io/RandomAccessFile;->write([B)V

    .line 275
    if-ltz v2, :cond_5

    int-to-long v9, v2

    invoke-virtual {v7, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    new-array v9, v3, [B

    invoke-virtual {v7, v9}, Ljava/io/RandomAccessFile;->write([B)V

    .line 276
    :cond_5
    array-length v9, v1

    add-int/lit8 v10, v5, -0x1

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 277
    .local v9, "first":I
    int-to-long v10, v4

    invoke-virtual {v7, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 278
    invoke-virtual {v7, v1, v8, v9}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 279
    array-length v8, v1

    if-le v8, v9, :cond_6

    int-to-long v10, v2

    invoke-virtual {v7, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    array-length v8, v1

    sub-int/2addr v8, v9

    invoke-virtual {v7, v1, v9, v8}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 280
    :cond_6
    const/4 v6, 0x1

    .line 281
    .end local v9    # "first":I
    :try_start_2
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v7    # "r":Ljava/io/RandomAccessFile;
    if-nez v6, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 282
    :cond_7
    invoke-static {p1}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v7

    .line 283
    .local v7, "chk":Lcom/mimax/ai/engine/BootImg$Info;
    iget-object v8, v7, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 284
    return-void

    .line 283
    :cond_8
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    new-instance v8, Ljava/io/IOException;

    const-string v9, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u0633\u0637\u0631 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0646\u0627\u062a\u062c \u0644\u0627 \u064a\u0637\u0627\u0628\u0642"

    invoke-direct {v8, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 272
    .local v7, "r":Ljava/io/RandomAccessFile;
    :catchall_0
    move-exception v8

    :try_start_3
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v9

    :try_start_4
    invoke-virtual {v8, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v1    # "cb":[B
    .end local v2    # "off2":I
    .end local v3    # "max2":I
    .end local v4    # "off":I
    .end local v5    # "max":I
    .end local v6    # "ok":Z
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "cmdline":Ljava/lang/String;
    :goto_2
    throw v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 281
    .end local v7    # "r":Ljava/io/RandomAccessFile;
    .restart local v0    # "info":Lcom/mimax/ai/engine/BootImg$Info;
    .restart local v1    # "cb":[B
    .restart local v2    # "off2":I
    .restart local v3    # "max2":I
    .restart local v4    # "off":I
    .restart local v5    # "max":I
    .restart local v6    # "ok":Z
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "cmdline":Ljava/lang/String;
    :catchall_2
    move-exception v7

    if-nez v6, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_9
    throw v7

    .line 268
    .end local v6    # "ok":Z
    :cond_a
    new-instance v6, Ljava/io/IOException;

    const-string v7, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642 \u0627\u0644\u0623\u0635\u0644 \u0645\u0628\u0627\u0634\u0631\u0629"

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public static toCpio(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;
    .locals 7
    .param p0, "ramdisk"    # Ljava/io/File;
    .param p1, "comp"    # Ljava/lang/String;
    .param p2, "cpioOut"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    const-string v0, "cpio"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 211
    :cond_0
    const-string v0, "gzip"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "lz4"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 212
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v1, "raw"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0636\u063a\u0637 \u0645\u0639\u0631\u0648\u0641 \u0648\u0644\u0627 \u062a\u0648\u0642\u064a\u0639 cpio"

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0648\u0627\u0631\u0632\u0645\u064a\u0629 \u0627\u0644\u0636\u063a\u0637 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u0625\u0635\u062f\u0627\u0631"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 213
    :cond_2
    const/4 v1, 0x0

    .line 214
    .local v1, "ok":Z
    :try_start_0
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 215
    .local v2, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 216
    .local v3, "o":Ljava/io/OutputStream;
    :try_start_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 217
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v0, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 218
    .local v0, "g":Ljava/io/InputStream;
    const/high16 v4, 0x10000

    new-array v4, v4, [B

    .line 220
    .local v4, "b":[B
    :goto_1
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    move v6, v5

    .local v6, "n":I
    if-lez v5, :cond_4

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    :cond_3
    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .end local v0    # "g":Ljava/io/InputStream;
    .end local v4    # "b":[B
    .end local v6    # "n":I
    :cond_4
    goto :goto_2

    .line 221
    :cond_5
    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Lz4;->decompress(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    nop

    .line 222
    const/4 v1, 0x1

    .line 223
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v3    # "o":Ljava/io/OutputStream;
    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/util/zip/ZipException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 226
    .end local v2    # "in":Ljava/io/InputStream;
    if-nez v1, :cond_6

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 228
    :cond_6
    return-object p2

    .line 214
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local v3    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v4

    :try_start_6
    invoke-virtual {v0, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "ok":Z
    .end local v2    # "in":Ljava/io/InputStream;
    .end local p0    # "ramdisk":Ljava/io/File;
    .end local p1    # "comp":Ljava/lang/String;
    .end local p2    # "cpioOut":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_3
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v3    # "o":Ljava/io/OutputStream;
    .restart local v1    # "ok":Z
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local p0    # "ramdisk":Ljava/io/File;
    .restart local p1    # "comp":Ljava/lang/String;
    .restart local p2    # "cpioOut":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_2
    move-exception v0

    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v3

    :try_start_8
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "ok":Z
    .end local p0    # "ramdisk":Ljava/io/File;
    .end local p1    # "comp":Ljava/lang/String;
    .end local p2    # "cpioOut":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_4
    throw v0
    :try_end_8
    .catch Ljava/util/zip/ZipException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 226
    .end local v2    # "in":Ljava/io/InputStream;
    .restart local v1    # "ok":Z
    .restart local p0    # "ramdisk":Ljava/io/File;
    .restart local p1    # "comp":Ljava/lang/String;
    .restart local p2    # "cpioOut":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_4
    move-exception v0

    goto :goto_5

    .line 223
    :catch_0
    move-exception v0

    .line 224
    .local v0, "e":Ljava/util/zip/ZipException;
    :try_start_9
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0628\u064a\u0627\u0646\u0627\u062a gzip \u0641\u064a ramdisk \u062a\u0627\u0644\u0641\u0629: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/zip/ZipException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "ok":Z
    .end local p0    # "ramdisk":Ljava/io/File;
    .end local p1    # "comp":Ljava/lang/String;
    .end local p2    # "cpioOut":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 226
    .end local v0    # "e":Ljava/util/zip/ZipException;
    .restart local v1    # "ok":Z
    .restart local p0    # "ramdisk":Ljava/io/File;
    .restart local p1    # "comp":Ljava/lang/String;
    .restart local p2    # "cpioOut":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_5
    if-nez v1, :cond_7

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 227
    :cond_7
    throw v0
.end method
