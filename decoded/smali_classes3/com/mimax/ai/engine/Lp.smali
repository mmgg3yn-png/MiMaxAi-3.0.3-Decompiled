.class public final Lcom/mimax/ai/engine/Lp;
.super Ljava/lang/Object;
.source "Lp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Lp$Meta;,
        Lcom/mimax/ai/engine/Lp$Group;,
        Lcom/mimax/ai/engine/Lp$Part;
    }
.end annotation


# static fields
.field public static final GEO_MAGIC:I = 0x616c4467

.field static final GEO_SIZE:I = 0x1000

.field public static final META_MAGIC:I = 0x414c5067

.field static final RESERVED:I = 0x1000


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static align(JJ)J
    .locals 4
    .param p0, "n"    # J
    .param p2, "a"    # J

    .line 164
    add-long v0, p0, p2

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    div-long/2addr v0, p2

    mul-long/2addr v0, p2

    return-wide v0
.end method

.method static checksumOk([BI)Z
    .locals 4
    .param p0, "data"    # [B
    .param p1, "csumOff"    # I

    .line 51
    add-int/lit8 v0, p1, 0x20

    invoke-static {p0, p1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .local v0, "stored":[B
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 52
    .local v1, "copy":[B
    add-int/lit8 v2, p1, 0x20

    const/4 v3, 0x0

    invoke-static {v1, p1, v2, v3}, Ljava/util/Arrays;->fill([BIIB)V

    .line 53
    invoke-static {v1}, Lcom/mimax/ai/engine/Lp;->sha256([B)[B

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    return v2
.end method

.method public static extract(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J
    .locals 10
    .param p0, "dev"    # Lcom/mimax/ai/engine/Vsrc;
    .param p1, "p"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p2, "out"    # Ljava/io/File;
    .param p3, "pr"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 151
    .local v0, "dir":Ljava/io/File;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 152
    :cond_0
    iget-wide v1, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    invoke-static {v0, v1, v2}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 153
    const/4 v1, 0x0

    .line 154
    .local v1, "ok":Z
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, p2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 155
    .local v2, "raf":Ljava/io/RandomAccessFile;
    const-wide/16 v3, 0x0

    :try_start_1
    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 156
    invoke-static {p0, p1}, Lcom/mimax/ai/engine/Lp;->open(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v4

    const-wide/16 v6, 0x0

    move-object v5, v2

    move-object v8, p4

    move-object v9, p3

    invoke-virtual/range {v4 .. v9}, Lcom/mimax/ai/engine/Vsrc$Ext;->writeTo(Ljava/io/RandomAccessFile;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V

    .line 157
    iget-wide v3, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 158
    const/4 v1, 0x1

    .line 159
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v2    # "raf":Ljava/io/RandomAccessFile;
    if-nez v1, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 160
    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    .line 161
    iget-wide v2, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    return-wide v2

    .line 160
    :cond_2
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u062d\u062c\u0645 \u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0627\u0644\u0646\u0627\u062a\u062c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 154
    .restart local v2    # "raf":Ljava/io/RandomAccessFile;
    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "ok":Z
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "p":Lcom/mimax/ai/engine/Lp$Part;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "pr":Lcom/mimax/ai/engine/Io$Progress;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_0
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 159
    .end local v2    # "raf":Ljava/io/RandomAccessFile;
    .restart local v0    # "dir":Ljava/io/File;
    .restart local v1    # "ok":Z
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "p":Lcom/mimax/ai/engine/Lp$Part;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "pr":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_2
    move-exception v2

    if-nez v1, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    :cond_3
    throw v2
.end method

.method public static hasGeometry(Lcom/mimax/ai/engine/Vsrc;)Z
    .locals 5
    .param p0, "s"    # Lcom/mimax/ai/engine/Vsrc;

    .line 43
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x1004

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    const-wide/16 v1, 0x1000

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v2, v3}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const v2, 0x616c4467

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    return v0
.end method

.method static synthetic lambda$repack$0(Lcom/mimax/ai/engine/Io$Progress;JJJJ)V
    .locals 2
    .param p0, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p1, "base"    # J
    .param p3, "tot"    # J
    .param p5, "d"    # J
    .param p7, "t"    # J

    .line 260
    if-eqz p0, :cond_0

    add-long v0, p1, p5

    invoke-interface {p0, v0, v1, p3, p4}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    :cond_0
    return-void
.end method

.method public static newSize(Lcom/mimax/ai/engine/Lp$Meta;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;)J
    .locals 4
    .param p0, "m"    # Lcom/mimax/ai/engine/Lp$Meta;
    .param p1, "p"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p2, "repl"    # Ljava/io/File;

    .line 167
    if-nez p2, :cond_0

    iget-wide v0, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    iget v2, p0, Lcom/mimax/ai/engine/Lp$Meta;->logicalBlockSize:I

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lcom/mimax/ai/engine/Lp;->align(JJ)J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public static open(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;)Lcom/mimax/ai/engine/Vsrc$Ext;
    .locals 4
    .param p0, "dev"    # Lcom/mimax/ai/engine/Vsrc;
    .param p1, "p"    # Lcom/mimax/ai/engine/Lp$Part;

    .line 147
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$Ext;

    iget-object v1, p1, Lcom/mimax/ai/engine/Lp$Part;->segs:Ljava/util/List;

    iget-wide v2, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/mimax/ai/engine/Vsrc$Ext;-><init>(Lcom/mimax/ai/engine/Vsrc;Ljava/util/List;J)V

    return-object v0
.end method

.method public static read(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Lp$Meta;
    .locals 24
    .param p0, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    move-object/from16 v1, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v2

    .line 58
    .local v2, "size":J
    const-wide/16 v4, 0x3200

    cmp-long v0, v2, v4

    const/4 v4, 0x1

    if-ltz v0, :cond_b

    .line 59
    const/4 v0, 0x0

    .line 60
    .local v0, "geo":Ljava/nio/ByteBuffer;
    const/4 v5, 0x0

    .line 61
    .local v5, "geoBytes":[B
    const/4 v6, 0x0

    .line 62
    .local v6, "geoErr":Ljava/lang/String;
    const/4 v7, 0x2

    new-array v8, v7, [J

    fill-array-data v8, :array_0

    const/4 v9, 0x0

    move-object v10, v6

    move v11, v9

    move-object v6, v0

    .end local v0    # "geo":Ljava/nio/ByteBuffer;
    .local v6, "geo":Ljava/nio/ByteBuffer;
    .local v10, "geoErr":Ljava/lang/String;
    :goto_0
    const/16 v12, 0x1000

    if-ge v11, v7, :cond_4

    aget-wide v13, v8, v11

    .line 64
    .local v13, "off":J
    const/16 v0, 0x34

    :try_start_0
    invoke-virtual {v1, v13, v14, v0}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v15

    .line 65
    .local v15, "g":Ljava/nio/ByteBuffer;
    invoke-virtual {v15, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    const v9, 0x616c4467

    if-eq v7, v9, :cond_0

    const-string v0, "\u062a\u0648\u0642\u064a\u0639 Geometry \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    move-object v10, v0

    .end local v10    # "geoErr":Ljava/lang/String;
    .local v0, "geoErr":Ljava/lang/String;
    goto :goto_2

    .line 66
    .end local v0    # "geoErr":Ljava/lang/String;
    .restart local v10    # "geoErr":Ljava/lang/String;
    :cond_0
    const/4 v7, 0x4

    invoke-virtual {v15, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    .line 67
    .local v7, "ssz":I
    if-lt v7, v0, :cond_3

    if-le v7, v12, :cond_1

    goto :goto_1

    .line 68
    :cond_1
    invoke-virtual {v1, v13, v14, v7}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v0

    const/16 v9, 0x8

    invoke-static {v0, v9}, Lcom/mimax/ai/engine/Lp;->checksumOk([BI)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\u0645\u062c\u0645\u0648\u0639 \u0627\u0644\u062a\u062d\u0642\u0642 \u0644\u0640 Geometry \u063a\u064a\u0631 \u0635\u062d\u064a\u062d"

    move-object v10, v0

    .end local v10    # "geoErr":Ljava/lang/String;
    .restart local v0    # "geoErr":Ljava/lang/String;
    goto :goto_2

    .line 69
    .end local v0    # "geoErr":Ljava/lang/String;
    .restart local v10    # "geoErr":Ljava/lang/String;
    :cond_2
    move-object v6, v15

    .line 70
    invoke-virtual {v1, v13, v14, v12}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v0

    move-object v5, v0

    .line 71
    goto :goto_3

    .line 67
    :cond_3
    :goto_1
    const-string v0, "\u062d\u062c\u0645 Geometry \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"
    :try_end_0
    .catch Lcom/mimax/ai/engine/Io$Corrupt; {:try_start_0 .. :try_end_0} :catch_0

    move-object v10, v0

    .end local v10    # "geoErr":Ljava/lang/String;
    .restart local v0    # "geoErr":Ljava/lang/String;
    goto :goto_2

    .line 72
    .end local v0    # "geoErr":Ljava/lang/String;
    .end local v7    # "ssz":I
    .end local v15    # "g":Ljava/nio/ByteBuffer;
    .restart local v10    # "geoErr":Ljava/lang/String;
    :catch_0
    move-exception v0

    .local v0, "e":Lcom/mimax/ai/engine/Io$Corrupt;
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Io$Corrupt;->getMessage()Ljava/lang/String;

    move-result-object v7

    move-object v10, v7

    .line 62
    .end local v0    # "e":Lcom/mimax/ai/engine/Io$Corrupt;
    .end local v13    # "off":J
    :goto_2
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x2

    const/4 v9, 0x0

    goto :goto_0

    .line 74
    :cond_4
    :goto_3
    if-eqz v6, :cond_a

    .line 75
    const/16 v0, 0x28

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v7, v0

    const-wide v13, 0xffffffffL

    and-long/2addr v7, v13

    .line 76
    .local v7, "maxSize":J
    const/16 v0, 0x2c

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    .local v9, "slots":I
    const/16 v0, 0x30

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    .line 77
    .local v11, "lbs":I
    const-wide/16 v13, 0x200

    cmp-long v0, v7, v13

    if-ltz v0, :cond_9

    rem-long v13, v7, v13

    const-wide/16 v15, 0x0

    cmp-long v0, v13, v15

    if-nez v0, :cond_9

    if-lt v9, v4, :cond_9

    const/16 v0, 0x10

    if-gt v9, v0, :cond_9

    .line 78
    const-wide/16 v13, 0x3000

    move-object/from16 v16, v5

    .end local v5    # "geoBytes":[B
    .local v13, "primary":J
    .local v16, "geoBytes":[B
    int-to-long v4, v9

    mul-long/2addr v4, v7

    sub-long v4, v2, v4

    .line 79
    .local v4, "backup":J
    const/16 v17, 0x0

    .line 80
    .local v17, "m":Lcom/mimax/ai/engine/Lp$Meta;
    const/16 v18, 0x0

    .line 81
    .local v18, "primErr":Ljava/lang/String;
    :try_start_1
    invoke-static {v1, v13, v14, v7, v8}, Lcom/mimax/ai/engine/Lp;->readMeta(Lcom/mimax/ai/engine/Vsrc;JJ)Lcom/mimax/ai/engine/Lp$Meta;

    move-result-object v0
    :try_end_1
    .catch Lcom/mimax/ai/engine/Io$Unsupported; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v17, v0

    move-object/from16 v12, v18

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v12, v18

    .line 82
    .end local v0    # "e":Ljava/io/IOException;
    .end local v18    # "primErr":Ljava/lang/String;
    .local v12, "primErr":Ljava/lang/String;
    :goto_4
    if-nez v17, :cond_6

    .line 83
    :try_start_2
    invoke-static {v1, v4, v5, v7, v8}, Lcom/mimax/ai/engine/Lp;->readMeta(Lcom/mimax/ai/engine/Vsrc;JJ)Lcom/mimax/ai/engine/Lp$Meta;

    move-result-object v0
    :try_end_2
    .catch Lcom/mimax/ai/engine/Io$Unsupported; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4

    move-object/from16 v17, v0

    move-object/from16 v15, v17

    const/4 v1, 0x1

    .end local v17    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .local v15, "m":Lcom/mimax/ai/engine/Lp$Meta;
    :try_start_3
    iput-boolean v1, v15, Lcom/mimax/ai/engine/Lp$Meta;->usedBackup:Z
    :try_end_3
    .catch Lcom/mimax/ai/engine/Io$Unsupported; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    move-object v1, v15

    .line 85
    .end local v15    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .local v1, "m":Lcom/mimax/ai/engine/Lp$Meta;
    move-wide/from16 v20, v4

    goto :goto_8

    .end local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v15    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    :catch_2
    move-exception v0

    move-object v1, v15

    move-object/from16 v17, v1

    .end local v15    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    goto :goto_5

    .line 84
    .end local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v15    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    :catch_3
    move-exception v0

    move-object v1, v15

    move-object/from16 v17, v1

    move-wide/from16 v20, v4

    .end local v15    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    goto :goto_7

    .line 85
    .end local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v17    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    :catch_4
    move-exception v0

    .restart local v0    # "e":Ljava/io/IOException;
    :goto_5
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v20, v4

    .end local v4    # "backup":J
    .local v20, "backup":J
    const-string v4, "LP Metadata \u062a\u0627\u0644\u0641\u0629. \u0627\u0644\u0623\u0633\u0627\u0633\u064a\u0629: "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2014 \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    instance-of v5, v0, Lcom/mimax/ai/engine/Io$Corrupt;

    if-eqz v5, :cond_5

    move-object v5, v0

    check-cast v5, Lcom/mimax/ai/engine/Io$Corrupt;

    iget-boolean v5, v5, Lcom/mimax/ai/engine/Io$Corrupt;->truncated:Z

    if-eqz v5, :cond_5

    const/4 v5, 0x1

    goto :goto_6

    :cond_5
    const/4 v5, 0x0

    :goto_6
    invoke-direct {v1, v4, v5}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v1

    .line 84
    .end local v0    # "e":Ljava/io/IOException;
    .end local v20    # "backup":J
    .restart local v4    # "backup":J
    :catch_5
    move-exception v0

    move-wide/from16 v20, v4

    .end local v4    # "backup":J
    .local v0, "e":Lcom/mimax/ai/engine/Io$Unsupported;
    .restart local v20    # "backup":J
    :goto_7
    throw v0

    .line 82
    .end local v0    # "e":Lcom/mimax/ai/engine/Io$Unsupported;
    .end local v20    # "backup":J
    .restart local v4    # "backup":J
    :cond_6
    move-wide/from16 v20, v4

    .end local v4    # "backup":J
    .restart local v20    # "backup":J
    move-object/from16 v1, v17

    .line 87
    .end local v17    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    :goto_8
    iput v9, v1, Lcom/mimax/ai/engine/Lp$Meta;->slotCount:I

    iput-wide v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    iput-wide v2, v1, Lcom/mimax/ai/engine/Lp$Meta;->deviceSize:J

    if-gtz v11, :cond_7

    const/16 v0, 0x1000

    goto :goto_9

    :cond_7
    move v0, v11

    :goto_9
    iput v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->logicalBlockSize:I

    move-object/from16 v5, v16

    .end local v16    # "geoBytes":[B
    .restart local v5    # "geoBytes":[B
    iput-object v5, v1, Lcom/mimax/ai/engine/Lp$Meta;->geometry:[B

    .line 88
    nop

    .end local v5    # "geoBytes":[B
    .restart local v16    # "geoBytes":[B
    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->blockDeviceSize:J

    cmp-long v0, v4, v2

    if-gtz v0, :cond_8

    .line 90
    return-object v1

    .line 89
    :cond_8
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0627\u0644\u0645\u0644\u0641 ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0628\u0627\u064a\u062a) \u0623\u0642\u0635\u0631 \u0645\u0646 \u062d\u062c\u0645 super \u0627\u0644\u0645\u0639\u0644\u0646 \u0641\u064a Metadata ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-wide/from16 v22, v2

    .end local v2    # "size":J
    .local v22, "size":J
    iget-wide v2, v1, Lcom/mimax/ai/engine/Lp$Meta;->blockDeviceSize:J

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0628\u0627\u064a\u062a) \u2014 \u0627\u0644\u0635\u0648\u0631\u0629 \u0645\u0628\u062a\u0648\u0631\u0629"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 81
    .end local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v12    # "primErr":Ljava/lang/String;
    .end local v20    # "backup":J
    .end local v22    # "size":J
    .restart local v2    # "size":J
    .restart local v4    # "backup":J
    .restart local v17    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v18    # "primErr":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-wide/from16 v22, v2

    move-wide/from16 v20, v4

    move-object v1, v0

    .end local v2    # "size":J
    .end local v4    # "backup":J
    .restart local v20    # "backup":J
    .restart local v22    # "size":J
    move-object v0, v1

    .restart local v0    # "e":Lcom/mimax/ai/engine/Io$Unsupported;
    throw v0

    .line 77
    .end local v0    # "e":Lcom/mimax/ai/engine/Io$Unsupported;
    .end local v13    # "primary":J
    .end local v16    # "geoBytes":[B
    .end local v17    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v18    # "primErr":Ljava/lang/String;
    .end local v20    # "backup":J
    .end local v22    # "size":J
    .restart local v2    # "size":J
    .restart local v5    # "geoBytes":[B
    :cond_9
    move-wide/from16 v22, v2

    move-object/from16 v16, v5

    .end local v2    # "size":J
    .end local v5    # "geoBytes":[B
    .restart local v16    # "geoBytes":[B
    .restart local v22    # "size":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0642\u064a\u0645 Geometry \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a\u0629 (max="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", slots="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    .end local v7    # "maxSize":J
    .end local v9    # "slots":I
    .end local v11    # "lbs":I
    .end local v16    # "geoBytes":[B
    .end local v22    # "size":J
    .restart local v2    # "size":J
    .restart local v5    # "geoBytes":[B
    :cond_a
    move-wide/from16 v22, v2

    .end local v2    # "size":J
    .restart local v22    # "size":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0628\u064a\u0627\u0646\u0627\u062a LP Geometry \u062a\u0627\u0644\u0641\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    .end local v5    # "geoBytes":[B
    .end local v6    # "geo":Ljava/nio/ByteBuffer;
    .end local v10    # "geoErr":Ljava/lang/String;
    .end local v22    # "size":J
    .restart local v2    # "size":J
    :cond_b
    move-wide/from16 v22, v2

    .end local v2    # "size":J
    .restart local v22    # "size":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0627\u0644\u0645\u0644\u0641 \u0623\u0635\u063a\u0631 \u0645\u0646 \u0623\u0646 \u064a\u062d\u062a\u0648\u064a \u0628\u064a\u0627\u0646\u0627\u062a LP Metadata"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    :array_0
    .array-data 8
        0x1000
        0x2000
    .end array-data
.end method

.method static readMeta(Lcom/mimax/ai/engine/Vsrc;JJ)Lcom/mimax/ai/engine/Lp$Meta;
    .locals 49
    .param p0, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .param p1, "off"    # J
    .param p3, "maxSize"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :cond_13

    const-wide/16 v7, 0x80

    add-long v9, v1, v7

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v11

    cmp-long v5, v9, v11

    if-gtz v5, :cond_13

    .line 95
    const/16 v5, 0x80

    invoke-virtual {v0, v1, v2, v5}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 96
    .local v5, "h":Ljava/nio/ByteBuffer;
    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    const v10, 0x414c5067

    if-ne v9, v10, :cond_12

    .line 97
    const/4 v9, 0x4

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    const v10, 0xffff

    and-int/2addr v9, v10

    .local v9, "major":I
    const/4 v11, 0x6

    invoke-virtual {v5, v11}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v11

    and-int/2addr v10, v11

    .line 98
    .local v10, "minor":I
    const/16 v11, 0xa

    if-ne v9, v11, :cond_11

    .line 99
    const/16 v11, 0x8

    invoke-virtual {v5, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    const-wide v13, 0xffffffffL

    and-long/2addr v11, v13

    .local v11, "hs":J
    const/16 v15, 0x2c

    invoke-virtual {v5, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    int-to-long v3, v15

    and-long/2addr v3, v13

    .line 100
    .local v3, "ts":J
    cmp-long v7, v11, v7

    if-ltz v7, :cond_10

    const-wide/16 v7, 0x1000

    cmp-long v7, v11, v7

    if-gtz v7, :cond_10

    cmp-long v7, v3, p3

    if-gtz v7, :cond_10

    .line 101
    long-to-int v7, v11

    invoke-virtual {v0, v1, v2, v7}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v7

    .line 102
    .local v7, "hdr":[B
    const/16 v8, 0xc

    invoke-static {v7, v8}, Lcom/mimax/ai/engine/Lp;->checksumOk([BI)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 103
    add-long v13, v1, v11

    long-to-int v8, v3

    invoke-virtual {v0, v13, v14, v8}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v8

    .line 104
    .local v8, "tables":[B
    const/16 v13, 0x30

    const/16 v14, 0x50

    invoke-static {v7, v13, v14}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    invoke-static {v8}, Lcom/mimax/ai/engine/Lp;->sha256([B)[B

    move-result-object v15

    invoke-static {v13, v15}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v13

    if-eqz v13, :cond_e

    .line 105
    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v13

    sget-object v15, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v15}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v13

    .local v13, "H":Ljava/nio/ByteBuffer;
    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v15

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v15, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 106
    .local v6, "T":Ljava/nio/ByteBuffer;
    new-instance v15, Lcom/mimax/ai/engine/Lp$Meta;

    invoke-direct {v15}, Lcom/mimax/ai/engine/Lp$Meta;-><init>()V

    .line 107
    .local v15, "m":Lcom/mimax/ai/engine/Lp$Meta;
    iput-object v7, v15, Lcom/mimax/ai/engine/Lp$Meta;->header:[B

    iput-object v8, v15, Lcom/mimax/ai/engine/Lp$Meta;->tables:[B

    iput v9, v15, Lcom/mimax/ai/engine/Lp$Meta;->major:I

    iput v10, v15, Lcom/mimax/ai/engine/Lp$Meta;->minor:I

    .line 108
    invoke-virtual {v13, v14}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v14

    move-wide/from16 v20, v11

    .end local v11    # "hs":J
    .local v20, "hs":J
    int-to-long v11, v14

    const-wide v18, 0xffffffffL

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->po:J

    const/16 v11, 0x54

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->pn:J

    const/16 v11, 0x58

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    .line 109
    const/16 v11, 0x5c

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->eo:J

    const/16 v11, 0x60

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->en:J

    const/16 v11, 0x64

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    .line 110
    const/16 v11, 0x68

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->go:J

    const/16 v11, 0x6c

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->gn:J

    const/16 v11, 0x70

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->ge:J

    .line 111
    const/16 v11, 0x74

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->bo:J

    const/16 v11, 0x78

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->bn:J

    const/16 v11, 0x7c

    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    int-to-long v11, v11

    and-long v11, v11, v18

    iput-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->be:J

    .line 112
    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    const-wide/16 v22, 0x34

    cmp-long v11, v11, v22

    if-ltz v11, :cond_d

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    const-wide/16 v22, 0x18

    cmp-long v11, v11, v22

    if-ltz v11, :cond_d

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->gn:J

    const-wide/16 v16, 0x0

    cmp-long v11, v11, v16

    if-lez v11, :cond_1

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->ge:J

    const-wide/16 v22, 0x30

    cmp-long v11, v11, v22

    if-ltz v11, :cond_0

    goto :goto_0

    :cond_0
    move-wide/from16 v24, v3

    move-object/from16 v28, v5

    move-object/from16 v35, v6

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    move-object/from16 v16, v13

    goto/16 :goto_5

    :cond_1
    :goto_0
    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->bn:J

    const-wide/16 v16, 0x0

    cmp-long v11, v11, v16

    if-lez v11, :cond_2

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->be:J

    const-wide/16 v16, 0x40

    cmp-long v11, v11, v16

    if-ltz v11, :cond_0

    .line 113
    :cond_2
    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->po:J

    move-object/from16 v16, v13

    .end local v13    # "H":Ljava/nio/ByteBuffer;
    .local v16, "H":Ljava/nio/ByteBuffer;
    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->pn:J

    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    mul-long/2addr v13, v0

    add-long/2addr v11, v13

    cmp-long v0, v11, v3

    if-gtz v0, :cond_c

    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->eo:J

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->en:J

    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    mul-long/2addr v11, v13

    add-long/2addr v0, v11

    cmp-long v0, v0, v3

    if-gtz v0, :cond_c

    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->go:J

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->gn:J

    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->ge:J

    mul-long/2addr v11, v13

    add-long/2addr v0, v11

    cmp-long v0, v0, v3

    if-gtz v0, :cond_c

    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->bo:J

    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->bn:J

    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->be:J

    mul-long/2addr v11, v13

    add-long/2addr v0, v11

    cmp-long v0, v0, v3

    if-gtz v0, :cond_c

    .line 114
    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->bn:J

    const-wide/16 v11, 0x1

    cmp-long v0, v0, v11

    if-ltz v0, :cond_3

    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->bo:J

    long-to-int v0, v0

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->firstLogicalSector:J

    iget-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->bo:J

    long-to-int v0, v0

    add-int/lit8 v0, v0, 0x10

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v15, Lcom/mimax/ai/engine/Lp$Meta;->blockDeviceSize:J

    .line 115
    :cond_3
    const-wide/16 v0, 0x0

    .local v0, "i":J
    :goto_1
    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->gn:J

    cmp-long v2, v0, v13

    if-gez v2, :cond_4

    .line 116
    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->go:J

    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->ge:J

    mul-long/2addr v13, v0

    add-long/2addr v11, v13

    long-to-int v11, v11

    .line 117
    .local v11, "o":I
    new-instance v12, Lcom/mimax/ai/engine/Lp$Group;

    invoke-direct {v12}, Lcom/mimax/ai/engine/Lp$Group;-><init>()V

    .line 118
    .local v12, "g":Lcom/mimax/ai/engine/Lp$Group;
    const/16 v2, 0x24

    invoke-static {v8, v11, v2}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v12, Lcom/mimax/ai/engine/Lp$Group;->name:Ljava/lang/String;

    add-int/lit8 v2, v11, 0x28

    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v13

    iput-wide v13, v12, Lcom/mimax/ai/engine/Lp$Group;->maxSize:J

    .line 119
    iget-object v2, v15, Lcom/mimax/ai/engine/Lp$Meta;->groups:Ljava/util/List;

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    .end local v11    # "o":I
    .end local v12    # "g":Lcom/mimax/ai/engine/Lp$Group;
    const-wide/16 v11, 0x1

    add-long/2addr v0, v11

    goto :goto_1

    .line 121
    .end local v0    # "i":J
    :cond_4
    const-wide/16 v0, 0x0

    .restart local v0    # "i":J
    :goto_2
    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->pn:J

    cmp-long v11, v0, v11

    if-gez v11, :cond_b

    .line 122
    iget-wide v11, v15, Lcom/mimax/ai/engine/Lp$Meta;->po:J

    iget-wide v13, v15, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    mul-long/2addr v13, v0

    add-long/2addr v11, v13

    long-to-int v11, v11

    .line 123
    .restart local v11    # "o":I
    new-instance v12, Lcom/mimax/ai/engine/Lp$Part;

    invoke-direct {v12}, Lcom/mimax/ai/engine/Lp$Part;-><init>()V

    .line 124
    .local v12, "p":Lcom/mimax/ai/engine/Lp$Part;
    const/16 v2, 0x24

    invoke-static {v8, v11, v2}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    add-int/lit8 v13, v11, 0x24

    invoke-virtual {v6, v13}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    iput v13, v12, Lcom/mimax/ai/engine/Lp$Part;->attrs:I

    add-int/lit8 v13, v11, 0x30

    invoke-virtual {v6, v13}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    iput v13, v12, Lcom/mimax/ai/engine/Lp$Part;->group:I

    .line 125
    add-int/lit8 v13, v11, 0x28

    invoke-virtual {v6, v13}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    int-to-long v13, v13

    const-wide v17, 0xffffffffL

    and-long v13, v13, v17

    .local v13, "first":J
    add-int/lit8 v2, v11, 0x2c

    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    move-wide/from16 v24, v3

    .end local v3    # "ts":J
    .local v24, "ts":J
    int-to-long v2, v2

    and-long v2, v2, v17

    .line 126
    .local v2, "num":J
    add-long v26, v13, v2

    move-object/from16 v28, v5

    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .local v28, "h":Ljava/nio/ByteBuffer;
    iget-wide v4, v15, Lcom/mimax/ai/engine/Lp$Meta;->en:J

    cmp-long v4, v26, v4

    if-gtz v4, :cond_a

    .line 127
    const-wide/16 v4, 0x0

    .line 128
    .local v4, "v":J
    const-wide/16 v26, 0x0

    .local v26, "j":J
    :goto_3
    cmp-long v29, v26, v2

    if-gez v29, :cond_9

    .line 129
    move-wide/from16 v36, v2

    .end local v2    # "num":J
    .local v36, "num":J
    iget-wide v2, v15, Lcom/mimax/ai/engine/Lp$Meta;->eo:J

    add-long v29, v13, v26

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    .end local v7    # "hdr":[B
    .end local v8    # "tables":[B
    .local v38, "hdr":[B
    .local v39, "tables":[B
    iget-wide v7, v15, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    mul-long v29, v29, v7

    add-long v2, v2, v29

    long-to-int v2, v2

    .line 130
    .local v2, "x":I
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v7

    .local v7, "sectors":J
    add-int/lit8 v3, v2, 0xc

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v40

    .local v40, "target":J
    const-wide/16 v29, 0x200

    mul-long v42, v7, v29

    .line 131
    .local v42, "len":J
    add-int/lit8 v3, v2, 0x8

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    .local v3, "type":I
    move-wide/from16 v44, v7

    .end local v7    # "sectors":J
    .local v44, "sectors":J
    add-int/lit8 v7, v2, 0x14

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    .line 132
    .local v7, "srcDev":I
    if-nez v3, :cond_7

    .line 133
    if-nez v7, :cond_6

    .line 134
    mul-long v46, v40, v29

    .line 135
    .local v46, "src":J
    add-long v29, v46, v42

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v31

    cmp-long v8, v29, v31

    if-gtz v8, :cond_5

    .line 136
    iget-object v8, v12, Lcom/mimax/ai/engine/Lp$Part;->segs:Ljava/util/List;

    move/from16 v48, v2

    .end local v2    # "x":I
    .local v48, "x":I
    new-instance v2, Lcom/mimax/ai/engine/Vsrc$Seg;

    move-object/from16 v29, v2

    move-wide/from16 v30, v4

    move-wide/from16 v32, v42

    move-wide/from16 v34, v46

    invoke-direct/range {v29 .. v35}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJJ)V

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    .end local v46    # "src":J
    move-object/from16 v35, v6

    goto :goto_4

    .line 135
    .end local v48    # "x":I
    .restart local v2    # "x":I
    .restart local v46    # "src":J
    :cond_5
    move/from16 v48, v2

    .end local v2    # "x":I
    .restart local v48    # "x":I
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v35, v6

    .end local v6    # "T":Ljava/nio/ByteBuffer;
    .local v35, "T":Ljava/nio/ByteBuffer;
    const-string v6, "\u0627\u0645\u062a\u062f\u0627\u062f \u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v12, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " \u064a\u062a\u062c\u0627\u0648\u0632 \u0646\u0647\u0627\u064a\u0629 \u0627\u0644\u0645\u0644\u0641 \u2014 \u0627\u0644\u0635\u0648\u0631\u0629 \u0645\u0628\u062a\u0648\u0631\u0629"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x1

    invoke-direct {v2, v6, v8}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v2

    .line 133
    .end local v35    # "T":Ljava/nio/ByteBuffer;
    .end local v46    # "src":J
    .end local v48    # "x":I
    .restart local v2    # "x":I
    .restart local v6    # "T":Ljava/nio/ByteBuffer;
    :cond_6
    move/from16 v48, v2

    move-object/from16 v35, v6

    .end local v2    # "x":I
    .end local v6    # "T":Ljava/nio/ByteBuffer;
    .restart local v35    # "T":Ljava/nio/ByteBuffer;
    .restart local v48    # "x":I
    new-instance v2, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v12, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " \u064a\u0633\u062a\u062e\u062f\u0645 \u062c\u0647\u0627\u0632 \u0643\u062a\u0644 \u0625\u0636\u0627\u0641\u064a\u0627\u064b (super \u0645\u0648\u0632\u0639 \u0639\u0644\u0649 \u0639\u062f\u0629 \u0623\u062c\u0647\u0632\u0629) \u2014 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v2

    .line 137
    .end local v35    # "T":Ljava/nio/ByteBuffer;
    .end local v48    # "x":I
    .restart local v2    # "x":I
    .restart local v6    # "T":Ljava/nio/ByteBuffer;
    :cond_7
    move/from16 v48, v2

    move-object/from16 v35, v6

    .end local v2    # "x":I
    .end local v6    # "T":Ljava/nio/ByteBuffer;
    .restart local v35    # "T":Ljava/nio/ByteBuffer;
    .restart local v48    # "x":I
    const/4 v2, 0x1

    if-ne v3, v2, :cond_8

    iget-object v2, v12, Lcom/mimax/ai/engine/Lp$Part;->segs:Ljava/util/List;

    new-instance v6, Lcom/mimax/ai/engine/Vsrc$Seg;

    const/16 v34, 0x0

    move-object/from16 v29, v6

    move-wide/from16 v30, v4

    move-wide/from16 v32, v42

    invoke-direct/range {v29 .. v34}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJI)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    :goto_4
    add-long v4, v4, v42

    .line 128
    .end local v3    # "type":I
    .end local v7    # "srcDev":I
    .end local v40    # "target":J
    .end local v42    # "len":J
    .end local v44    # "sectors":J
    .end local v48    # "x":I
    const-wide/16 v2, 0x1

    add-long v26, v26, v2

    move-object/from16 v6, v35

    move-wide/from16 v2, v36

    move-object/from16 v7, v38

    move-object/from16 v8, v39

    goto/16 :goto_3

    .line 138
    .restart local v3    # "type":I
    .restart local v7    # "srcDev":I
    .restart local v40    # "target":J
    .restart local v42    # "len":J
    .restart local v44    # "sectors":J
    .restart local v48    # "x":I
    :cond_8
    new-instance v2, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0646\u0648\u0639 \u0627\u0645\u062a\u062f\u0627\u062f \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641 ("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ") \u0641\u064a \u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v12, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v2

    .line 128
    .end local v3    # "type":I
    .end local v35    # "T":Ljava/nio/ByteBuffer;
    .end local v36    # "num":J
    .end local v38    # "hdr":[B
    .end local v39    # "tables":[B
    .end local v40    # "target":J
    .end local v42    # "len":J
    .end local v44    # "sectors":J
    .end local v48    # "x":I
    .local v2, "num":J
    .restart local v6    # "T":Ljava/nio/ByteBuffer;
    .local v7, "hdr":[B
    .restart local v8    # "tables":[B
    :cond_9
    move-wide/from16 v36, v2

    move-object/from16 v35, v6

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    .line 141
    .end local v2    # "num":J
    .end local v6    # "T":Ljava/nio/ByteBuffer;
    .end local v7    # "hdr":[B
    .end local v8    # "tables":[B
    .end local v26    # "j":J
    .restart local v35    # "T":Ljava/nio/ByteBuffer;
    .restart local v36    # "num":J
    .restart local v38    # "hdr":[B
    .restart local v39    # "tables":[B
    iput-wide v4, v12, Lcom/mimax/ai/engine/Lp$Part;->size:J

    .line 142
    iget-object v2, v15, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    .end local v4    # "v":J
    .end local v11    # "o":I
    .end local v12    # "p":Lcom/mimax/ai/engine/Lp$Part;
    .end local v13    # "first":J
    .end local v36    # "num":J
    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    move-wide/from16 v3, v24

    move-object/from16 v5, v28

    goto/16 :goto_2

    .line 126
    .end local v35    # "T":Ljava/nio/ByteBuffer;
    .end local v38    # "hdr":[B
    .end local v39    # "tables":[B
    .restart local v2    # "num":J
    .restart local v6    # "T":Ljava/nio/ByteBuffer;
    .restart local v7    # "hdr":[B
    .restart local v8    # "tables":[B
    .restart local v11    # "o":I
    .restart local v12    # "p":Lcom/mimax/ai/engine/Lp$Part;
    .restart local v13    # "first":J
    :cond_a
    move-wide/from16 v36, v2

    .end local v2    # "num":J
    .restart local v36    # "num":J
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0641\u0647\u0631\u0633 \u0627\u0645\u062a\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v12, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u062e\u0627\u0631\u062c \u0627\u0644\u062c\u062f\u0648\u0644"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2

    .line 144
    .end local v0    # "i":J
    .end local v11    # "o":I
    .end local v12    # "p":Lcom/mimax/ai/engine/Lp$Part;
    .end local v13    # "first":J
    .end local v24    # "ts":J
    .end local v28    # "h":Ljava/nio/ByteBuffer;
    .end local v36    # "num":J
    .local v3, "ts":J
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    :cond_b
    return-object v15

    .line 113
    :cond_c
    move-wide/from16 v24, v3

    move-object/from16 v28, v5

    move-object/from16 v35, v6

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    .end local v3    # "ts":J
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v6    # "T":Ljava/nio/ByteBuffer;
    .end local v7    # "hdr":[B
    .end local v8    # "tables":[B
    .restart local v24    # "ts":J
    .restart local v28    # "h":Ljava/nio/ByteBuffer;
    .restart local v35    # "T":Ljava/nio/ByteBuffer;
    .restart local v38    # "hdr":[B
    .restart local v39    # "tables":[B
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u062c\u062f\u0627\u0648\u0644 Metadata \u062a\u062a\u062c\u0627\u0648\u0632 \u062d\u062c\u0645\u0647\u0627"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    .end local v16    # "H":Ljava/nio/ByteBuffer;
    .end local v24    # "ts":J
    .end local v28    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "T":Ljava/nio/ByteBuffer;
    .end local v38    # "hdr":[B
    .end local v39    # "tables":[B
    .restart local v3    # "ts":J
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v6    # "T":Ljava/nio/ByteBuffer;
    .restart local v7    # "hdr":[B
    .restart local v8    # "tables":[B
    .local v13, "H":Ljava/nio/ByteBuffer;
    :cond_d
    move-wide/from16 v24, v3

    move-object/from16 v28, v5

    move-object/from16 v35, v6

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    move-object/from16 v16, v13

    .end local v3    # "ts":J
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v6    # "T":Ljava/nio/ByteBuffer;
    .end local v7    # "hdr":[B
    .end local v8    # "tables":[B
    .end local v13    # "H":Ljava/nio/ByteBuffer;
    .restart local v16    # "H":Ljava/nio/ByteBuffer;
    .restart local v24    # "ts":J
    .restart local v28    # "h":Ljava/nio/ByteBuffer;
    .restart local v35    # "T":Ljava/nio/ByteBuffer;
    .restart local v38    # "hdr":[B
    .restart local v39    # "tables":[B
    :goto_5
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0623\u062d\u062c\u0627\u0645 \u0645\u062f\u062e\u0644\u0627\u062a \u0627\u0644\u062c\u062f\u0627\u0648\u0644 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    .end local v15    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v16    # "H":Ljava/nio/ByteBuffer;
    .end local v20    # "hs":J
    .end local v24    # "ts":J
    .end local v28    # "h":Ljava/nio/ByteBuffer;
    .end local v35    # "T":Ljava/nio/ByteBuffer;
    .end local v38    # "hdr":[B
    .end local v39    # "tables":[B
    .restart local v3    # "ts":J
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    .restart local v7    # "hdr":[B
    .restart local v8    # "tables":[B
    .local v11, "hs":J
    :cond_e
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0645\u062c\u0645\u0648\u0639 \u0627\u0644\u062a\u062d\u0642\u0642 \u0644\u062c\u062f\u0627\u0648\u0644 Metadata \u063a\u064a\u0631 \u0635\u062d\u064a\u062d"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    .end local v8    # "tables":[B
    :cond_f
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0645\u062c\u0645\u0648\u0639 \u0627\u0644\u062a\u062d\u0642\u0642 \u0644\u062a\u0631\u0648\u064a\u0633\u0629 Metadata \u063a\u064a\u0631 \u0635\u062d\u064a\u062d"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 100
    .end local v7    # "hdr":[B
    :cond_10
    move-wide/from16 v24, v3

    move-object/from16 v28, v5

    move-wide/from16 v20, v11

    .end local v3    # "ts":J
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    .end local v11    # "hs":J
    .restart local v20    # "hs":J
    .restart local v24    # "ts":J
    .restart local v28    # "h":Ljava/nio/ByteBuffer;
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0623\u062d\u062c\u0627\u0645 \u062a\u0631\u0648\u064a\u0633\u0629 Metadata \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 98
    .end local v20    # "hs":J
    .end local v24    # "ts":J
    .end local v28    # "h":Ljava/nio/ByteBuffer;
    .restart local v5    # "h":Ljava/nio/ByteBuffer;
    :cond_11
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0625\u0635\u062f\u0627\u0631 LP Metadata \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    .end local v9    # "major":I
    .end local v10    # "minor":I
    :cond_12
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0648\u0642\u064a\u0639 LP Metadata \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    .end local v5    # "h":Ljava/nio/ByteBuffer;
    :cond_13
    move-wide v2, v1

    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u0645\u0648\u0636\u0639 Metadata \u062e\u0627\u0631\u062c \u0627\u0644\u0645\u0644\u0641"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0
.end method

.method public static repack(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Meta;Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J
    .locals 54
    .param p0, "dev"    # Lcom/mimax/ai/engine/Vsrc;
    .param p1, "m"    # Lcom/mimax/ai/engine/Lp$Meta;
    .param p3, "out"    # Ljava/io/File;
    .param p4, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p5, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Vsrc;",
            "Lcom/mimax/ai/engine/Lp$Meta;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            "Lcom/mimax/ai/engine/Io$Progress;",
            "Lcom/mimax/ai/engine/Io$Cancel;",
            ")J"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    .local p2, "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v10, p4

    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 176
    .local v4, "k":Ljava/lang/String;
    const/4 v5, 0x0

    .line 177
    .local v5, "found":Z
    iget-object v6, v1, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mimax/ai/engine/Lp$Part;

    .local v7, "pt":Lcom/mimax/ai/engine/Lp$Part;
    iget-object v8, v7, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    .line 178
    .end local v7    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    :cond_1
    if-eqz v5, :cond_3

    .line 179
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 180
    .end local v4    # "k":Ljava/lang/String;
    .end local v5    # "found":Z
    goto :goto_0

    .line 179
    .restart local v4    # "k":Ljava/lang/String;
    .restart local v5    # "found":Z
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0645\u0644\u0641 \u0627\u0644\u0642\u0633\u0645 \u0627\u0644\u0628\u062f\u064a\u0644 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_3
    new-instance v0, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0627\u0644\u0642\u0633\u0645 \u00ab"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\u00bb \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f \u0641\u064a super \u0627\u0644\u0623\u0635\u0644\u064a"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 181
    .end local v4    # "k":Ljava/lang/String;
    .end local v5    # "found":Z
    :cond_4
    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    .line 182
    .local v11, "np":I
    iget v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->logicalBlockSize:I

    int-to-long v12, v0

    .line 183
    .local v12, "lbs":J
    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->firstLogicalSector:J

    const-wide/16 v14, 0x0

    cmp-long v0, v4, v14

    const-wide/32 v4, 0x100000

    const-wide/16 v6, 0x3000

    const-wide/16 v8, 0x200

    if-lez v0, :cond_5

    iget-wide v14, v1, Lcom/mimax/ai/engine/Lp$Meta;->firstLogicalSector:J

    mul-long/2addr v14, v8

    goto :goto_2

    :cond_5
    iget-wide v14, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    iget v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->slotCount:I

    int-to-long v8, v0

    mul-long/2addr v14, v8

    add-long/2addr v14, v6

    invoke-static {v14, v15, v4, v5}, Lcom/mimax/ai/engine/Lp;->align(JJ)J

    move-result-wide v14

    .line 184
    .local v14, "first":J
    :goto_2
    iget-wide v8, v1, Lcom/mimax/ai/engine/Lp$Meta;->deviceSize:J

    iget-wide v6, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    iget v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->slotCount:I

    int-to-long v4, v0

    mul-long/2addr v6, v4

    sub-long v23, v8, v6

    .line 185
    .local v23, "limit":J
    new-array v8, v11, [J

    .local v8, "size":[J
    new-array v9, v11, [J

    .line 186
    .local v9, "off":[J
    move-wide v4, v14

    .line 187
    .local v4, "cursor":J
    const/4 v0, 0x0

    move-wide/from16 v25, v4

    .end local v4    # "cursor":J
    .local v0, "i":I
    .local v25, "cursor":J
    :goto_3
    if-ge v0, v11, :cond_7

    .line 188
    iget-object v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/engine/Lp$Part;

    .line 189
    .local v4, "pt":Lcom/mimax/ai/engine/Lp$Part;
    iget-object v5, v4, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-static {v1, v4, v5}, Lcom/mimax/ai/engine/Lp;->newSize(Lcom/mimax/ai/engine/Lp$Meta;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;)J

    move-result-wide v5

    aput-wide v5, v8, v0

    .line 190
    aget-wide v5, v8, v0

    const-wide/16 v16, 0x0

    cmp-long v5, v5, v16

    if-lez v5, :cond_6

    aput-wide v25, v9, v0

    aget-wide v5, v8, v0

    add-long v25, v25, v5

    .line 187
    .end local v4    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 192
    .end local v0    # "i":I
    :cond_7
    cmp-long v0, v25, v23

    const-string v4, ")"

    if-gtz v0, :cond_25

    .line 193
    const/4 v0, 0x0

    .local v0, "g":I
    :goto_4
    iget-object v5, v1, Lcom/mimax/ai/engine/Lp$Meta;->groups:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_c

    .line 194
    const-wide/16 v5, 0x0

    .line 195
    .local v5, "sum":J
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_5
    if-ge v7, v11, :cond_9

    move-wide/from16 v27, v12

    .end local v12    # "lbs":J
    .local v27, "lbs":J
    iget-object v12, v1, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/mimax/ai/engine/Lp$Part;

    iget v12, v12, Lcom/mimax/ai/engine/Lp$Part;->group:I

    if-ne v12, v0, :cond_8

    aget-wide v12, v8, v7

    add-long/2addr v5, v12

    :cond_8
    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v12, v27

    goto :goto_5

    .end local v27    # "lbs":J
    .restart local v12    # "lbs":J
    :cond_9
    move-wide/from16 v27, v12

    .line 196
    .end local v7    # "i":I
    .end local v12    # "lbs":J
    .restart local v27    # "lbs":J
    iget-object v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->groups:Ljava/util/List;

    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mimax/ai/engine/Lp$Group;

    iget-wide v12, v7, Lcom/mimax/ai/engine/Lp$Group;->maxSize:J

    .line 197
    .local v12, "mx":J
    const-wide/16 v16, 0x0

    cmp-long v7, v12, v16

    if-lez v7, :cond_b

    cmp-long v7, v5, v12

    if-gtz v7, :cond_a

    move-wide/from16 v29, v14

    goto :goto_6

    :cond_a
    new-instance v7, Ljava/io/IOException;

    move-wide/from16 v29, v14

    .end local v14    # "first":J
    .local v29, "first":J
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u0645\u062c\u0645\u0648\u0639 \u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u0645\u062c\u0645\u0648\u0639\u0629 \u00ab"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-object v15, v1, Lcom/mimax/ai/engine/Lp$Meta;->groups:Ljava/util/List;

    invoke-interface {v15, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/mimax/ai/engine/Lp$Group;

    iget-object v15, v15, Lcom/mimax/ai/engine/Lp$Group;->name:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "\u00bb ("

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-static {v5, v6}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ") \u064a\u062a\u062c\u0627\u0648\u0632 \u062d\u062f\u0647\u0627 ("

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-static {v12, v13}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v7

    .end local v29    # "first":J
    .restart local v14    # "first":J
    :cond_b
    move-wide/from16 v29, v14

    .line 193
    .end local v5    # "sum":J
    .end local v12    # "mx":J
    .end local v14    # "first":J
    .restart local v29    # "first":J
    :goto_6
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v12, v27

    move-wide/from16 v14, v29

    goto/16 :goto_4

    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .local v12, "lbs":J
    .restart local v14    # "first":J
    :cond_c
    move-wide/from16 v27, v12

    move-wide/from16 v29, v14

    .line 199
    .end local v0    # "g":I
    .end local v12    # "lbs":J
    .end local v14    # "first":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    const/4 v0, 0x0

    .line 200
    .local v0, "nExt":I
    array-length v5, v8

    move v13, v0

    const/4 v0, 0x0

    .end local v0    # "nExt":I
    .local v13, "nExt":I
    :goto_7
    if-ge v0, v5, :cond_e

    aget-wide v6, v8, v0

    const-wide/16 v14, 0x0

    .local v6, "s":J
    cmp-long v31, v6, v14

    if-lez v31, :cond_d

    add-int/lit8 v13, v13, 0x1

    .end local v6    # "s":J
    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 201
    :cond_e
    int-to-long v5, v11

    iget-wide v14, v1, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    mul-long/2addr v5, v14

    long-to-int v0, v5

    new-array v14, v0, [B

    .local v14, "partT":[B
    int-to-long v5, v13

    move v15, v13

    .end local v13    # "nExt":I
    .local v15, "nExt":I
    iget-wide v12, v1, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    mul-long/2addr v5, v12

    long-to-int v5, v5

    new-array v12, v5, [B

    .line 202
    .local v12, "extT":[B
    invoke-static {v14}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v13

    .local v13, "P":Ljava/nio/ByteBuffer;
    invoke-static {v12}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 203
    .local v5, "E":Ljava/nio/ByteBuffer;
    const/4 v6, 0x0

    .line 204
    .local v6, "ei":I
    const/4 v7, 0x0

    .restart local v7    # "i":I
    :goto_8
    if-ge v7, v11, :cond_11

    .line 205
    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->tables:[B

    iget-wide v2, v1, Lcom/mimax/ai/engine/Lp$Meta;->po:J

    move/from16 v33, v11

    .end local v11    # "np":I
    .local v33, "np":I
    int-to-long v10, v7

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    .end local v5    # "E":Ljava/nio/ByteBuffer;
    .local v35, "E":Ljava/nio/ByteBuffer;
    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    mul-long/2addr v10, v4

    add-long/2addr v2, v10

    long-to-int v2, v2

    int-to-long v3, v7

    iget-wide v10, v1, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    mul-long/2addr v3, v10

    long-to-int v3, v3

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    long-to-int v4, v4

    invoke-static {v0, v2, v14, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 206
    int-to-long v2, v7

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    mul-long/2addr v2, v4

    long-to-int v0, v2

    .line 207
    .local v0, "o":I
    add-int/lit8 v2, v0, 0x28

    invoke-virtual {v13, v2, v6}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v0, 0x2c

    aget-wide v3, v8, v7

    const-wide/16 v10, 0x0

    cmp-long v3, v3, v10

    if-lez v3, :cond_f

    const/4 v3, 0x1

    goto :goto_9

    :cond_f
    const/4 v3, 0x0

    :goto_9
    invoke-virtual {v13, v2, v3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 208
    aget-wide v2, v8, v7

    cmp-long v2, v2, v10

    if-lez v2, :cond_10

    .line 209
    int-to-long v2, v6

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    mul-long/2addr v2, v4

    long-to-int v2, v2

    .line 210
    .local v2, "x":I
    aget-wide v3, v8, v7

    const-wide/16 v10, 0x200

    div-long/2addr v3, v10

    move-object/from16 v5, v35

    .end local v35    # "E":Ljava/nio/ByteBuffer;
    .restart local v5    # "E":Ljava/nio/ByteBuffer;
    invoke-virtual {v5, v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v2, 0x8

    const/4 v4, 0x0

    invoke-virtual {v5, v3, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v2, 0xc

    aget-wide v18, v9, v7

    move-object/from16 v31, v8

    move-object/from16 v35, v9

    .end local v8    # "size":[J
    .end local v9    # "off":[J
    .local v31, "size":[J
    .local v35, "off":[J
    div-long v8, v18, v10

    invoke-virtual {v5, v3, v8, v9}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v2, 0x14

    invoke-virtual {v5, v3, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 211
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    .line 208
    .end local v2    # "x":I
    .end local v5    # "E":Ljava/nio/ByteBuffer;
    .end local v31    # "size":[J
    .restart local v8    # "size":[J
    .restart local v9    # "off":[J
    .local v35, "E":Ljava/nio/ByteBuffer;
    :cond_10
    move-object/from16 v31, v8

    move-object/from16 v5, v35

    const-wide/16 v10, 0x200

    move-object/from16 v35, v9

    .line 204
    .end local v0    # "o":I
    .end local v8    # "size":[J
    .end local v9    # "off":[J
    .restart local v5    # "E":Ljava/nio/ByteBuffer;
    .restart local v31    # "size":[J
    .local v35, "off":[J
    :goto_a
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v10, p4

    move-object/from16 v8, v31

    move/from16 v11, v33

    move-object/from16 v4, v34

    move-object/from16 v9, v35

    goto :goto_8

    .end local v31    # "size":[J
    .end local v33    # "np":I
    .end local v35    # "off":[J
    .restart local v8    # "size":[J
    .restart local v9    # "off":[J
    .restart local v11    # "np":I
    :cond_11
    move-object/from16 v34, v4

    move-object/from16 v31, v8

    move-object/from16 v35, v9

    move/from16 v33, v11

    .line 214
    .end local v7    # "i":I
    .end local v8    # "size":[J
    .end local v9    # "off":[J
    .end local v11    # "np":I
    .restart local v31    # "size":[J
    .restart local v33    # "np":I
    .restart local v35    # "off":[J
    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->tables:[B

    iget-wide v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->go:J

    long-to-int v2, v7

    iget-wide v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->go:J

    iget-wide v9, v1, Lcom/mimax/ai/engine/Lp$Meta;->gn:J

    iget-wide v3, v1, Lcom/mimax/ai/engine/Lp$Meta;->ge:J

    mul-long/2addr v9, v3

    add-long/2addr v7, v9

    long-to-int v3, v7

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 215
    .local v2, "groupT":[B
    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->tables:[B

    iget-wide v3, v1, Lcom/mimax/ai/engine/Lp$Meta;->bo:J

    long-to-int v3, v3

    iget-wide v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->bo:J

    iget-wide v9, v1, Lcom/mimax/ai/engine/Lp$Meta;->bn:J

    move-object/from16 v18, v12

    .end local v12    # "extT":[B
    .local v18, "extT":[B
    iget-wide v11, v1, Lcom/mimax/ai/engine/Lp$Meta;->be:J

    mul-long/2addr v9, v11

    add-long/2addr v7, v9

    long-to-int v7, v7

    invoke-static {v0, v3, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 216
    .local v3, "devT":[B
    array-length v0, v14

    move-object/from16 v10, v18

    .end local v18    # "extT":[B
    .local v10, "extT":[B
    array-length v7, v10

    add-int/2addr v0, v7

    array-length v7, v2

    add-int/2addr v0, v7

    array-length v7, v3

    add-int/2addr v0, v7

    new-array v11, v0, [B

    .line 217
    .local v11, "tables":[B
    array-length v0, v14

    const/4 v4, 0x0

    invoke-static {v14, v4, v11, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 218
    array-length v0, v14

    array-length v7, v10

    invoke-static {v10, v4, v11, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 219
    array-length v0, v14

    array-length v7, v10

    add-int/2addr v0, v7

    array-length v7, v2

    invoke-static {v2, v4, v11, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 220
    array-length v0, v14

    array-length v7, v10

    add-int/2addr v0, v7

    array-length v7, v2

    add-int/2addr v0, v7

    array-length v7, v3

    invoke-static {v3, v4, v11, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 221
    iget-object v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->header:[B

    invoke-virtual {v4}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, [B

    .line 222
    .local v12, "hdr":[B
    invoke-static {v12}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 223
    .local v8, "H":Ljava/nio/ByteBuffer;
    array-length v4, v11

    const/16 v7, 0x2c

    invoke-virtual {v8, v7, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 224
    invoke-static {v11}, Lcom/mimax/ai/engine/Lp;->sha256([B)[B

    move-result-object v4

    const/16 v9, 0x30

    const/16 v0, 0x20

    const/4 v7, 0x0

    invoke-static {v4, v7, v12, v9, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 225
    const/16 v4, 0x50

    invoke-virtual {v8, v4, v7}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v7, 0x54

    move/from16 v9, v33

    .end local v33    # "np":I
    .local v9, "np":I
    invoke-virtual {v8, v7, v9}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    move-object/from16 v18, v5

    .end local v5    # "E":Ljava/nio/ByteBuffer;
    .local v18, "E":Ljava/nio/ByteBuffer;
    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->pe:J

    long-to-int v4, v4

    const/16 v5, 0x58

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 226
    const/16 v4, 0x5c

    array-length v5, v14

    invoke-virtual {v8, v4, v5}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v4, 0x60

    invoke-virtual {v8, v4, v15}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->ee:J

    long-to-int v4, v4

    const/16 v5, 0x64

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 227
    array-length v4, v14

    array-length v5, v10

    add-int/2addr v4, v5

    const/16 v5, 0x68

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->gn:J

    long-to-int v4, v4

    const/16 v5, 0x6c

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->ge:J

    long-to-int v4, v4

    const/16 v5, 0x70

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 228
    array-length v4, v14

    array-length v5, v10

    add-int/2addr v4, v5

    array-length v5, v2

    add-int/2addr v4, v5

    const/16 v5, 0x74

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->bn:J

    long-to-int v4, v4

    const/16 v5, 0x78

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-wide v4, v1, Lcom/mimax/ai/engine/Lp$Meta;->be:J

    long-to-int v4, v4

    const/16 v5, 0x7c

    invoke-virtual {v8, v5, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 229
    const/16 v4, 0xc

    const/16 v5, 0x2c

    const/4 v7, 0x0

    invoke-static {v12, v4, v5, v7}, Ljava/util/Arrays;->fill([BIIB)V

    .line 230
    invoke-static {v12}, Lcom/mimax/ai/engine/Lp;->sha256([B)[B

    move-result-object v5

    invoke-static {v5, v7, v12, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 231
    array-length v0, v12

    array-length v4, v11

    add-int/2addr v0, v4

    new-array v5, v0, [B

    .line 232
    .local v5, "meta":[B
    array-length v0, v12

    invoke-static {v12, v7, v5, v7, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 233
    array-length v0, v12

    array-length v4, v11

    invoke-static {v11, v7, v5, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 234
    array-length v4, v5

    move-object/from16 v19, v2

    move-object/from16 v33, v3

    .end local v2    # "groupT":[B
    .end local v3    # "devT":[B
    .local v19, "groupT":[B
    .local v33, "devT":[B
    int-to-long v2, v4

    move v4, v6

    .end local v6    # "ei":I
    .local v4, "ei":I
    iget-wide v6, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    cmp-long v2, v2, v6

    if-gtz v2, :cond_24

    .line 236
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 237
    .local v2, "dir":Ljava/io/File;
    if-eqz v2, :cond_12

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 238
    :cond_12
    const-wide/16 v6, 0x0

    .line 239
    .local v6, "dataTotal":J
    move-object/from16 v3, v31

    .end local v31    # "size":[J
    .local v3, "size":[J
    array-length v0, v3

    move-object/from16 v36, v10

    move-object/from16 v37, v11

    move-wide v10, v6

    const/4 v6, 0x0

    .end local v6    # "dataTotal":J
    .end local v11    # "tables":[B
    .local v10, "dataTotal":J
    .local v36, "extT":[B
    .local v37, "tables":[B
    :goto_b
    if-ge v6, v0, :cond_13

    aget-wide v38, v3, v6

    .local v38, "s":J
    add-long v10, v10, v38

    .end local v38    # "s":J
    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 240
    :cond_13
    iget-wide v6, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    iget v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->slotCount:I

    move-object/from16 v39, v12

    move-object/from16 v38, v13

    .end local v12    # "hdr":[B
    .end local v13    # "P":Ljava/nio/ByteBuffer;
    .local v38, "P":Ljava/nio/ByteBuffer;
    .local v39, "hdr":[B
    int-to-long v12, v0

    mul-long/2addr v6, v12

    const-wide/16 v12, 0x2

    mul-long/2addr v6, v12

    add-long/2addr v6, v10

    const-wide/32 v12, 0x100000

    add-long/2addr v6, v12

    invoke-static {v2, v6, v7}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 241
    const/4 v12, 0x0

    .line 242
    .local v12, "ok":Z
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v6, "rw"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1d

    move-object/from16 v13, p3

    :try_start_1
    invoke-direct {v0, v13, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1c

    move-object v6, v0

    .line 243
    .local v6, "o":Ljava/io/RandomAccessFile;
    move-object/from16 v21, v8

    const-wide/16 v7, 0x0

    .end local v8    # "H":Ljava/nio/ByteBuffer;
    .local v21, "H":Ljava/nio/ByteBuffer;
    :try_start_2
    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 244
    iget-wide v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->deviceSize:J

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 245
    const-wide/16 v7, 0x1000

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->geometry:[B

    invoke-virtual {v6, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 246
    const-wide/16 v7, 0x2000

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->geometry:[B

    invoke-virtual {v6, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 247
    const/4 v0, 0x0

    .local v0, "s":I
    :goto_c
    iget v7, v1, Lcom/mimax/ai/engine/Lp$Meta;->slotCount:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_19

    if-ge v0, v7, :cond_14

    .line 248
    int-to-long v7, v0

    move-object/from16 v22, v14

    move/from16 v46, v15

    .end local v14    # "partT":[B
    .end local v15    # "nExt":I
    .local v22, "partT":[B
    .local v46, "nExt":I
    :try_start_3
    iget-wide v14, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    mul-long/2addr v7, v14

    const-wide/16 v14, 0x3000

    add-long/2addr v7, v14

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v6, v5}, Ljava/io/RandomAccessFile;->write([B)V

    .line 249
    int-to-long v7, v0

    iget-wide v14, v1, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    mul-long/2addr v7, v14

    add-long v7, v23, v7

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v6, v5}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 247
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v14, v22

    move/from16 v15, v46

    goto :goto_c

    .line 242
    .end local v0    # "s":I
    :catchall_0
    move-exception v0

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    move-object v10, v1

    move v11, v9

    move-object/from16 v35, v21

    move-object v1, v0

    move-object/from16 v21, v3

    move-object v9, v6

    goto/16 :goto_1f

    .line 247
    .end local v22    # "partT":[B
    .end local v46    # "nExt":I
    .restart local v0    # "s":I
    .restart local v14    # "partT":[B
    .restart local v15    # "nExt":I
    :cond_14
    move-object/from16 v22, v14

    move/from16 v46, v15

    .line 251
    .end local v0    # "s":I
    .end local v14    # "partT":[B
    .end local v15    # "nExt":I
    .restart local v22    # "partT":[B
    .restart local v46    # "nExt":I
    const/4 v0, 0x1

    :try_start_4
    new-array v7, v0, [J

    const/4 v0, 0x0

    const-wide/16 v14, 0x0

    aput-wide v14, v7, v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_18

    move-object v14, v7

    .line 252
    .local v14, "done":[J
    const-wide/16 v7, 0x1

    :try_start_5
    invoke-static {v7, v8, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 253
    .local v7, "tot":J
    const/high16 v15, 0x100000

    new-array v0, v15, [B
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_17

    move-object/from16 v20, v0

    .line 254
    .local v20, "buf":[B
    const/4 v0, 0x0

    move v15, v0

    .local v15, "i":I
    :goto_d
    if-ge v15, v9, :cond_1a

    .line 255
    :try_start_6
    aget-wide v40, v3, v15

    const-wide/16 v16, 0x0

    cmp-long v0, v40, v16

    if-nez v0, :cond_15

    move-object/from16 v1, p4

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    const/4 v0, 0x0

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    move-wide v5, v7

    move-object/from16 v3, p2

    goto/16 :goto_12

    .line 256
    :cond_15
    iget-object v0, v1, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Lp$Part;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_f

    move-object/from16 v32, v0

    .line 257
    .local v32, "pt":Lcom/mimax/ai/engine/Lp$Part;
    move-object/from16 v34, v2

    move-object/from16 v2, v32

    .end local v32    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .local v2, "pt":Lcom/mimax/ai/engine/Lp$Part;
    .local v34, "dir":Ljava/io/File;
    :try_start_7
    iget-object v0, v2, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_e

    move-object/from16 v32, v3

    move-object/from16 v3, p2

    .end local v3    # "size":[J
    .local v32, "size":[J
    :try_start_8
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_d

    move-object/from16 v47, v0

    .line 258
    .local v47, "rf":Ljava/io/File;
    move-wide/from16 v48, v10

    move-object/from16 v10, v47

    .end local v47    # "rf":Ljava/io/File;
    .local v10, "rf":Ljava/io/File;
    .local v48, "dataTotal":J
    if-nez v10, :cond_16

    .line 259
    const/4 v0, 0x0

    :try_start_9
    aget-wide v40, v14, v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    move v11, v4

    move-wide/from16 v50, v7

    move-object v8, v6

    .end local v4    # "ei":I
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v7    # "tot":J
    .local v8, "o":Ljava/io/RandomAccessFile;
    .local v11, "ei":I
    .local v50, "tot":J
    move-wide/from16 v6, v40

    .line 260
    .local v6, "base":J
    move-object/from16 v4, p0

    :try_start_a
    invoke-static {v4, v2}, Lcom/mimax/ai/engine/Lp;->open(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v40

    aget-wide v42, v35, v15

    new-instance v45, Lcom/mimax/ai/engine/Lp$$ExternalSyntheticLambda0;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    move-object/from16 v4, v45

    move-object/from16 v31, v2

    move-object v2, v5

    .end local v5    # "meta":[B
    .local v2, "meta":[B
    .local v31, "pt":Lcom/mimax/ai/engine/Lp$Part;
    move-object/from16 v5, p4

    move-object/from16 v52, v8

    move/from16 v47, v11

    move v11, v9

    move-object/from16 v53, v35

    move-object/from16 v35, v21

    move-object/from16 v21, v32

    move-object/from16 v32, v53

    .end local v8    # "o":Ljava/io/RandomAccessFile;
    .end local v9    # "np":I
    .local v11, "np":I
    .local v21, "size":[J
    .local v32, "off":[J
    .local v35, "H":Ljava/nio/ByteBuffer;
    .local v47, "ei":I
    .local v52, "o":Ljava/io/RandomAccessFile;
    move-wide/from16 v8, v50

    :try_start_b
    invoke-direct/range {v4 .. v9}, Lcom/mimax/ai/engine/Lp$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/engine/Io$Progress;JJ)V

    move-object/from16 v41, v52

    move-object/from16 v44, p5

    invoke-virtual/range {v40 .. v45}, Lcom/mimax/ai/engine/Vsrc$Ext;->writeTo(Ljava/io/RandomAccessFile;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 261
    .end local v6    # "base":J
    move-object/from16 v1, p4

    move-wide/from16 v5, v50

    move-object/from16 v9, v52

    goto/16 :goto_11

    .line 242
    .end local v10    # "rf":Ljava/io/File;
    .end local v14    # "done":[J
    .end local v15    # "i":I
    .end local v20    # "buf":[B
    .end local v31    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .end local v50    # "tot":J
    :catchall_1
    move-exception v0

    move-object v10, v1

    move-object/from16 v9, v52

    move-object v1, v0

    goto/16 :goto_1f

    .end local v2    # "meta":[B
    .end local v47    # "ei":I
    .end local v52    # "o":Ljava/io/RandomAccessFile;
    .restart local v5    # "meta":[B
    .restart local v8    # "o":Ljava/io/RandomAccessFile;
    .restart local v9    # "np":I
    .local v11, "ei":I
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v32, "size":[J
    .local v35, "off":[J
    :catchall_2
    move-exception v0

    move-object v2, v5

    move-object/from16 v52, v8

    move/from16 v47, v11

    move v11, v9

    move-object/from16 v53, v35

    move-object/from16 v35, v21

    move-object/from16 v21, v32

    move-object/from16 v32, v53

    move-object v10, v1

    move-object/from16 v9, v52

    move-object v1, v0

    .end local v5    # "meta":[B
    .end local v8    # "o":Ljava/io/RandomAccessFile;
    .end local v9    # "np":I
    .restart local v2    # "meta":[B
    .local v11, "np":I
    .local v21, "size":[J
    .local v32, "off":[J
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v52    # "o":Ljava/io/RandomAccessFile;
    goto/16 :goto_1f

    .end local v2    # "meta":[B
    .end local v11    # "np":I
    .end local v47    # "ei":I
    .end local v52    # "o":Ljava/io/RandomAccessFile;
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .local v6, "o":Ljava/io/RandomAccessFile;
    .restart local v9    # "np":I
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v32, "size":[J
    .local v35, "off":[J
    :catchall_3
    move-exception v0

    move/from16 v47, v4

    move-object v2, v5

    move-object/from16 v52, v6

    move v11, v9

    move-object/from16 v53, v35

    move-object/from16 v35, v21

    move-object/from16 v21, v32

    move-object/from16 v32, v53

    move-object v10, v1

    move-object/from16 v9, v52

    move-object v1, v0

    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v9    # "np":I
    .restart local v2    # "meta":[B
    .restart local v11    # "np":I
    .local v21, "size":[J
    .local v32, "off":[J
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v52    # "o":Ljava/io/RandomAccessFile;
    goto/16 :goto_1f

    .line 262
    .end local v11    # "np":I
    .end local v47    # "ei":I
    .end local v52    # "o":Ljava/io/RandomAccessFile;
    .local v2, "pt":Lcom/mimax/ai/engine/Lp$Part;
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .restart local v6    # "o":Ljava/io/RandomAccessFile;
    .restart local v7    # "tot":J
    .restart local v9    # "np":I
    .restart local v10    # "rf":Ljava/io/File;
    .restart local v14    # "done":[J
    .restart local v15    # "i":I
    .restart local v20    # "buf":[B
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v32, "size":[J
    .local v35, "off":[J
    :cond_16
    move-object/from16 v31, v2

    move/from16 v47, v4

    move-object v2, v5

    move-object/from16 v52, v6

    move-wide/from16 v50, v7

    move v11, v9

    move-object/from16 v53, v35

    move-object/from16 v35, v21

    move-object/from16 v21, v32

    move-object/from16 v32, v53

    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v7    # "tot":J
    .end local v9    # "np":I
    .local v2, "meta":[B
    .restart local v11    # "np":I
    .local v21, "size":[J
    .restart local v31    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .local v32, "off":[J
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v50    # "tot":J
    .restart local v52    # "o":Ljava/io/RandomAccessFile;
    :try_start_c
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    .line 263
    .local v4, "in":Ljava/io/InputStream;
    const-wide/16 v5, 0x0

    .line 264
    .local v5, "w":J
    :try_start_d
    aget-wide v7, v32, v15
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    move-object/from16 v9, v52

    .end local v52    # "o":Ljava/io/RandomAccessFile;
    .local v9, "o":Ljava/io/RandomAccessFile;
    :try_start_e
    invoke-virtual {v9, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 266
    :goto_e
    move-object/from16 v7, v20

    .end local v20    # "buf":[B
    .local v7, "buf":[B
    :try_start_f
    invoke-virtual {v4, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    move/from16 v20, v8

    .local v20, "n":I
    if-lez v8, :cond_19

    .line 267
    if-eqz p5, :cond_17

    :try_start_10
    invoke-virtual/range {p5 .. p5}, Lcom/mimax/ai/engine/Io$Cancel;->check()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    goto :goto_f

    .line 262
    .end local v5    # "w":J
    .end local v20    # "n":I
    :catchall_4
    move-exception v0

    move-object/from16 v1, p4

    move-object/from16 v20, v7

    move-wide/from16 v5, v50

    move-object v7, v0

    goto/16 :goto_14

    .line 268
    .restart local v5    # "w":J
    .restart local v20    # "n":I
    :cond_17
    :goto_f
    move/from16 v8, v20

    const/4 v0, 0x0

    .end local v20    # "n":I
    .local v8, "n":I
    :try_start_11
    invoke-virtual {v9, v7, v0, v8}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 269
    int-to-long v0, v8

    add-long/2addr v5, v0

    .line 270
    move-object/from16 v1, p4

    if-eqz v1, :cond_18

    const/4 v0, 0x0

    :try_start_12
    aget-wide v40, v14, v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    move-object/from16 v20, v7

    move/from16 v42, v8

    .end local v7    # "buf":[B
    .end local v8    # "n":I
    .local v20, "buf":[B
    .local v42, "n":I
    add-long v7, v40, v5

    move-wide/from16 v40, v5

    move-wide/from16 v5, v50

    .end local v50    # "tot":J
    .local v5, "tot":J
    .local v40, "w":J
    :try_start_13
    invoke-interface {v1, v7, v8, v5, v6}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    goto :goto_10

    .line 262
    .end local v40    # "w":J
    .end local v42    # "n":I
    :catchall_5
    move-exception v0

    move-object v7, v0

    goto/16 :goto_14

    .end local v5    # "tot":J
    .end local v20    # "buf":[B
    .restart local v7    # "buf":[B
    .restart local v50    # "tot":J
    :catchall_6
    move-exception v0

    goto :goto_13

    .line 270
    .local v5, "w":J
    .restart local v8    # "n":I
    :cond_18
    move-wide/from16 v40, v5

    move-object/from16 v20, v7

    move/from16 v42, v8

    move-wide/from16 v5, v50

    .line 266
    .end local v7    # "buf":[B
    .end local v8    # "n":I
    .end local v50    # "tot":J
    .local v5, "tot":J
    .restart local v20    # "buf":[B
    .restart local v40    # "w":J
    :goto_10
    move-object/from16 v1, p1

    move-wide/from16 v50, v5

    move-wide/from16 v5, v40

    goto :goto_e

    .end local v40    # "w":J
    .local v5, "w":J
    .restart local v7    # "buf":[B
    .local v20, "n":I
    .restart local v50    # "tot":J
    :cond_19
    move-object/from16 v1, p4

    move-wide/from16 v40, v5

    move/from16 v42, v20

    move-wide/from16 v5, v50

    move-object/from16 v20, v7

    .line 272
    .end local v7    # "buf":[B
    .end local v50    # "tot":J
    .local v5, "tot":J
    .local v20, "buf":[B
    :try_start_14
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 274
    .end local v4    # "in":Ljava/io/InputStream;
    :goto_11
    const/4 v0, 0x0

    aget-wide v7, v14, v0

    aget-wide v40, v21, v15

    add-long v7, v7, v40

    aput-wide v7, v14, v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    .line 254
    .end local v10    # "rf":Ljava/io/File;
    .end local v31    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    :goto_12
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p1

    move-wide v7, v5

    move-object v6, v9

    move v9, v11

    move-object/from16 v3, v21

    move-object/from16 v21, v35

    move/from16 v4, v47

    move-wide/from16 v10, v48

    move-object v5, v2

    move-object/from16 v35, v32

    move-object/from16 v2, v34

    goto/16 :goto_d

    .line 242
    .end local v5    # "tot":J
    .end local v14    # "done":[J
    .end local v15    # "i":I
    .end local v20    # "buf":[B
    :catchall_7
    move-exception v0

    move-object/from16 v10, p1

    move-object v1, v0

    goto/16 :goto_1f

    .line 262
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local v7    # "buf":[B
    .restart local v10    # "rf":Ljava/io/File;
    .restart local v14    # "done":[J
    .restart local v15    # "i":I
    .restart local v31    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .restart local v50    # "tot":J
    :catchall_8
    move-exception v0

    move-object/from16 v1, p4

    :goto_13
    move-object/from16 v20, v7

    move-wide/from16 v5, v50

    move-object v7, v0

    .end local v7    # "buf":[B
    .end local v50    # "tot":J
    .restart local v5    # "tot":J
    .restart local v20    # "buf":[B
    goto :goto_14

    .end local v5    # "tot":J
    .restart local v50    # "tot":J
    :catchall_9
    move-exception v0

    move-object/from16 v1, p4

    move-wide/from16 v5, v50

    move-object v7, v0

    .end local v50    # "tot":J
    .restart local v5    # "tot":J
    goto :goto_14

    .end local v5    # "tot":J
    .end local v9    # "o":Ljava/io/RandomAccessFile;
    .restart local v50    # "tot":J
    .restart local v52    # "o":Ljava/io/RandomAccessFile;
    :catchall_a
    move-exception v0

    move-object/from16 v1, p4

    move-wide/from16 v5, v50

    move-object/from16 v9, v52

    move-object v7, v0

    .end local v50    # "tot":J
    .end local v52    # "o":Ljava/io/RandomAccessFile;
    .restart local v5    # "tot":J
    .restart local v9    # "o":Ljava/io/RandomAccessFile;
    :goto_14
    :try_start_15
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    goto :goto_15

    :catchall_b
    move-exception v0

    move-object v8, v0

    :try_start_16
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "meta":[B
    .end local v9    # "o":Ljava/io/RandomAccessFile;
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_15
    throw v7
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_7

    .line 242
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v5    # "tot":J
    .end local v10    # "rf":Ljava/io/File;
    .end local v14    # "done":[J
    .end local v15    # "i":I
    .end local v20    # "buf":[B
    .end local v31    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .restart local v2    # "meta":[B
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local v52    # "o":Ljava/io/RandomAccessFile;
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_c
    move-exception v0

    move-object/from16 v1, p4

    move-object/from16 v9, v52

    move-object/from16 v10, p1

    move-object v1, v0

    .end local v52    # "o":Ljava/io/RandomAccessFile;
    .restart local v9    # "o":Ljava/io/RandomAccessFile;
    goto/16 :goto_1f

    .end local v2    # "meta":[B
    .end local v11    # "np":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .local v4, "ei":I
    .local v5, "meta":[B
    .restart local v6    # "o":Ljava/io/RandomAccessFile;
    .local v9, "np":I
    .local v10, "dataTotal":J
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v32, "size":[J
    .local v35, "off":[J
    :catchall_d
    move-exception v0

    move-object/from16 v1, p4

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move v11, v9

    move-object v9, v6

    move-object/from16 v53, v35

    move-object/from16 v35, v21

    move-object/from16 v21, v32

    move-object/from16 v32, v53

    move-object/from16 v10, p1

    move-object v1, v0

    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v10    # "dataTotal":J
    .restart local v2    # "meta":[B
    .local v9, "o":Ljava/io/RandomAccessFile;
    .restart local v11    # "np":I
    .local v21, "size":[J
    .local v32, "off":[J
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    goto/16 :goto_1f

    .end local v2    # "meta":[B
    .end local v11    # "np":I
    .end local v32    # "off":[J
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .restart local v3    # "size":[J
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .restart local v6    # "o":Ljava/io/RandomAccessFile;
    .local v9, "np":I
    .restart local v10    # "dataTotal":J
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v35, "off":[J
    :catchall_e
    move-exception v0

    move-object/from16 v1, p4

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    move-object/from16 v3, p2

    move-object/from16 v10, p1

    move-object v1, v0

    .end local v3    # "size":[J
    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v10    # "dataTotal":J
    .restart local v2    # "meta":[B
    .local v9, "o":Ljava/io/RandomAccessFile;
    .restart local v11    # "np":I
    .local v21, "size":[J
    .restart local v32    # "off":[J
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    goto/16 :goto_1f

    .end local v11    # "np":I
    .end local v32    # "off":[J
    .end local v34    # "dir":Ljava/io/File;
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .local v2, "dir":Ljava/io/File;
    .restart local v3    # "size":[J
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .restart local v6    # "o":Ljava/io/RandomAccessFile;
    .local v9, "np":I
    .restart local v10    # "dataTotal":J
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v35, "off":[J
    :catchall_f
    move-exception v0

    move-object/from16 v1, p4

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    move-object/from16 v3, p2

    move-object/from16 v10, p1

    goto/16 :goto_1e

    .line 254
    .local v7, "tot":J
    .restart local v14    # "done":[J
    .restart local v15    # "i":I
    .restart local v20    # "buf":[B
    :cond_1a
    move-object/from16 v1, p4

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    move-wide v5, v7

    move-object/from16 v3, p2

    .line 276
    .end local v3    # "size":[J
    .end local v4    # "ei":I
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v7    # "tot":J
    .end local v10    # "dataTotal":J
    .end local v15    # "i":I
    .local v2, "meta":[B
    .local v5, "tot":J
    .local v9, "o":Ljava/io/RandomAccessFile;
    .restart local v11    # "np":I
    .local v21, "size":[J
    .restart local v32    # "off":[J
    .restart local v34    # "dir":Ljava/io/File;
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    const/4 v12, 0x1

    .line 277
    .end local v5    # "tot":J
    .end local v14    # "done":[J
    .end local v20    # "buf":[B
    :try_start_17
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_16

    .end local v9    # "o":Ljava/io/RandomAccessFile;
    if-nez v12, :cond_1b

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    .line 279
    :cond_1b
    :try_start_18
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    invoke-direct {v0, v13}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_1

    move-object v4, v0

    .line 280
    .local v4, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :try_start_19
    invoke-static {v4}, Lcom/mimax/ai/engine/Lp;->read(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Lp$Meta;

    move-result-object v0

    move-object v5, v0

    .line 281
    .local v5, "r":Lcom/mimax/ai/engine/Lp$Meta;
    iget-object v0, v5, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v11, :cond_22

    .line 282
    const/high16 v0, 0x100000

    new-array v6, v0, [B

    .local v6, "a":[B
    new-array v0, v0, [B

    move-object v7, v0

    .line 283
    .local v7, "b":[B
    const/4 v0, 0x0

    move v8, v0

    .local v8, "i":I
    :goto_16
    if-ge v8, v11, :cond_21

    .line 284
    iget-object v0, v5, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Lp$Part;

    iget-wide v9, v0, Lcom/mimax/ai/engine/Lp$Part;->size:J

    aget-wide v14, v21, v8

    cmp-long v0, v9, v14

    if-nez v0, :cond_1f

    iget-object v0, v5, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Lp$Part;

    iget-object v0, v0, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_14

    move-object/from16 v10, p1

    :try_start_1a
    iget-object v9, v10, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/mimax/ai/engine/Lp$Part;

    iget-object v9, v9, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 286
    iget-object v0, v10, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Lp$Part;

    iget-object v0, v0, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    move-object v9, v0

    .line 287
    .local v9, "rf":Ljava/io/File;
    if-nez v9, :cond_1c

    move-object v1, v5

    move-object v3, v6

    goto/16 :goto_18

    .line 288
    :cond_1c
    iget-object v0, v5, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Lp$Part;

    invoke-static {v4, v0}, Lcom/mimax/ai/engine/Lp;->open(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v40

    .line 289
    .local v40, "pe":Lcom/mimax/ai/engine/Vsrc$Ext;
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_13

    move-object v14, v0

    .line 290
    .local v14, "in":Ljava/io/InputStream;
    const-wide/16 v15, 0x0

    .line 292
    .local v15, "pos":J
    :goto_17
    :try_start_1b
    invoke-virtual {v14, v6}, Ljava/io/InputStream;->read([B)I

    move-result v0

    move/from16 v17, v0

    .local v17, "n":I
    if-lez v0, :cond_1e

    .line 293
    const/16 v44, 0x0

    move-wide/from16 v41, v15

    move-object/from16 v43, v7

    move/from16 v45, v17

    invoke-virtual/range {v40 .. v45}, Lcom/mimax/ai/engine/Vsrc$Ext;->readAt(J[BII)V

    .line 294
    move/from16 v0, v17

    .end local v17    # "n":I
    .local v0, "n":I
    invoke-static {v6, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-static {v7, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_11

    if-eqz v1, :cond_1d

    .line 295
    move-object v1, v5

    move-object v3, v6

    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v6    # "a":[B
    .local v1, "r":Lcom/mimax/ai/engine/Lp$Meta;
    .local v3, "a":[B
    int-to-long v5, v0

    add-long/2addr v15, v5

    move-object v5, v1

    move-object v6, v3

    move-object/from16 v3, p2

    move-object/from16 v1, p4

    goto :goto_17

    .line 294
    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v3    # "a":[B
    .restart local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v6    # "a":[B
    :cond_1d
    move-object v1, v5

    move-object v3, v6

    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v6    # "a":[B
    .restart local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v3    # "a":[B
    :try_start_1c
    new-instance v5, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v0

    .end local v0    # "n":I
    .restart local v17    # "n":I
    const-string v0, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v10, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimax/ai/engine/Lp$Part;

    iget-object v6, v6, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u0644\u0627 \u062a\u0637\u0627\u0628\u0642 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0628\u062f\u064a\u0644"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v2    # "meta":[B
    .end local v3    # "a":[B
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v7    # "b":[B
    .end local v8    # "i":I
    .end local v9    # "rf":Ljava/io/File;
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v14    # "in":Ljava/io/InputStream;
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v40    # "pe":Lcom/mimax/ai/engine/Vsrc$Ext;
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v5
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_10

    .line 289
    .end local v15    # "pos":J
    .end local v17    # "n":I
    .restart local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v2    # "meta":[B
    .restart local v3    # "a":[B
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v7    # "b":[B
    .restart local v8    # "i":I
    .restart local v9    # "rf":Ljava/io/File;
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v14    # "in":Ljava/io/InputStream;
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v40    # "pe":Lcom/mimax/ai/engine/Vsrc$Ext;
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_10
    move-exception v0

    move-object v5, v0

    goto :goto_19

    .line 292
    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v3    # "a":[B
    .restart local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v6    # "a":[B
    .restart local v15    # "pos":J
    .restart local v17    # "n":I
    :cond_1e
    move-object v1, v5

    move-object v3, v6

    .line 297
    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v6    # "a":[B
    .end local v15    # "pos":J
    .end local v17    # "n":I
    .restart local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v3    # "a":[B
    :try_start_1d
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_13

    .line 283
    .end local v9    # "rf":Ljava/io/File;
    .end local v14    # "in":Ljava/io/InputStream;
    .end local v40    # "pe":Lcom/mimax/ai/engine/Vsrc$Ext;
    :goto_18
    add-int/lit8 v8, v8, 0x1

    move-object v5, v1

    move-object v6, v3

    move-object/from16 v3, p2

    move-object/from16 v1, p4

    goto/16 :goto_16

    .line 289
    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v3    # "a":[B
    .restart local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v6    # "a":[B
    .restart local v9    # "rf":Ljava/io/File;
    .restart local v14    # "in":Ljava/io/InputStream;
    .restart local v40    # "pe":Lcom/mimax/ai/engine/Vsrc$Ext;
    :catchall_11
    move-exception v0

    move-object v1, v5

    move-object v3, v6

    move-object v5, v0

    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v6    # "a":[B
    .restart local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v3    # "a":[B
    :goto_19
    :try_start_1e
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_12

    goto :goto_1a

    :catchall_12
    move-exception v0

    move-object v6, v0

    :try_start_1f
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "meta":[B
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_1a
    throw v5

    .line 284
    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v3    # "a":[B
    .end local v9    # "rf":Ljava/io/File;
    .end local v14    # "in":Ljava/io/InputStream;
    .end local v40    # "pe":Lcom/mimax/ai/engine/Vsrc$Ext;
    .restart local v2    # "meta":[B
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v6    # "a":[B
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_1f
    move-object/from16 v10, p1

    :cond_20
    move-object v1, v5

    move-object v3, v6

    .line 285
    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v6    # "a":[B
    .restart local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v3    # "a":[B
    new-instance v0, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u0627\u0644\u0642\u0633\u0645 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v10, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimax/ai/engine/Lp$Part;

    iget-object v6, v6, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u0628\u062d\u062c\u0645/\u0627\u0633\u0645 \u063a\u064a\u0631 \u0645\u0637\u0627\u0628\u0642"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v2    # "meta":[B
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_13

    .line 283
    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v3    # "a":[B
    .restart local v2    # "meta":[B
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v6    # "a":[B
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_21
    move-object/from16 v10, p1

    move-object v1, v5

    move-object v3, v6

    .line 299
    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .end local v6    # "a":[B
    .end local v7    # "b":[B
    .end local v8    # "i":I
    :try_start_20
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_20} :catch_0

    .line 302
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    nop

    .line 303
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 281
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    :cond_22
    move-object/from16 v10, p1

    move-object v1, v5

    .end local v5    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    :try_start_21
    new-instance v0, Ljava/io/IOException;

    const-string v3, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u0639\u062f\u062f \u0627\u0644\u0623\u0642\u0633\u0627\u0645"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v2    # "meta":[B
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_13

    .line 279
    .end local v1    # "r":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local v2    # "meta":[B
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_13
    move-exception v0

    goto :goto_1b

    :catchall_14
    move-exception v0

    move-object/from16 v10, p1

    :goto_1b
    move-object v1, v0

    :try_start_22
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_15

    goto :goto_1c

    :catchall_15
    move-exception v0

    move-object v3, v0

    :try_start_23
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "meta":[B
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_1c
    throw v1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_0

    .line 299
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v2    # "meta":[B
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catch_0
    move-exception v0

    goto :goto_1d

    :catch_1
    move-exception v0

    move-object/from16 v10, p1

    .line 300
    .local v0, "e":Ljava/io/IOException;
    :goto_1d
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    .line 301
    throw v0

    .line 277
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_16
    move-exception v0

    move-object/from16 v10, p1

    goto/16 :goto_22

    .line 242
    .end local v11    # "np":I
    .end local v32    # "off":[J
    .end local v34    # "dir":Ljava/io/File;
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .local v2, "dir":Ljava/io/File;
    .local v3, "size":[J
    .local v4, "ei":I
    .local v5, "meta":[B
    .local v6, "o":Ljava/io/RandomAccessFile;
    .local v9, "np":I
    .restart local v10    # "dataTotal":J
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v35, "off":[J
    :catchall_17
    move-exception v0

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    move-object v10, v1

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    :goto_1e
    move-object v1, v0

    .end local v3    # "size":[J
    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v10    # "dataTotal":J
    .local v2, "meta":[B
    .local v9, "o":Ljava/io/RandomAccessFile;
    .restart local v11    # "np":I
    .local v21, "size":[J
    .restart local v32    # "off":[J
    .restart local v34    # "dir":Ljava/io/File;
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    goto :goto_1f

    .end local v11    # "np":I
    .end local v32    # "off":[J
    .end local v34    # "dir":Ljava/io/File;
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .local v2, "dir":Ljava/io/File;
    .restart local v3    # "size":[J
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .restart local v6    # "o":Ljava/io/RandomAccessFile;
    .local v9, "np":I
    .restart local v10    # "dataTotal":J
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v35, "off":[J
    :catchall_18
    move-exception v0

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v32, v35

    move-object v10, v1

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    .end local v3    # "size":[J
    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v10    # "dataTotal":J
    .local v2, "meta":[B
    .local v9, "o":Ljava/io/RandomAccessFile;
    .restart local v11    # "np":I
    .local v21, "size":[J
    .restart local v32    # "off":[J
    .restart local v34    # "dir":Ljava/io/File;
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    move-object v1, v0

    goto :goto_1f

    .end local v11    # "np":I
    .end local v22    # "partT":[B
    .end local v32    # "off":[J
    .end local v34    # "dir":Ljava/io/File;
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .local v2, "dir":Ljava/io/File;
    .restart local v3    # "size":[J
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .restart local v6    # "o":Ljava/io/RandomAccessFile;
    .local v9, "np":I
    .restart local v10    # "dataTotal":J
    .local v14, "partT":[B
    .local v15, "nExt":I
    .local v21, "H":Ljava/nio/ByteBuffer;
    .local v35, "off":[J
    :catchall_19
    move-exception v0

    move-object/from16 v34, v2

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v22, v14

    move/from16 v46, v15

    move-object/from16 v32, v35

    move-object v10, v1

    move v11, v9

    move-object/from16 v35, v21

    move-object/from16 v21, v3

    move-object v9, v6

    move-object v1, v0

    .end local v3    # "size":[J
    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v6    # "o":Ljava/io/RandomAccessFile;
    .end local v10    # "dataTotal":J
    .end local v14    # "partT":[B
    .end local v15    # "nExt":I
    .local v2, "meta":[B
    .local v9, "o":Ljava/io/RandomAccessFile;
    .restart local v11    # "np":I
    .local v21, "size":[J
    .restart local v22    # "partT":[B
    .restart local v32    # "off":[J
    .restart local v34    # "dir":Ljava/io/File;
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    :goto_1f
    :try_start_24
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_1a

    goto :goto_20

    :catchall_1a
    move-exception v0

    move-object v3, v0

    :try_start_25
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "meta":[B
    .end local v11    # "np":I
    .end local v12    # "ok":Z
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v23    # "limit":J
    .end local v25    # "cursor":J
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v32    # "off":[J
    .end local v33    # "devT":[B
    .end local v34    # "dir":Ljava/io/File;
    .end local v35    # "H":Ljava/nio/ByteBuffer;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .end local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .end local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .end local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .end local p3    # "out":Ljava/io/File;
    .end local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_20
    throw v1
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_1b

    .line 277
    .end local v9    # "o":Ljava/io/RandomAccessFile;
    .restart local v2    # "meta":[B
    .restart local v11    # "np":I
    .restart local v12    # "ok":Z
    .restart local v18    # "E":Ljava/nio/ByteBuffer;
    .restart local v19    # "groupT":[B
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v23    # "limit":J
    .restart local v25    # "cursor":J
    .restart local v27    # "lbs":J
    .restart local v29    # "first":J
    .restart local v32    # "off":[J
    .restart local v33    # "devT":[B
    .restart local v34    # "dir":Ljava/io/File;
    .restart local v35    # "H":Ljava/nio/ByteBuffer;
    .restart local v36    # "extT":[B
    .restart local v37    # "tables":[B
    .restart local v38    # "P":Ljava/nio/ByteBuffer;
    .restart local v39    # "hdr":[B
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    .restart local p0    # "dev":Lcom/mimax/ai/engine/Vsrc;
    .restart local p1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    .restart local p2    # "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    .restart local p3    # "out":Ljava/io/File;
    .restart local p4    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p5    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_1b
    move-exception v0

    goto :goto_22

    .end local v11    # "np":I
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v32    # "off":[J
    .end local v34    # "dir":Ljava/io/File;
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .local v2, "dir":Ljava/io/File;
    .restart local v3    # "size":[J
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .local v8, "H":Ljava/nio/ByteBuffer;
    .local v9, "np":I
    .restart local v10    # "dataTotal":J
    .restart local v14    # "partT":[B
    .restart local v15    # "nExt":I
    .local v35, "off":[J
    :catchall_1c
    move-exception v0

    goto :goto_21

    :catchall_1d
    move-exception v0

    move-object/from16 v13, p3

    :goto_21
    move-object/from16 v34, v2

    move-object/from16 v21, v3

    move/from16 v47, v4

    move-object v2, v5

    move-wide/from16 v48, v10

    move-object/from16 v22, v14

    move/from16 v46, v15

    move-object/from16 v32, v35

    move-object v10, v1

    move-object/from16 v35, v8

    move v11, v9

    .end local v3    # "size":[J
    .end local v4    # "ei":I
    .end local v5    # "meta":[B
    .end local v8    # "H":Ljava/nio/ByteBuffer;
    .end local v9    # "np":I
    .end local v10    # "dataTotal":J
    .end local v14    # "partT":[B
    .end local v15    # "nExt":I
    .local v2, "meta":[B
    .restart local v11    # "np":I
    .restart local v21    # "size":[J
    .restart local v22    # "partT":[B
    .restart local v32    # "off":[J
    .restart local v34    # "dir":Ljava/io/File;
    .local v35, "H":Ljava/nio/ByteBuffer;
    .restart local v46    # "nExt":I
    .restart local v47    # "ei":I
    .restart local v48    # "dataTotal":J
    :goto_22
    if-nez v12, :cond_23

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    :cond_23
    throw v0

    .line 234
    .end local v2    # "meta":[B
    .end local v21    # "size":[J
    .end local v22    # "partT":[B
    .end local v32    # "off":[J
    .end local v34    # "dir":Ljava/io/File;
    .end local v36    # "extT":[B
    .end local v37    # "tables":[B
    .end local v38    # "P":Ljava/nio/ByteBuffer;
    .end local v39    # "hdr":[B
    .end local v46    # "nExt":I
    .end local v47    # "ei":I
    .end local v48    # "dataTotal":J
    .restart local v4    # "ei":I
    .restart local v5    # "meta":[B
    .restart local v8    # "H":Ljava/nio/ByteBuffer;
    .restart local v9    # "np":I
    .local v10, "extT":[B
    .local v11, "tables":[B
    .local v12, "hdr":[B
    .restart local v13    # "P":Ljava/nio/ByteBuffer;
    .restart local v14    # "partT":[B
    .restart local v15    # "nExt":I
    .local v31, "size":[J
    .local v35, "off":[J
    :cond_24
    move-object v2, v5

    move-object/from16 v36, v10

    move-object v10, v1

    .end local v5    # "meta":[B
    .end local v10    # "extT":[B
    .restart local v2    # "meta":[B
    .restart local v36    # "extT":[B
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0628\u064a\u0627\u0646\u0627\u062a Metadata ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ") \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u062e\u0635\u0635 ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, v10, Lcom/mimax/ai/engine/Lp$Meta;->maxSize:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v3, v34

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 192
    .end local v2    # "meta":[B
    .end local v4    # "ei":I
    .end local v13    # "P":Ljava/nio/ByteBuffer;
    .end local v15    # "nExt":I
    .end local v18    # "E":Ljava/nio/ByteBuffer;
    .end local v19    # "groupT":[B
    .end local v27    # "lbs":J
    .end local v29    # "first":J
    .end local v31    # "size":[J
    .end local v33    # "devT":[B
    .end local v35    # "off":[J
    .end local v36    # "extT":[B
    .local v8, "size":[J
    .local v9, "off":[J
    .local v11, "np":I
    .local v12, "lbs":J
    .local v14, "first":J
    :cond_25
    move-object v10, v1

    move-wide/from16 v29, v14

    move-object v13, v3

    move-object v3, v4

    .end local v14    # "first":J
    .restart local v29    # "first":J
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u062c\u0645 \u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u062c\u062f\u064a\u062f\u0629 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-long v4, v25, v29

    invoke-static {v4, v5}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u0623\u0643\u0628\u0631 \u0645\u0646 \u0645\u0633\u0627\u062d\u0629 super \u0627\u0644\u0645\u062a\u0627\u062d\u0629 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-long v4, v23, v29

    invoke-static {v4, v5}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static sha256([B)[B
    .locals 2
    .param p0, "b"    # [B

    .line 47
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
