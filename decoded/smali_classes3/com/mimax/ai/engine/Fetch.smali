.class public final Lcom/mimax/ai/engine/Fetch;
.super Ljava/lang/Object;
.source "Fetch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Fetch$Opts;,
        Lcom/mimax/ai/engine/Fetch$Info;,
        Lcom/mimax/ai/engine/Fetch$NoRange;,
        Lcom/mimax/ai/engine/Fetch$Changed;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static discard(Ljava/io/File;)V
    .locals 3
    .param p0, "dest"    # Ljava/io/File;

    .line 135
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".part"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 136
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".mmdl"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 137
    return-void
.end method

.method public static download(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;
    .locals 17
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    move-object/from16 v13, p2

    move-object/from16 v14, p0

    invoke-static {v14, v13}, Lcom/mimax/ai/engine/Fetch;->probe(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;)Lcom/mimax/ai/engine/Fetch$Info;

    move-result-object v15

    .line 121
    .local v15, "info":Lcom/mimax/ai/engine/Fetch$Info;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v16

    .line 122
    .local v16, "dir":Ljava/io/File;
    if-eqz v16, :cond_0

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->mkdirs()Z

    .line 123
    :cond_0
    new-instance v4, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".part"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .local v4, "part":Ljava/io/File;
    new-instance v5, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".mmdl"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 124
    .local v5, "st":Ljava/io/File;
    iget-wide v0, v15, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    .line 125
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 126
    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->createNewFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 127
    return-object p1

    .line 126
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 129
    :cond_3
    iget-wide v0, v15, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_5

    iget-boolean v0, v15, Lcom/mimax/ai/engine/Fetch$Info;->ranges:Z

    if-eqz v0, :cond_5

    iget-wide v0, v15, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    iget-wide v2, v13, Lcom/mimax/ai/engine/Fetch$Opts;->minSplit:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_5

    iget v0, v13, Lcom/mimax/ai/engine/Fetch$Opts;->connections:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_4

    goto :goto_0

    .line 130
    :cond_4
    move-object/from16 v1, p0

    move-object v2, v15

    move-object/from16 v3, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    :try_start_0
    invoke-static/range {v1 .. v8}, Lcom/mimax/ai/engine/Fetch;->multi(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 131
    :catch_0
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .local v0, "e":Lcom/mimax/ai/engine/Fetch$NoRange;
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-object v6, v15

    move-object/from16 v7, p1

    move-object v8, v4

    move-object v9, v5

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    invoke-static/range {v6 .. v12}, Lcom/mimax/ai/engine/Fetch;->single(Lcom/mimax/ai/engine/Fetch$Info;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;

    move-result-object v1

    return-object v1

    .line 129
    .end local v0    # "e":Lcom/mimax/ai/engine/Fetch$NoRange;
    :cond_5
    :goto_0
    move-object v6, v15

    move-object/from16 v7, p1

    move-object v8, v4

    move-object v9, v5

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    invoke-static/range {v6 .. v12}, Lcom/mimax/ai/engine/Fetch;->single(Lcom/mimax/ai/engine/Fetch$Info;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static finish(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 5
    .param p0, "part"    # Ljava/io/File;
    .param p1, "dest"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0627\u0633\u062a\u0628\u062f\u0627\u0644 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 141
    :cond_1
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/nio/file/CopyOption;

    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    nop

    .line 143
    return-object p1

    .line 142
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0647\u0627\u0621 \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static synthetic lambda$multi$0([ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;JJLcom/mimax/ai/engine/Fetch$Info;Lcom/mimax/ai/engine/Fetch$Opts;Ljava/util/Set;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicReference;[Z)V
    .locals 30
    .param p0, "stop"    # [Z
    .param p1, "next"    # Ljava/util/concurrent/atomic/AtomicInteger;
    .param p2, "pending"    # Ljava/util/List;
    .param p3, "cs"    # J
    .param p5, "total"    # J
    .param p7, "info"    # Lcom/mimax/ai/engine/Fetch$Info;
    .param p8, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .param p9, "active"    # Ljava/util/Set;
    .param p10, "ch"    # Ljava/nio/channels/FileChannel;
    .param p11, "doneBytes"    # Ljava/util/concurrent/atomic/AtomicLong;
    .param p12, "fail"    # Ljava/util/concurrent/atomic/AtomicReference;
    .param p13, "done"    # [Z

    .line 230
    move-wide/from16 v1, p5

    move-object/from16 v3, p7

    move-object/from16 v4, p9

    move-object/from16 v5, p12

    const/high16 v0, 0x10000

    new-array v6, v0, [B

    .line 231
    .local v6, "buf":[B
    :goto_0
    const/4 v7, 0x0

    aget-boolean v0, p0, v7

    if-nez v0, :cond_1b

    .line 232
    invoke-virtual/range {p1 .. p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v8

    .line 233
    .local v8, "k":I
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v0

    if-lt v8, v0, :cond_0

    return-void

    .line 234
    :cond_0
    move-object/from16 v9, p2

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 235
    .local v10, "idx":I
    int-to-long v11, v10

    mul-long v11, v11, p3

    .local v11, "s":J
    add-long v13, v11, p3

    invoke-static {v1, v2, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    const-wide/16 v15, 0x1

    sub-long/2addr v13, v15

    .local v13, "e":J
    move-wide/from16 v17, v11

    .line 236
    .local v17, "pos":J
    const/4 v0, 0x0

    move/from16 v23, v0

    move-wide/from16 v24, v17

    .line 237
    .end local v17    # "pos":J
    .local v23, "attempts":I
    .local v24, "pos":J
    :goto_1
    cmp-long v0, v24, v13

    const/16 v26, 0x1

    if-gtz v0, :cond_19

    aget-boolean v0, p0, v7

    if-nez v0, :cond_19

    .line 238
    const/16 v27, 0x0

    .line 240
    .local v27, "conn":Ljava/net/HttpURLConnection;
    :try_start_0
    iget-object v0, v3, Lcom/mimax/ai/engine/Fetch$Info;->finalUrl:Ljava/lang/String;
    :try_end_0
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_0 .. :try_end_0} :catch_15
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_0 .. :try_end_0} :catch_14
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_12
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    move-object/from16 v17, v0

    move-object/from16 v18, p8

    move-wide/from16 v19, v24

    move-wide/from16 v21, v13

    :try_start_1
    invoke-static/range {v17 .. v22}, Lcom/mimax/ai/engine/Fetch;->open(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;JJ)Ljava/net/HttpURLConnection;

    move-result-object v0
    :try_end_1
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_1 .. :try_end_1} :catch_11
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_1 .. :try_end_1} :catch_10
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_12
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    move-object/from16 v17, v0

    .line 241
    .end local v27    # "conn":Ljava/net/HttpURLConnection;
    .local v17, "conn":Ljava/net/HttpURLConnection;
    move-object/from16 v7, v17

    .end local v17    # "conn":Ljava/net/HttpURLConnection;
    .local v7, "conn":Ljava/net/HttpURLConnection;
    :try_start_2
    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 242
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_2
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_2 .. :try_end_2} :catch_f
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_2 .. :try_end_2} :catch_e
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_d
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    move/from16 v17, v0

    .line 243
    .local v17, "code":I
    const/16 v0, 0xc8

    move/from16 v15, v17

    .end local v17    # "code":I
    .local v15, "code":I
    if-eq v15, v0, :cond_10

    .line 244
    const/16 v0, 0xce

    if-ne v15, v0, :cond_f

    .line 245
    :try_start_3
    const-string v0, "Content-Range"

    invoke-virtual {v7, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/engine/Fetch;->totalFrom(Ljava/lang/String;)J

    move-result-wide v16

    .line 246
    .local v16, "t2":J
    const-string v0, "ETag"

    invoke-virtual {v7, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    .line 247
    .local v21, "et":Ljava/lang/String;
    const-wide/16 v28, 0x0

    cmp-long v0, v16, v28

    if-ltz v0, :cond_2

    cmp-long v0, v16, v1

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    move-object/from16 v1, v21

    goto :goto_3

    :cond_2
    :goto_2
    iget-object v0, v3, Lcom/mimax/ai/engine/Fetch$Info;->etag:Ljava/lang/String;
    :try_end_3
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_3 .. :try_end_3} :catch_f
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_3 .. :try_end_3} :catch_e
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    if-eqz v0, :cond_4

    move-object/from16 v1, v21

    .end local v21    # "et":Ljava/lang/String;
    .local v1, "et":Ljava/lang/String;
    if-eqz v1, :cond_5

    :try_start_4
    iget-object v0, v3, Lcom/mimax/ai/engine/Fetch$Info;->etag:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_5

    :cond_3
    :goto_3
    new-instance v0, Lcom/mimax/ai/engine/Fetch$Changed;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Fetch$Changed;-><init>()V

    .end local v6    # "buf":[B
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v8    # "k":I
    .end local v10    # "idx":I
    .end local v11    # "s":J
    .end local v13    # "e":J
    .end local v23    # "attempts":I
    .end local v24    # "pos":J
    .end local p0    # "stop":[Z
    .end local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local p2    # "pending":Ljava/util/List;
    .end local p3    # "cs":J
    .end local p5    # "total":J
    .end local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p9    # "active":Ljava/util/Set;
    .end local p10    # "ch":Ljava/nio/channels/FileChannel;
    .end local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .end local p13    # "done":[Z
    throw v0
    :try_end_4
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 268
    .end local v1    # "et":Ljava/lang/String;
    .end local v15    # "code":I
    .end local v16    # "t2":J
    .restart local v6    # "buf":[B
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v8    # "k":I
    .restart local v10    # "idx":I
    .restart local v11    # "s":J
    .restart local v13    # "e":J
    .restart local v23    # "attempts":I
    .restart local v24    # "pos":J
    .restart local p0    # "stop":[Z
    .restart local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local p2    # "pending":Ljava/util/List;
    .restart local p3    # "cs":J
    .restart local p5    # "total":J
    .restart local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p9    # "active":Ljava/util/Set;
    .restart local p10    # "ch":Ljava/nio/channels/FileChannel;
    .restart local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .restart local p13    # "done":[Z
    :catchall_0
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v8, p8

    move-object/from16 v12, p11

    goto/16 :goto_11

    .line 263
    :catch_0
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    move-object/from16 v12, p11

    goto/16 :goto_e

    .line 259
    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    :goto_4
    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v8, p8

    move-object/from16 v12, p11

    goto/16 :goto_10

    .line 247
    .restart local v15    # "code":I
    .restart local v16    # "t2":J
    .restart local v21    # "et":Ljava/lang/String;
    :cond_4
    move-object/from16 v1, v21

    .line 248
    .end local v21    # "et":Ljava/lang/String;
    .restart local v1    # "et":Ljava/lang/String;
    :cond_5
    :goto_5
    :try_start_5
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_5
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_5 .. :try_end_5} :catch_f
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_5 .. :try_end_5} :catch_e
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_9
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    move-object v2, v0

    move/from16 v21, v8

    move-wide/from16 v8, v24

    .line 250
    .end local v24    # "pos":J
    .local v2, "in":Ljava/io/InputStream;
    .local v8, "pos":J
    .local v21, "k":I
    :goto_6
    cmp-long v0, v8, v13

    if-gtz v0, :cond_b

    :try_start_6
    array-length v0, v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    move-object/from16 v22, v1

    .end local v1    # "et":Ljava/lang/String;
    .local v22, "et":Ljava/lang/String;
    int-to-long v0, v0

    sub-long v24, v13, v8

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    .end local v11    # "s":J
    .local v28, "s":J
    add-long v11, v24, v19

    :try_start_7
    invoke-static {v0, v1, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x0

    invoke-virtual {v2, v6, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    move v11, v0

    .local v11, "r":I
    if-lez v0, :cond_9

    .line 251
    aget-boolean v0, p0, v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-eqz v0, :cond_8

    .line 257
    if-eqz v2, :cond_6

    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_8 .. :try_end_8} :catch_5
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_7

    .line 268
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v11    # "r":I
    .end local v15    # "code":I
    .end local v16    # "t2":J
    .end local v22    # "et":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v12, p11

    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_11

    .line 263
    :catch_3
    move-exception v0

    move-object/from16 v12, p11

    goto/16 :goto_c

    .line 259
    :catch_4
    move-exception v0

    move-object/from16 v12, p11

    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_10

    :catch_5
    move-exception v0

    move-object/from16 v12, p11

    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_10

    .line 268
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local v11    # "r":I
    .restart local v15    # "code":I
    .restart local v16    # "t2":J
    .restart local v22    # "et":Ljava/lang/String;
    :cond_6
    :goto_7
    if-eqz v7, :cond_7

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 251
    :cond_7
    return-void

    .line 252
    :cond_8
    const/4 v1, 0x0

    :try_start_9
    invoke-static {v6, v1, v11}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    move-object/from16 v1, p10

    invoke-virtual {v1, v0, v8, v9}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 253
    int-to-long v0, v11

    add-long/2addr v8, v0

    .line 254
    int-to-long v0, v11

    move-object/from16 v12, p11

    :try_start_a
    invoke-virtual {v12, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 255
    const/16 v23, 0x0

    move-object/from16 v1, v22

    move-wide/from16 v11, v28

    goto :goto_6

    .line 248
    .end local v11    # "r":I
    :catchall_2
    move-exception v0

    goto :goto_8

    .line 250
    .restart local v11    # "r":I
    :cond_9
    move-object/from16 v12, p11

    goto :goto_b

    .line 248
    .end local v11    # "r":I
    :catchall_3
    move-exception v0

    move-object/from16 v12, p11

    :goto_8
    move-object v1, v0

    move-wide/from16 v24, v8

    goto :goto_9

    .end local v22    # "et":Ljava/lang/String;
    .end local v28    # "s":J
    .restart local v1    # "et":Ljava/lang/String;
    .local v11, "s":J
    :catchall_4
    move-exception v0

    move-object/from16 v22, v1

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    move-object/from16 v12, p11

    move-object v1, v0

    move-wide/from16 v24, v8

    .end local v1    # "et":Ljava/lang/String;
    .end local v8    # "pos":J
    .end local v11    # "s":J
    .restart local v22    # "et":Ljava/lang/String;
    .restart local v24    # "pos":J
    .restart local v28    # "s":J
    :goto_9
    if-eqz v2, :cond_a

    :try_start_b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_a

    :catchall_5
    move-exception v0

    move-object v8, v0

    :try_start_c
    invoke-virtual {v1, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v6    # "buf":[B
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v10    # "idx":I
    .end local v13    # "e":J
    .end local v21    # "k":I
    .end local v23    # "attempts":I
    .end local v24    # "pos":J
    .end local v28    # "s":J
    .end local p0    # "stop":[Z
    .end local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local p2    # "pending":Ljava/util/List;
    .end local p3    # "cs":J
    .end local p5    # "total":J
    .end local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p9    # "active":Ljava/util/Set;
    .end local p10    # "ch":Ljava/nio/channels/FileChannel;
    .end local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .end local p13    # "done":[Z
    :cond_a
    :goto_a
    throw v1
    :try_end_c
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_c .. :try_end_c} :catch_c
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_c .. :try_end_c} :catch_b
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_a
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    .line 250
    .end local v22    # "et":Ljava/lang/String;
    .restart local v1    # "et":Ljava/lang/String;
    .restart local v6    # "buf":[B
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v8    # "pos":J
    .restart local v10    # "idx":I
    .restart local v11    # "s":J
    .restart local v13    # "e":J
    .restart local v21    # "k":I
    .restart local v23    # "attempts":I
    .restart local p0    # "stop":[Z
    .restart local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local p2    # "pending":Ljava/util/List;
    .restart local p3    # "cs":J
    .restart local p5    # "total":J
    .restart local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p9    # "active":Ljava/util/Set;
    .restart local p10    # "ch":Ljava/nio/channels/FileChannel;
    .restart local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .restart local p13    # "done":[Z
    :cond_b
    move-object/from16 v22, v1

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    move-object/from16 v12, p11

    .line 257
    .end local v1    # "et":Ljava/lang/String;
    .end local v11    # "s":J
    .restart local v22    # "et":Ljava/lang/String;
    .restart local v28    # "s":J
    :goto_b
    if-eqz v2, :cond_c

    :try_start_d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_d .. :try_end_d} :catch_8
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_d .. :try_end_d} :catch_7
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_6
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_d

    .line 268
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v15    # "code":I
    .end local v16    # "t2":J
    .end local v22    # "et":Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_11

    .line 263
    :catch_6
    move-exception v0

    :goto_c
    move-wide/from16 v24, v8

    goto/16 :goto_e

    .line 259
    :catch_7
    move-exception v0

    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_10

    :catch_8
    move-exception v0

    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_10

    .line 258
    .restart local v15    # "code":I
    .restart local v16    # "t2":J
    .restart local v22    # "et":Ljava/lang/String;
    :cond_c
    :goto_d
    cmp-long v0, v8, v13

    if-lez v0, :cond_e

    .line 268
    .end local v15    # "code":I
    .end local v16    # "t2":J
    .end local v22    # "et":Ljava/lang/String;
    if-eqz v7, :cond_d

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 270
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    :cond_d
    move-wide/from16 v24, v8

    move-object/from16 v8, p8

    goto/16 :goto_f

    .line 258
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v15    # "code":I
    .restart local v16    # "t2":J
    .restart local v22    # "et":Ljava/lang/String;
    :cond_e
    :try_start_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0627\u062a\u0635\u0627\u0644 \u0645\u0628\u062a\u0648\u0631 \u0642\u0628\u0644 \u0646\u0647\u0627\u064a\u0629 \u0627\u0644\u062c\u0632\u0621"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v6    # "buf":[B
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v8    # "pos":J
    .end local v10    # "idx":I
    .end local v13    # "e":J
    .end local v21    # "k":I
    .end local v23    # "attempts":I
    .end local v28    # "s":J
    .end local p0    # "stop":[Z
    .end local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local p2    # "pending":Ljava/util/List;
    .end local p3    # "cs":J
    .end local p5    # "total":J
    .end local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p9    # "active":Ljava/util/Set;
    .end local p10    # "ch":Ljava/nio/channels/FileChannel;
    .end local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .end local p13    # "done":[Z
    throw v0
    :try_end_e
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_e .. :try_end_e} :catch_8
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_e .. :try_end_e} :catch_7
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_6
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 263
    .end local v15    # "code":I
    .end local v16    # "t2":J
    .end local v22    # "et":Ljava/lang/String;
    .restart local v6    # "buf":[B
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .local v8, "k":I
    .restart local v10    # "idx":I
    .restart local v11    # "s":J
    .restart local v13    # "e":J
    .restart local v23    # "attempts":I
    .restart local v24    # "pos":J
    .restart local p0    # "stop":[Z
    .restart local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local p2    # "pending":Ljava/util/List;
    .restart local p3    # "cs":J
    .restart local p5    # "total":J
    .restart local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p9    # "active":Ljava/util/Set;
    .restart local p10    # "ch":Ljava/nio/channels/FileChannel;
    .restart local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .restart local p13    # "done":[Z
    :catch_9
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    move-object/from16 v12, p11

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_e

    .line 244
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    .restart local v15    # "code":I
    :cond_f
    move/from16 v21, v8

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    move-object/from16 v12, p11

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    :try_start_f
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0633\u062a\u062c\u0627\u0628 \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u0627\u0644\u062e\u0637\u0623 HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v6    # "buf":[B
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v10    # "idx":I
    .end local v13    # "e":J
    .end local v21    # "k":I
    .end local v23    # "attempts":I
    .end local v24    # "pos":J
    .end local v28    # "s":J
    .end local p0    # "stop":[Z
    .end local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local p2    # "pending":Ljava/util/List;
    .end local p3    # "cs":J
    .end local p5    # "total":J
    .end local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p9    # "active":Ljava/util/Set;
    .end local p10    # "ch":Ljava/nio/channels/FileChannel;
    .end local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .end local p13    # "done":[Z
    throw v0

    .line 243
    .restart local v6    # "buf":[B
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v8    # "k":I
    .restart local v10    # "idx":I
    .restart local v11    # "s":J
    .restart local v13    # "e":J
    .restart local v23    # "attempts":I
    .restart local v24    # "pos":J
    .restart local p0    # "stop":[Z
    .restart local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local p2    # "pending":Ljava/util/List;
    .restart local p3    # "cs":J
    .restart local p5    # "total":J
    .restart local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p9    # "active":Ljava/util/Set;
    .restart local p10    # "ch":Ljava/nio/channels/FileChannel;
    .restart local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .restart local p13    # "done":[Z
    :cond_10
    move/from16 v21, v8

    move-wide/from16 v28, v11

    const-wide/16 v19, 0x1

    move-object/from16 v12, p11

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    new-instance v0, Lcom/mimax/ai/engine/Fetch$NoRange;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Fetch$NoRange;-><init>()V

    .end local v6    # "buf":[B
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v10    # "idx":I
    .end local v13    # "e":J
    .end local v21    # "k":I
    .end local v23    # "attempts":I
    .end local v24    # "pos":J
    .end local v28    # "s":J
    .end local p0    # "stop":[Z
    .end local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local p2    # "pending":Ljava/util/List;
    .end local p3    # "cs":J
    .end local p5    # "total":J
    .end local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p9    # "active":Ljava/util/Set;
    .end local p10    # "ch":Ljava/nio/channels/FileChannel;
    .end local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .end local p13    # "done":[Z
    throw v0
    :try_end_f
    .catch Lcom/mimax/ai/engine/Fetch$NoRange; {:try_start_f .. :try_end_f} :catch_c
    .catch Lcom/mimax/ai/engine/Fetch$Changed; {:try_start_f .. :try_end_f} :catch_b
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_a
    .catchall {:try_start_f .. :try_end_f} :catchall_c

    .line 263
    .end local v15    # "code":I
    .restart local v6    # "buf":[B
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v10    # "idx":I
    .restart local v13    # "e":J
    .restart local v21    # "k":I
    .restart local v23    # "attempts":I
    .restart local v24    # "pos":J
    .restart local v28    # "s":J
    .restart local p0    # "stop":[Z
    .restart local p1    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local p2    # "pending":Ljava/util/List;
    .restart local p3    # "cs":J
    .restart local p5    # "total":J
    .restart local p7    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p8    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p9    # "active":Ljava/util/Set;
    .restart local p10    # "ch":Ljava/nio/channels/FileChannel;
    .restart local p11    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p12    # "fail":Ljava/util/concurrent/atomic/AtomicReference;
    .restart local p13    # "done":[Z
    :catch_a
    move-exception v0

    goto/16 :goto_e

    .line 259
    :catch_b
    move-exception v0

    move-object/from16 v8, p8

    goto/16 :goto_10

    :catch_c
    move-exception v0

    move-object/from16 v8, p8

    goto/16 :goto_10

    .line 268
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catchall_7
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v12, p11

    move-object/from16 v8, p8

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_11

    .line 263
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catch_d
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-wide/from16 v19, v15

    move-object/from16 v12, p11

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto :goto_e

    .line 259
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catch_e
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v12, p11

    move-object/from16 v8, p8

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_10

    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catch_f
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v12, p11

    move-object/from16 v8, p8

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_10

    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    .restart local v27    # "conn":Ljava/net/HttpURLConnection;
    :catch_10
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v12, p11

    move-object/from16 v8, p8

    move-object/from16 v7, v27

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_10

    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catch_11
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v12, p11

    move-object/from16 v8, p8

    move-object/from16 v7, v27

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_10

    .line 268
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catchall_8
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v12, p11

    move-object/from16 v8, p8

    move-object/from16 v7, v27

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto/16 :goto_11

    .line 263
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catch_12
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-wide/from16 v19, v15

    move-object/from16 v12, p11

    move-object/from16 v7, v27

    .end local v8    # "k":I
    .end local v11    # "s":J
    .end local v27    # "conn":Ljava/net/HttpURLConnection;
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    :goto_e
    move-object v1, v0

    .line 264
    .local v1, "ex":Ljava/io/IOException;
    const/4 v2, 0x0

    :try_start_10
    aget-boolean v0, p0, v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_c

    if-eqz v0, :cond_12

    .line 268
    if-eqz v7, :cond_11

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 264
    :cond_11
    return-void

    .line 265
    :cond_12
    add-int/lit8 v2, v23, 0x1

    move-object/from16 v8, p8

    .end local v23    # "attempts":I
    .local v2, "attempts":I
    :try_start_11
    iget v0, v8, Lcom/mimax/ai/engine/Fetch$Opts;->retries:I
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    if-le v2, v0, :cond_14

    const/4 v9, 0x0

    :try_start_12
    invoke-static {v5, v9, v1}, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    const/4 v9, 0x0

    aput-boolean v26, p0, v9
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 268
    if-eqz v7, :cond_13

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 265
    :cond_13
    return-void

    .line 268
    .end local v1    # "ex":Ljava/io/IOException;
    :catchall_9
    move-exception v0

    move/from16 v23, v2

    goto/16 :goto_11

    .line 266
    .restart local v1    # "ex":Ljava/io/IOException;
    :cond_14
    const-wide/16 v15, 0xfa

    move-object v9, v1

    .end local v1    # "ex":Ljava/io/IOException;
    .local v9, "ex":Ljava/io/IOException;
    int-to-long v0, v2

    mul-long/2addr v0, v15

    move v11, v2

    .end local v2    # "attempts":I
    .local v11, "attempts":I
    const-wide/16 v2, 0xbb8

    :try_start_13
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_13} :catch_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    .line 268
    .end local v9    # "ex":Ljava/io/IOException;
    if-eqz v7, :cond_15

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 270
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    :cond_15
    move/from16 v23, v11

    .end local v11    # "attempts":I
    .restart local v23    # "attempts":I
    :goto_f
    move-object/from16 v9, p2

    move-wide/from16 v1, p5

    move-object/from16 v3, p7

    move-wide/from16 v15, v19

    move/from16 v8, v21

    move-wide/from16 v11, v28

    const/4 v7, 0x0

    goto/16 :goto_1

    .line 268
    .end local v23    # "attempts":I
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v11    # "attempts":I
    :catchall_a
    move-exception v0

    move/from16 v23, v11

    goto :goto_11

    .line 266
    .restart local v9    # "ex":Ljava/io/IOException;
    :catch_13
    move-exception v0

    .line 268
    .local v0, "ie":Ljava/lang/InterruptedException;
    if-eqz v7, :cond_16

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 266
    :cond_16
    return-void

    .line 268
    .end local v0    # "ie":Ljava/lang/InterruptedException;
    .end local v9    # "ex":Ljava/io/IOException;
    .end local v11    # "attempts":I
    .restart local v2    # "attempts":I
    :catchall_b
    move-exception v0

    move v11, v2

    move/from16 v23, v11

    .end local v2    # "attempts":I
    .restart local v11    # "attempts":I
    goto :goto_11

    .end local v11    # "attempts":I
    .restart local v23    # "attempts":I
    :catchall_c
    move-exception v0

    move-object/from16 v8, p8

    goto :goto_11

    .line 259
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .local v11, "s":J
    .restart local v27    # "conn":Ljava/net/HttpURLConnection;
    :catch_14
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v8, p8

    move-object/from16 v12, p11

    move-object/from16 v7, v27

    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    goto :goto_10

    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :catch_15
    move-exception v0

    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v8, p8

    move-object/from16 v12, p11

    move-object/from16 v7, v27

    .line 260
    .end local v8    # "k":I
    .end local v11    # "s":J
    .end local v27    # "conn":Ljava/net/HttpURLConnection;
    .local v0, "ex":Ljava/io/IOException;
    .restart local v7    # "conn":Ljava/net/HttpURLConnection;
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    :goto_10
    const/4 v1, 0x0

    :try_start_14
    invoke-static {v5, v1, v0}, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 261
    const/4 v1, 0x0

    aput-boolean v26, p0, v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    .line 268
    if-eqz v7, :cond_17

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 262
    :cond_17
    return-void

    .line 268
    .end local v0    # "ex":Ljava/io/IOException;
    :catchall_d
    move-exception v0

    :goto_11
    if-eqz v7, :cond_18

    invoke-interface {v4, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 269
    :cond_18
    throw v0

    .line 237
    .end local v7    # "conn":Ljava/net/HttpURLConnection;
    .end local v21    # "k":I
    .end local v28    # "s":J
    .restart local v8    # "k":I
    .restart local v11    # "s":J
    :cond_19
    move/from16 v21, v8

    move-wide/from16 v28, v11

    move-object/from16 v8, p8

    move-object/from16 v12, p11

    .line 271
    .end local v8    # "k":I
    .end local v11    # "s":J
    .restart local v21    # "k":I
    .restart local v28    # "s":J
    const/4 v1, 0x0

    aget-boolean v0, p0, v1

    if-eqz v0, :cond_1a

    return-void

    .line 272
    :cond_1a
    monitor-enter p13

    :try_start_15
    aput-boolean v26, p13, v10

    monitor-exit p13

    .line 273
    .end local v10    # "idx":I
    .end local v13    # "e":J
    .end local v21    # "k":I
    .end local v23    # "attempts":I
    .end local v24    # "pos":J
    .end local v28    # "s":J
    move-wide/from16 v1, p5

    move-object/from16 v3, p7

    goto/16 :goto_0

    .line 272
    .restart local v10    # "idx":I
    .restart local v13    # "e":J
    .restart local v21    # "k":I
    .restart local v23    # "attempts":I
    .restart local v24    # "pos":J
    .restart local v28    # "s":J
    :catchall_e
    move-exception v0

    monitor-exit p13
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_e

    throw v0

    .line 274
    .end local v10    # "idx":I
    .end local v13    # "e":J
    .end local v21    # "k":I
    .end local v23    # "attempts":I
    .end local v24    # "pos":J
    .end local v28    # "s":J
    :cond_1b
    move-object/from16 v8, p8

    move-object/from16 v12, p11

    return-void
.end method

.method static loadState(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;J[Z)J
    .locals 15
    .param p0, "st"    # Ljava/io/File;
    .param p1, "part"    # Ljava/io/File;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "info"    # Lcom/mimax/ai/engine/Fetch$Info;
    .param p4, "cs"    # J
    .param p6, "done"    # [Z

    .line 179
    move-object/from16 v1, p3

    move-wide/from16 v2, p4

    move-object/from16 v4, p6

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 180
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, v5}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object v0

    .line 181
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x7

    if-lt v5, v6, :cond_2

    const/4 v5, 0x0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "MMDL1"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v7, p2

    :try_start_1
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v6, 0x2

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    iget-wide v10, v1, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    cmp-long v6, v8, v10

    if-nez v6, :cond_3

    .line 182
    const/4 v6, 0x3

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v6, v8, v2

    if-nez v6, :cond_3

    const/4 v6, 0x4

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v8, v1, Lcom/mimax/ai/engine/Fetch$Info;->etag:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v6, 0x5

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v8, v1, Lcom/mimax/ai/engine/Fetch$Info;->lastModified:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 183
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v8

    iget-wide v10, v1, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    cmp-long v6, v8, v10

    if-nez v6, :cond_3

    const/4 v6, 0x6

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    array-length v9, v4

    if-ne v8, v9, :cond_3

    .line 184
    const-wide/16 v8, 0x0

    .line 185
    .local v8, "have":J
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_0
    array-length v11, v4

    if-ge v10, v11, :cond_1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/16 v12, 0x31

    if-ne v11, v12, :cond_0

    aput-boolean v5, v4, v10

    iget-wide v11, v1, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    int-to-long v13, v10

    mul-long/2addr v13, v2

    sub-long/2addr v11, v13

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    add-long/2addr v8, v11

    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 186
    .end local v10    # "i":I
    :cond_1
    return-wide v8

    .line 181
    .end local v8    # "have":J
    :cond_2
    move-object/from16 v7, p2

    .line 183
    :cond_3
    new-instance v5, Ljava/io/IOException;

    invoke-direct {v5}, Ljava/io/IOException;-><init>()V

    .end local p0    # "st":Ljava/io/File;
    .end local p1    # "part":Ljava/io/File;
    .end local p2    # "url":Ljava/lang/String;
    .end local p3    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p4    # "cs":J
    .end local p6    # "done":[Z
    throw v5

    .line 179
    .end local v0    # "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p0    # "st":Ljava/io/File;
    .restart local p1    # "part":Ljava/io/File;
    .restart local p2    # "url":Ljava/lang/String;
    .restart local p3    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p4    # "cs":J
    .restart local p6    # "done":[Z
    :cond_4
    move-object/from16 v7, p2

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    .end local p0    # "st":Ljava/io/File;
    .end local p1    # "part":Ljava/io/File;
    .end local p2    # "url":Ljava/lang/String;
    .end local p3    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p4    # "cs":J
    .end local p6    # "done":[Z
    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 187
    .restart local p0    # "st":Ljava/io/File;
    .restart local p1    # "part":Ljava/io/File;
    .restart local p2    # "url":Ljava/lang/String;
    .restart local p3    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p4    # "cs":J
    .restart local p6    # "done":[Z
    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    move-object/from16 v7, p2

    .line 188
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 189
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 190
    const-wide/16 v5, 0x0

    return-wide v5
.end method

.method static multi(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;
    .locals 40
    .param p0, "origUrl"    # Ljava/lang/String;
    .param p1, "info"    # Lcom/mimax/ai/engine/Fetch$Info;
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "part"    # Ljava/io/File;
    .param p4, "st"    # Ljava/io/File;
    .param p5, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .param p6, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p7, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    move-object/from16 v8, p3

    move-object/from16 v15, p5

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    move-object/from16 v12, p1

    iget-wide v9, v12, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    .line 208
    .local v9, "total":J
    iget v0, v15, Lcom/mimax/ai/engine/Fetch$Opts;->connections:I

    int-to-long v0, v0

    const-wide/16 v2, 0x4

    mul-long/2addr v0, v2

    add-long/2addr v0, v9

    const-wide/16 v4, 0x1

    sub-long/2addr v0, v4

    iget v6, v15, Lcom/mimax/ai/engine/Fetch$Opts;->connections:I

    int-to-long v6, v6

    mul-long/2addr v6, v2

    div-long/2addr v0, v6

    const-wide/32 v2, 0x800000

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v24

    .line 209
    .local v24, "cs":J
    add-long v0, v9, v24

    sub-long/2addr v0, v4

    div-long v0, v0, v24

    long-to-int v11, v0

    .line 210
    .local v11, "chunks":I
    new-array v7, v11, [Z

    .line 211
    .local v7, "done":[Z
    move-object/from16 v1, p4

    move-object/from16 v2, p3

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-wide/from16 v5, v24

    move-object/from16 v26, v7

    .end local v7    # "done":[Z
    .local v26, "done":[Z
    invoke-static/range {v1 .. v7}, Lcom/mimax/ai/engine/Fetch;->loadState(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;J[Z)J

    move-result-wide v6

    .line 212
    .local v6, "have":J
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 213
    .local v4, "dir":Ljava/io/File;
    sub-long v0, v9, v6

    invoke-static {v4, v0, v1}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 214
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "rw"

    invoke-direct {v0, v8, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 215
    .local v5, "raf":Ljava/io/RandomAccessFile;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 216
    .local v3, "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v11, :cond_1

    aget-boolean v1, v26, v0

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 217
    .end local v0    # "i":I
    :cond_1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    move v2, v11

    .end local v11    # "chunks":I
    .local v2, "chunks":I
    move-object v11, v0

    .line 218
    .local v11, "next":Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    move-object/from16 v21, v0

    .line 219
    .local v21, "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    new-instance v22, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct/range {v22 .. v22}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 220
    .local v22, "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    const/4 v1, 0x1

    new-array v0, v1, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    move-object/from16 v28, v0

    .line 221
    .local v28, "stop":[Z
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v29

    .line 222
    .local v29, "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    const/16 v30, 0x0

    .line 224
    .local v30, "finished":Z
    :try_start_0
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_11

    cmp-long v0, v16, v9

    if-eqz v0, :cond_2

    :try_start_1
    invoke-virtual {v5, v9, v10}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 301
    :catchall_0
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v23, v4

    move-object/from16 v27, v5

    move-wide/from16 v35, v6

    move-object/from16 v32, v11

    move-object v7, v13

    move-object v1, v14

    move-object/from16 v3, p2

    move-wide v13, v9

    move v9, v2

    goto/16 :goto_13

    .line 225
    :cond_2
    :goto_1
    :try_start_2
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    move-object/from16 v31, v0

    .line 226
    .local v31, "ch":Ljava/nio/channels/FileChannel;
    iget v0, v15, Lcom/mimax/ai/engine/Fetch$Opts;->connections:I

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_11

    move/from16 v33, v2

    const/4 v2, 0x1

    .end local v2    # "chunks":I
    .local v33, "chunks":I
    :try_start_3
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    move/from16 v34, v0

    .line 227
    .local v34, "nThreads":I
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    move/from16 v0, v34

    :goto_2
    new-array v0, v0, [Ljava/lang/Thread;

    move-object v2, v0

    .line 228
    .local v2, "ts":[Ljava/lang/Thread;
    const/4 v0, 0x0

    .local v0, "t":I
    :goto_3
    array-length v1, v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_10

    if-ge v0, v1, :cond_4

    .line 229
    :try_start_4
    new-instance v1, Ljava/lang/Thread;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 v35, v4

    .end local v4    # "dir":Ljava/io/File;
    .local v35, "dir":Ljava/io/File;
    :try_start_5
    new-instance v4, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-wide/from16 v36, v9

    .end local v9    # "total":J
    .local v36, "total":J
    move-object v9, v4

    move-object/from16 v10, v28

    move-object v12, v3

    move-wide/from16 v38, v6

    move-object v7, v13

    move-object v6, v14

    .end local v6    # "have":J
    .local v38, "have":J
    move-wide/from16 v13, v24

    move-wide/from16 v15, v36

    move-object/from16 v17, p1

    move-object/from16 v18, p5

    move-object/from16 v19, v29

    move-object/from16 v20, v31

    move-object/from16 v23, v26

    :try_start_6
    invoke-direct/range {v9 .. v23}, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;-><init>([ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;JJLcom/mimax/ai/engine/Fetch$Info;Lcom/mimax/ai/engine/Fetch$Opts;Ljava/util/Set;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicReference;[Z)V

    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    aput-object v1, v2, v0

    .line 275
    aget-object v1, v2, v0

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 276
    aget-object v1, v2, v0

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 228
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v12, p1

    move-object/from16 v15, p5

    move-object v14, v6

    move-object v13, v7

    move-object/from16 v4, v35

    move-wide/from16 v9, v36

    move-wide/from16 v6, v38

    goto :goto_3

    .line 301
    .end local v0    # "t":I
    .end local v2    # "ts":[Ljava/lang/Thread;
    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .end local v34    # "nThreads":I
    :catchall_1
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v13, v36

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    goto/16 :goto_13

    .end local v36    # "total":J
    .end local v38    # "have":J
    .restart local v6    # "have":J
    .restart local v9    # "total":J
    :catchall_2
    move-exception v0

    move-wide/from16 v38, v6

    move-wide/from16 v36, v9

    move-object v7, v13

    move-object v6, v14

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v13, v36

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    .end local v6    # "have":J
    .end local v9    # "total":J
    .restart local v36    # "total":J
    .restart local v38    # "have":J
    goto/16 :goto_13

    .end local v35    # "dir":Ljava/io/File;
    .end local v36    # "total":J
    .end local v38    # "have":J
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v6    # "have":J
    .restart local v9    # "total":J
    :catchall_3
    move-exception v0

    move-object/from16 v35, v4

    move-wide/from16 v38, v6

    move-wide/from16 v36, v9

    move-object v7, v13

    move-object v6, v14

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v13, v36

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    .end local v4    # "dir":Ljava/io/File;
    .end local v6    # "have":J
    .end local v9    # "total":J
    .restart local v35    # "dir":Ljava/io/File;
    .restart local v36    # "total":J
    .restart local v38    # "have":J
    goto/16 :goto_13

    .line 228
    .end local v35    # "dir":Ljava/io/File;
    .end local v36    # "total":J
    .end local v38    # "have":J
    .restart local v0    # "t":I
    .restart local v2    # "ts":[Ljava/lang/Thread;
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v6    # "have":J
    .restart local v9    # "total":J
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v34    # "nThreads":I
    :cond_4
    move-object/from16 v35, v4

    move-wide/from16 v38, v6

    move-wide/from16 v36, v9

    move-object v7, v13

    move-object v6, v14

    .line 278
    .end local v0    # "t":I
    .end local v4    # "dir":Ljava/io/File;
    .end local v6    # "have":J
    .end local v9    # "total":J
    .restart local v35    # "dir":Ljava/io/File;
    .restart local v36    # "total":J
    .restart local v38    # "have":J
    :try_start_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    move-wide v9, v0

    .line 280
    .local v9, "lastSave":J
    :goto_4
    const/4 v0, 0x0

    .line 281
    .local v0, "alive":Z
    array-length v1, v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_f

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v1, :cond_6

    :try_start_8
    aget-object v12, v2, v4

    .local v12, "t":Ljava/lang/Thread;
    invoke-virtual {v12}, Ljava/lang/Thread;->isAlive()Z

    move-result v13
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-eqz v13, :cond_5

    const/4 v0, 0x1

    move v12, v0

    goto :goto_6

    .end local v12    # "t":Ljava/lang/Thread;
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_6
    move v12, v0

    .line 282
    .end local v0    # "alive":Z
    .local v12, "alive":Z
    :goto_6
    if-eqz v7, :cond_7

    :try_start_9
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move-wide/from16 v13, v36

    .end local v36    # "total":J
    .local v13, "total":J
    :try_start_a
    invoke-static {v0, v1, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-interface {v7, v0, v1, v13, v14}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    goto :goto_7

    .line 301
    .end local v2    # "ts":[Ljava/lang/Thread;
    .end local v9    # "lastSave":J
    .end local v12    # "alive":Z
    .end local v13    # "total":J
    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .end local v34    # "nThreads":I
    .restart local v36    # "total":J
    :catchall_4
    move-exception v0

    move-wide/from16 v13, v36

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    .end local v36    # "total":J
    .restart local v13    # "total":J
    goto/16 :goto_13

    .line 282
    .end local v13    # "total":J
    .restart local v2    # "ts":[Ljava/lang/Thread;
    .restart local v9    # "lastSave":J
    .restart local v12    # "alive":Z
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v34    # "nThreads":I
    .restart local v36    # "total":J
    :cond_7
    move-wide/from16 v13, v36

    .line 283
    .end local v36    # "total":J
    .restart local v13    # "total":J
    :goto_7
    if-eqz v6, :cond_8

    iget-boolean v0, v6, Lcom/mimax/ai/engine/Io$Cancel;->cancelled:Z

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    aget-boolean v0, v28, v1

    if-nez v0, :cond_8

    const/4 v4, 0x1

    aput-boolean v4, v28, v1

    invoke-interface/range {v29 .. v29}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    .local v1, "h":Ljava/net/HttpURLConnection;
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .end local v1    # "h":Ljava/net/HttpURLConnection;
    goto :goto_8

    .line 301
    .end local v2    # "ts":[Ljava/lang/Thread;
    .end local v9    # "lastSave":J
    .end local v12    # "alive":Z
    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .end local v34    # "nThreads":I
    :catchall_5
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    goto/16 :goto_13

    .line 283
    .restart local v2    # "ts":[Ljava/lang/Thread;
    .restart local v9    # "lastSave":J
    .restart local v12    # "alive":Z
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v34    # "nThreads":I
    :cond_8
    const/4 v4, 0x1

    .line 284
    :cond_9
    if-nez v12, :cond_a

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-wide/from16 v18, v9

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    const/4 v11, 0x0

    move-object v10, v2

    goto/16 :goto_c

    .line 285
    :cond_a
    const/4 v1, 0x0

    :try_start_b
    aget-boolean v0, v28, v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_e

    if-eqz v0, :cond_b

    :try_start_c
    invoke-interface/range {v29 .. v29}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/net/HttpURLConnection;

    .local v15, "h":Ljava/net/HttpURLConnection;
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .end local v15    # "h":Ljava/net/HttpURLConnection;
    goto :goto_9

    .line 286
    :cond_b
    :try_start_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_e

    .line 287
    .local v15, "now":J
    sub-long v17, v15, v9

    const-wide/16 v19, 0x3e8

    cmp-long v0, v17, v19

    if-lez v0, :cond_c

    :try_start_e
    monitor-enter v26
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :try_start_f
    invoke-virtual/range {v26 .. v26}, [Z->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    move/from16 v17, v4

    move v4, v1

    move-object/from16 v1, p4

    move-wide/from16 v18, v9

    move/from16 v9, v33

    move-object v10, v2

    .end local v2    # "ts":[Ljava/lang/Thread;
    .end local v33    # "chunks":I
    .local v9, "chunks":I
    .local v10, "ts":[Ljava/lang/Thread;
    .local v18, "lastSave":J
    move-object/from16 v2, p0

    move-object/from16 v20, v3

    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .local v20, "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    move-object/from16 v3, p1

    move-object/from16 v27, v5

    move-object/from16 v32, v11

    move-object/from16 v23, v35

    move v11, v4

    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "dir":Ljava/io/File;
    .local v23, "dir":Ljava/io/File;
    .local v27, "raf":Ljava/io/RandomAccessFile;
    .local v32, "next":Ljava/util/concurrent/atomic/AtomicInteger;
    move-wide/from16 v4, v24

    move-wide/from16 v35, v38

    .end local v38    # "have":J
    .local v35, "have":J
    move-object v6, v0

    :try_start_10
    invoke-static/range {v1 .. v6}, Lcom/mimax/ai/engine/Fetch;->saveState(Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;J[Z)V

    monitor-exit v26

    move-wide v0, v15

    move-wide/from16 v18, v0

    .end local v18    # "lastSave":J
    .local v0, "lastSave":J
    goto :goto_b

    .end local v0    # "lastSave":J
    .end local v10    # "ts":[Ljava/lang/Thread;
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v2    # "ts":[Ljava/lang/Thread;
    .restart local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v5    # "raf":Ljava/io/RandomAccessFile;
    .local v9, "lastSave":J
    .restart local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v33    # "chunks":I
    .local v35, "dir":Ljava/io/File;
    .restart local v38    # "have":J
    :catchall_6
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-wide/from16 v18, v9

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    move-object v10, v2

    .end local v2    # "ts":[Ljava/lang/Thread;
    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v33    # "chunks":I
    .end local v38    # "have":J
    .local v9, "chunks":I
    .restart local v10    # "ts":[Ljava/lang/Thread;
    .restart local v18    # "lastSave":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .local v35, "have":J
    :goto_a
    monitor-exit v26
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :try_start_11
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_d

    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_7
    move-exception v0

    goto :goto_a

    .line 301
    .end local v9    # "chunks":I
    .end local v10    # "ts":[Ljava/lang/Thread;
    .end local v12    # "alive":Z
    .end local v15    # "now":J
    .end local v18    # "lastSave":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v34    # "nThreads":I
    .restart local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v5    # "raf":Ljava/io/RandomAccessFile;
    .restart local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v33    # "chunks":I
    .local v35, "dir":Ljava/io/File;
    .restart local v38    # "have":J
    :catchall_8
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    move-object/from16 v1, p7

    goto/16 :goto_12

    .line 287
    .restart local v2    # "ts":[Ljava/lang/Thread;
    .local v9, "lastSave":J
    .restart local v12    # "alive":Z
    .restart local v15    # "now":J
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v34    # "nThreads":I
    :cond_c
    move-object/from16 v20, v3

    move/from16 v17, v4

    move-object/from16 v27, v5

    move-wide/from16 v18, v9

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    move v11, v1

    move-object v10, v2

    .line 288
    .end local v2    # "ts":[Ljava/lang/Thread;
    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v33    # "chunks":I
    .end local v38    # "have":J
    .local v9, "chunks":I
    .restart local v10    # "ts":[Ljava/lang/Thread;
    .restart local v18    # "lastSave":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .local v35, "have":J
    :goto_b
    const-wide/16 v0, 0x78

    :try_start_12
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    .line 289
    .end local v12    # "alive":Z
    .end local v15    # "now":J
    move-object/from16 v6, p7

    move/from16 v33, v9

    move-object v2, v10

    move-wide/from16 v9, v18

    move-object/from16 v3, v20

    move-object/from16 v5, v27

    move-object/from16 v11, v32

    move-wide/from16 v38, v35

    move-wide/from16 v36, v13

    move-object/from16 v35, v23

    goto/16 :goto_4

    .line 288
    .restart local v12    # "alive":Z
    .restart local v15    # "now":J
    :catch_0
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .local v0, "ie":Ljava/lang/InterruptedException;
    :try_start_13
    aput-boolean v17, v28, v11

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 290
    .end local v0    # "ie":Ljava/lang/InterruptedException;
    .end local v12    # "alive":Z
    .end local v15    # "now":J
    :goto_c
    array-length v1, v10

    move v2, v11

    :goto_d
    if-ge v2, v1, :cond_d

    aget-object v0, v10, v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_d

    move-object v3, v0

    .local v3, "t":Ljava/lang/Thread;
    const-wide/16 v4, 0xbb8

    :try_start_14
    invoke-virtual {v3, v4, v5}, Ljava/lang/Thread;->join(J)V
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_14} :catch_1
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    goto :goto_e

    :catch_1
    move-exception v0

    move-object v4, v0

    move-object v0, v4

    .restart local v0    # "ie":Ljava/lang/InterruptedException;
    :try_start_15
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    .end local v0    # "ie":Ljava/lang/InterruptedException;
    .end local v3    # "t":Ljava/lang/Thread;
    :goto_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 291
    :cond_d
    monitor-enter v26
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    :try_start_16
    invoke-virtual/range {v26 .. v26}, [Z->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [Z

    move-object/from16 v1, p4

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-wide/from16 v4, v24

    invoke-static/range {v1 .. v6}, Lcom/mimax/ai/engine/Fetch;->saveState(Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;J[Z)V

    monitor-exit v26
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    .line 292
    move-object/from16 v1, p7

    if-eqz v1, :cond_f

    :try_start_17
    iget-boolean v0, v1, Lcom/mimax/ai/engine/Io$Cancel;->cancelled:Z

    if-nez v0, :cond_e

    goto :goto_f

    :cond_e
    new-instance v0, Lcom/mimax/ai/engine/Io$CancelledException;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Io$CancelledException;-><init>()V

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0

    .line 293
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_f
    :goto_f
    invoke-virtual/range {v22 .. v22}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/IOException;

    .line 294
    .local v0, "f":Ljava/io/IOException;
    instance-of v2, v0, Lcom/mimax/ai/engine/Fetch$NoRange;

    if-nez v2, :cond_16

    .line 295
    instance-of v2, v0, Lcom/mimax/ai/engine/Fetch$Changed;

    if-nez v2, :cond_15

    .line 296
    if-nez v0, :cond_14

    .line 297
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    if-ge v2, v9, :cond_11

    aget-boolean v3, v26, v2

    if-eqz v3, :cond_10

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_10
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062a\u0646\u0632\u064a\u0644 \u0646\u0627\u0642\u0635: \u0627\u0644\u062c\u0632\u0621 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0644\u0645 \u064a\u0643\u062a\u0645\u0644"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v3

    .line 298
    .end local v2    # "i":I
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_11
    move-object/from16 v2, v31

    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .local v2, "ch":Ljava/nio/channels/FileChannel;
    invoke-virtual {v2, v11}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_9

    .line 299
    const/4 v0, 0x1

    .line 301
    .end local v2    # "ch":Ljava/nio/channels/FileChannel;
    .end local v10    # "ts":[Ljava/lang/Thread;
    .end local v18    # "lastSave":J
    .end local v30    # "finished":Z
    .end local v34    # "nThreads":I
    .local v0, "finished":Z
    invoke-virtual/range {v27 .. v27}, Ljava/io/RandomAccessFile;->close()V

    .line 302
    nop

    .line 303
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v2, v2, v13

    if-nez v2, :cond_13

    .line 304
    if-eqz v7, :cond_12

    invoke-interface {v7, v13, v14, v13, v14}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    .line 305
    :cond_12
    move-object/from16 v3, p2

    invoke-static {v8, v3}, Lcom/mimax/ai/engine/Fetch;->finish(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 306
    .local v2, "out":Ljava/io/File;
    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->delete()Z

    .line 307
    return-object v2

    .line 303
    .end local v2    # "out":Ljava/io/File;
    :cond_13
    move-object/from16 v3, p2

    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0628\u062d\u062c\u0645 \u0645\u062e\u062a\u0644\u0641: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0645\u0646 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 296
    .local v0, "f":Ljava/io/IOException;
    .restart local v10    # "ts":[Ljava/lang/Thread;
    .restart local v18    # "lastSave":J
    .restart local v30    # "finished":Z
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v34    # "nThreads":I
    :cond_14
    move-object/from16 v3, p2

    move-object/from16 v2, v31

    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .local v2, "ch":Ljava/nio/channels/FileChannel;
    :try_start_18
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0628\u0639\u062f \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " (\u064a\u0645\u0643\u0646 \u0627\u0644\u0627\u0633\u062a\u0626\u0646\u0627\u0641 \u0644\u0627\u062d\u0642\u0627\u064b)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v4

    .line 295
    .end local v2    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_15
    move-object/from16 v3, p2

    move-object/from16 v2, v31

    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v2    # "ch":Ljava/nio/channels/FileChannel;
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->delete()Z

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0

    .line 294
    .end local v2    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_16
    move-object/from16 v3, p2

    move-object/from16 v2, v31

    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v2    # "ch":Ljava/nio/channels/FileChannel;
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->delete()Z

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    .line 301
    .end local v0    # "f":Ljava/io/IOException;
    .end local v2    # "ch":Ljava/nio/channels/FileChannel;
    .end local v10    # "ts":[Ljava/lang/Thread;
    .end local v18    # "lastSave":J
    .end local v34    # "nThreads":I
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_9
    move-exception v0

    move-object/from16 v3, p2

    goto/16 :goto_13

    .line 291
    .restart local v10    # "ts":[Ljava/lang/Thread;
    .restart local v18    # "lastSave":J
    .restart local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v34    # "nThreads":I
    :catchall_a
    move-exception v0

    move-object/from16 v3, p2

    move-object/from16 v1, p7

    move-object/from16 v2, v31

    .end local v31    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v2    # "ch":Ljava/nio/channels/FileChannel;
    :goto_11
    :try_start_19
    monitor-exit v26
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v24    # "cs":J
    .end local v26    # "done":[Z
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v28    # "stop":[Z
    .end local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .end local v30    # "finished":Z
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .end local p0    # "origUrl":Ljava/lang/String;
    .end local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p2    # "dest":Ljava/io/File;
    .end local p3    # "part":Ljava/io/File;
    .end local p4    # "st":Ljava/io/File;
    .end local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :try_start_1a
    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_b

    .line 301
    .end local v2    # "ch":Ljava/nio/channels/FileChannel;
    .end local v10    # "ts":[Ljava/lang/Thread;
    .end local v18    # "lastSave":J
    .end local v34    # "nThreads":I
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v21    # "doneBytes":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v22    # "fail":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<Ljava/io/IOException;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v24    # "cs":J
    .restart local v26    # "done":[Z
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v28    # "stop":[Z
    .restart local v29    # "active":Ljava/util/Set;, "Ljava/util/Set<Ljava/net/HttpURLConnection;>;"
    .restart local v30    # "finished":Z
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    .restart local p0    # "origUrl":Ljava/lang/String;
    .restart local p1    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p2    # "dest":Ljava/io/File;
    .restart local p3    # "part":Ljava/io/File;
    .restart local p4    # "st":Ljava/io/File;
    .restart local p5    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p6    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p7    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_b
    move-exception v0

    goto/16 :goto_13

    .line 291
    .restart local v2    # "ch":Ljava/nio/channels/FileChannel;
    .restart local v10    # "ts":[Ljava/lang/Thread;
    .restart local v18    # "lastSave":J
    .restart local v34    # "nThreads":I
    :catchall_c
    move-exception v0

    goto :goto_11

    .line 301
    .end local v2    # "ch":Ljava/nio/channels/FileChannel;
    .end local v10    # "ts":[Ljava/lang/Thread;
    .end local v18    # "lastSave":J
    .end local v34    # "nThreads":I
    :catchall_d
    move-exception v0

    move-object/from16 v3, p2

    move-object/from16 v1, p7

    goto :goto_13

    .end local v9    # "chunks":I
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .local v3, "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v5    # "raf":Ljava/io/RandomAccessFile;
    .restart local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v33    # "chunks":I
    .local v35, "dir":Ljava/io/File;
    .restart local v38    # "have":J
    :catchall_e
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v33    # "chunks":I
    .end local v38    # "have":J
    .restart local v9    # "chunks":I
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .local v35, "have":J
    :goto_12
    goto :goto_13

    .end local v9    # "chunks":I
    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v5    # "raf":Ljava/io/RandomAccessFile;
    .restart local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v33    # "chunks":I
    .local v35, "dir":Ljava/io/File;
    .restart local v36    # "total":J
    .restart local v38    # "have":J
    :catchall_f
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v27, v5

    move-object v1, v6

    move-object/from16 v32, v11

    move/from16 v9, v33

    move-object/from16 v23, v35

    move-wide/from16 v13, v36

    move-wide/from16 v35, v38

    move-object/from16 v3, p2

    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v33    # "chunks":I
    .end local v36    # "total":J
    .end local v38    # "have":J
    .restart local v9    # "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .local v35, "have":J
    goto :goto_13

    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .restart local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "raf":Ljava/io/RandomAccessFile;
    .restart local v6    # "have":J
    .local v9, "total":J
    .restart local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v33    # "chunks":I
    :catchall_10
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v23, v4

    move-object/from16 v27, v5

    move-wide/from16 v35, v6

    move-object/from16 v32, v11

    move-object v7, v13

    move-object v1, v14

    move-object/from16 v3, p2

    move-wide v13, v9

    move/from16 v9, v33

    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v6    # "have":J
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v33    # "chunks":I
    .local v9, "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    goto :goto_13

    .end local v13    # "total":J
    .end local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v23    # "dir":Ljava/io/File;
    .end local v27    # "raf":Ljava/io/RandomAccessFile;
    .end local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .end local v35    # "have":J
    .local v2, "chunks":I
    .restart local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "raf":Ljava/io/RandomAccessFile;
    .restart local v6    # "have":J
    .local v9, "total":J
    .restart local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    :catchall_11
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v23, v4

    move-object/from16 v27, v5

    move-wide/from16 v35, v6

    move-object/from16 v32, v11

    move-object v7, v13

    move-object v1, v14

    move-object/from16 v3, p2

    move-wide v13, v9

    move v9, v2

    .end local v2    # "chunks":I
    .end local v3    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "raf":Ljava/io/RandomAccessFile;
    .end local v6    # "have":J
    .end local v11    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .local v9, "chunks":I
    .restart local v13    # "total":J
    .restart local v20    # "pending":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v23    # "dir":Ljava/io/File;
    .restart local v27    # "raf":Ljava/io/RandomAccessFile;
    .restart local v32    # "next":Ljava/util/concurrent/atomic/AtomicInteger;
    .restart local v35    # "have":J
    :goto_13
    invoke-virtual/range {v27 .. v27}, Ljava/io/RandomAccessFile;->close()V

    .line 302
    throw v0
.end method

.method static nameOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "cd"    # Ljava/lang/String;
    .param p1, "url"    # Ljava/lang/String;

    .line 70
    const/4 v0, 0x0

    .line 71
    .local v0, "n":Ljava/lang/String;
    const-string v1, "UTF-8"

    const-string v2, "%2B"

    const-string v3, "+"

    const/4 v4, 0x1

    if-eqz p0, :cond_1

    .line 72
    const-string v5, "filename\\*\\s*=\\s*[^\']*\'\'([^;]+)"

    const/4 v6, 0x2

    invoke-static {v5, v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 73
    .local v5, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_0

    :try_start_0
    invoke-virtual {v5, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v7

    goto :goto_0

    :catch_0
    move-exception v7

    .local v7, "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    .line 74
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    if-nez v0, :cond_1

    .line 75
    const-string v7, "filename\\s*=\\s*\"?([^\";]+)\"?"

    invoke-static {v7, v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 76
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 79
    .end local v5    # "m":Ljava/util/regex/Matcher;
    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 81
    :cond_2
    :try_start_1
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 82
    .local v5, "p":Ljava/lang/String;
    const/16 v6, 0x2f

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    .line 83
    .end local v5    # "p":Ljava/lang/String;
    goto :goto_1

    :catch_1
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v0, ""

    .line 85
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3
    :goto_1
    const-string v1, "[\\\\/:*?\"<>|\\x00-\\x1f]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "download"

    goto :goto_2

    :cond_4
    move-object v1, v0

    :goto_2
    return-object v1
.end method

.method static open(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;JJ)Ljava/net/HttpURLConnection;
    .locals 5
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .param p2, "from"    # J
    .param p4, "to"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 52
    .local v0, "c":Ljava/net/HttpURLConnection;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 53
    iget v1, p1, Lcom/mimax/ai/engine/Fetch$Opts;->connectTimeout:I

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 54
    iget v1, p1, Lcom/mimax/ai/engine/Fetch$Opts;->readTimeout:I

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 55
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 13) MiMaxAi"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object v1, p1, Lcom/mimax/ai/engine/Fetch$Opts;->headers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .local v2, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .end local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 58
    :cond_0
    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-ltz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    cmp-long v1, p4, v1

    if-ltz v1, :cond_1

    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Range"

    invoke-virtual {v0, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_2
    return-object v0
.end method

.method public static probe(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;)Lcom/mimax/ai/engine/Fetch$Info;
    .locals 10
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    move-object v0, p0

    .line 92
    .local v0, "cur":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "hop":I
    :goto_0
    iget v2, p1, Lcom/mimax/ai/engine/Fetch$Opts;->maxRedirects:I

    const-string v8, ")"

    if-gt v1, v2, :cond_7

    .line 93
    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object v2, v0

    move-object v3, p1

    invoke-static/range {v2 .. v7}, Lcom/mimax/ai/engine/Fetch;->open(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;JJ)Ljava/net/HttpURLConnection;

    move-result-object v2

    .line 95
    .local v2, "c":Ljava/net/HttpURLConnection;
    :try_start_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 96
    .local v3, "code":I
    const/16 v4, 0x12c

    if-lt v3, v4, :cond_1

    const/16 v4, 0x190

    if-ge v3, v4, :cond_1

    const/16 v4, 0x130

    if-eq v3, v4, :cond_1

    .line 97
    const-string v4, "Location"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 98
    .local v4, "loc":Ljava/lang/String;
    if-eqz v4, :cond_0

    .line 99
    new-instance v5, Ljava/net/URL;

    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v5

    .line 113
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 100
    nop

    .line 92
    .end local v2    # "c":Ljava/net/HttpURLConnection;
    .end local v3    # "code":I
    .end local v4    # "loc":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 98
    .restart local v2    # "c":Ljava/net/HttpURLConnection;
    .restart local v3    # "code":I
    .restart local v4    # "loc":Ljava/lang/String;
    :cond_0
    :try_start_1
    new-instance v5, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062a\u062d\u0648\u064a\u0644 \u0628\u0644\u0627 \u0639\u0646\u0648\u0627\u0646 \u0648\u062c\u0647\u0629 (HTTP "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "cur":Ljava/lang/String;
    .end local v1    # "hop":I
    .end local v2    # "c":Ljava/net/HttpURLConnection;
    .end local p0    # "url":Ljava/lang/String;
    .end local p1    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    throw v5

    .line 102
    .end local v4    # "loc":Ljava/lang/String;
    .restart local v0    # "cur":Ljava/lang/String;
    .restart local v1    # "hop":I
    .restart local v2    # "c":Ljava/net/HttpURLConnection;
    .restart local p0    # "url":Ljava/lang/String;
    .restart local p1    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    :cond_1
    new-instance v4, Lcom/mimax/ai/engine/Fetch$Info;

    invoke-direct {v4}, Lcom/mimax/ai/engine/Fetch$Info;-><init>()V

    .line 103
    .local v4, "i":Lcom/mimax/ai/engine/Fetch$Info;
    iput-object v0, v4, Lcom/mimax/ai/engine/Fetch$Info;->finalUrl:Ljava/lang/String;

    .line 104
    const-string v5, "ETag"

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Fetch$Info;->etag:Ljava/lang/String;

    .line 105
    const-string v5, "Last-Modified"

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Fetch$Info;->lastModified:Ljava/lang/String;

    .line 106
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Fetch$Info;->mime:Ljava/lang/String;

    .line 107
    const-string v5, "Content-Disposition"

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lcom/mimax/ai/engine/Fetch;->nameOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Fetch$Info;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    const/16 v5, 0xce

    const-string v6, "Content-Range"

    const/4 v7, 0x1

    if-ne v3, v5, :cond_2

    :try_start_2
    iput-boolean v7, v4, Lcom/mimax/ai/engine/Fetch$Info;->ranges:Z

    invoke-virtual {v2, v6}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mimax/ai/engine/Fetch;->totalFrom(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    goto :goto_2

    .line 109
    :cond_2
    const/16 v5, 0xc8

    const-wide/16 v8, 0x0

    if-ne v3, v5, :cond_4

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v5

    .local v5, "l":J
    cmp-long v7, v5, v8

    if-gez v7, :cond_3

    const-wide/16 v7, -0x1

    goto :goto_1

    :cond_3
    move-wide v7, v5

    :goto_1
    iput-wide v7, v4, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    .end local v5    # "l":J
    goto :goto_2

    .line 110
    :cond_4
    const/16 v5, 0x1a0

    if-ne v3, v5, :cond_5

    invoke-virtual {v2, v6}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mimax/ai/engine/Fetch;->totalFrom(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v5, v5, v8

    if-nez v5, :cond_5

    iput-wide v8, v4, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    iput-boolean v7, v4, Lcom/mimax/ai/engine/Fetch$Info;->ranges:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 112
    :goto_2
    nop

    .line 113
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 112
    return-object v4

    .line 111
    :cond_5
    :try_start_3
    new-instance v5, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0627\u0633\u062a\u062c\u0627\u0628 \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u0627\u0644\u062e\u0637\u0623 HTTP "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_6

    const-string v7, ""

    goto :goto_3

    :cond_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "cur":Ljava/lang/String;
    .end local v1    # "hop":I
    .end local v2    # "c":Ljava/net/HttpURLConnection;
    .end local p0    # "url":Ljava/lang/String;
    .end local p1    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 113
    .end local v3    # "code":I
    .end local v4    # "i":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local v0    # "cur":Ljava/lang/String;
    .restart local v1    # "hop":I
    .restart local v2    # "c":Ljava/net/HttpURLConnection;
    .restart local p0    # "url":Ljava/lang/String;
    .restart local p1    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v3

    .line 115
    .end local v1    # "hop":I
    .end local v2    # "c":Ljava/net/HttpURLConnection;
    :cond_7
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u062d\u0648\u064a\u0644\u0627\u062a \u0643\u062b\u064a\u0631\u0629 \u062c\u062f\u0627\u064b (\u0623\u0643\u062b\u0631 \u0645\u0646 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/mimax/ai/engine/Fetch$Opts;->maxRedirects:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static declared-synchronized saveState(Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Info;J[Z)V
    .locals 9
    .param p0, "st"    # Ljava/io/File;
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "info"    # Lcom/mimax/ai/engine/Fetch$Info;
    .param p3, "cs"    # J
    .param p5, "done"    # [Z

    const-class v0, Lcom/mimax/ai/engine/Fetch;

    monitor-enter v0

    .line 196
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 197
    .local v1, "bits":Ljava/lang/StringBuilder;
    array-length v2, p5

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-boolean v5, p5, v4

    .local v5, "b":Z
    if-eqz v5, :cond_0

    const/16 v6, 0x31

    goto :goto_1

    :cond_0
    const/16 v6, 0x30

    :goto_1
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .end local v5    # "b":Z
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 198
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MMDL1\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p2, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p2, Lcom/mimax/ai/engine/Fetch$Info;->etag:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p2, Lcom/mimax/ai/engine/Fetch$Info;->lastModified:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 199
    .local v2, "txt":Ljava/lang/String;
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 200
    .local v4, "tmp":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    new-array v7, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v5, v6, v7}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 201
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/nio/file/CopyOption;

    sget-object v8, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v8, v7, v3

    invoke-static {v5, v6, v7}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    nop

    .end local v1    # "bits":Ljava/lang/StringBuilder;
    .end local v2    # "txt":Ljava/lang/String;
    .end local v4    # "tmp":Ljava/io/File;
    goto :goto_2

    .line 195
    .end local p0    # "st":Ljava/io/File;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p3    # "cs":J
    .end local p5    # "done":[Z
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 202
    .restart local p0    # "st":Ljava/io/File;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p3    # "cs":J
    .restart local p5    # "done":[Z
    :catch_0
    move-exception v1

    .line 203
    :goto_2
    monitor-exit v0

    return-void
.end method

.method static single(Lcom/mimax/ai/engine/Fetch$Info;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;
    .locals 18
    .param p0, "info"    # Lcom/mimax/ai/engine/Fetch$Info;
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "part"    # Ljava/io/File;
    .param p3, "st"    # Ljava/io/File;
    .param p4, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .param p5, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p6, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->delete()Z

    .line 148
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 149
    .local v4, "dir":Ljava/io/File;
    iget-wide v5, v1, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_0

    iget-wide v5, v1, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    invoke-static {v4, v5, v6}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 150
    :cond_0
    const/4 v5, 0x0

    .line 151
    .local v5, "ok":Z
    iget-object v9, v1, Lcom/mimax/ai/engine/Fetch$Info;->finalUrl:Ljava/lang/String;

    const-wide/16 v11, -0x1

    const-wide/16 v13, -0x1

    move-object/from16 v10, p4

    invoke-static/range {v9 .. v14}, Lcom/mimax/ai/engine/Fetch;->open(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;JJ)Ljava/net/HttpURLConnection;

    move-result-object v6

    .line 153
    .local v6, "conn":Ljava/net/HttpURLConnection;
    :try_start_0
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v9, v0

    .line 154
    .local v9, "code":I
    const/16 v0, 0xc8

    if-ne v9, v0, :cond_9

    .line 155
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v10

    .line 156
    .local v10, "total":J
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    move-object v12, v0

    .local v12, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v14, 0x10000

    invoke-direct {v0, v13, v14}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-object v13, v0

    .line 157
    .local v13, "out":Ljava/io/OutputStream;
    :try_start_2
    new-array v0, v14, [B

    .line 158
    .local v0, "b":[B
    const-wide/16 v14, 0x0

    .line 160
    .local v14, "done":J
    :goto_0
    invoke-virtual {v12, v0}, Ljava/io/InputStream;->read([B)I

    move-result v16

    move/from16 v17, v16

    .local v17, "n":I
    if-lez v16, :cond_3

    .line 161
    if-eqz p6, :cond_1

    invoke-virtual/range {p6 .. p6}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 162
    :cond_1
    const/4 v7, 0x0

    move/from16 v8, v17

    .end local v17    # "n":I
    .local v8, "n":I
    invoke-virtual {v13, v0, v7, v8}, Ljava/io/OutputStream;->write([BII)V

    .line 163
    move-object v7, v0

    .end local v0    # "b":[B
    .local v7, "b":[B
    int-to-long v0, v8

    add-long/2addr v14, v0

    .line 164
    if-eqz v3, :cond_2

    invoke-interface {v3, v14, v15, v10, v11}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 160
    .end local v8    # "n":I
    :cond_2
    move-object/from16 v1, p0

    move-object v0, v7

    const-wide/16 v7, 0x0

    goto :goto_0

    .end local v7    # "b":[B
    .restart local v0    # "b":[B
    .restart local v17    # "n":I
    :cond_3
    move-object v7, v0

    move/from16 v8, v17

    .line 166
    .end local v0    # "b":[B
    .end local v14    # "done":J
    .end local v17    # "n":I
    :try_start_3
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .end local v13    # "out":Ljava/io/OutputStream;
    if-eqz v12, :cond_4

    :try_start_4
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 167
    .end local v12    # "in":Ljava/io/InputStream;
    :cond_4
    const-wide/16 v0, 0x0

    cmp-long v0, v10, v0

    if-ltz v0, :cond_6

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long v0, v0, v10

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0646\u0627\u0642\u0635\u0627\u064b: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " \u0645\u0646 "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " \u0628\u0627\u064a\u062a"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "ok":Z
    .end local v6    # "conn":Ljava/net/HttpURLConnection;
    .end local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "part":Ljava/io/File;
    .end local p3    # "st":Ljava/io/File;
    .end local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 168
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "ok":Z
    .restart local v6    # "conn":Ljava/net/HttpURLConnection;
    .restart local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "part":Ljava/io/File;
    .restart local p3    # "st":Ljava/io/File;
    .restart local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_6
    :goto_1
    const/4 v0, 0x1

    .line 170
    .end local v5    # "ok":Z
    .end local v9    # "code":I
    .end local v10    # "total":J
    .local v0, "ok":Z
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 171
    if-nez v0, :cond_7

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 173
    :cond_7
    move-object/from16 v1, p1

    invoke-static {v2, v1}, Lcom/mimax/ai/engine/Fetch;->finish(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    return-object v5

    .line 156
    .end local v0    # "ok":Z
    .restart local v5    # "ok":Z
    .restart local v9    # "code":I
    .restart local v10    # "total":J
    .restart local v12    # "in":Ljava/io/InputStream;
    .restart local v13    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v1, p1

    move-object v7, v0

    :try_start_5
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v8, v0

    :try_start_6
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "ok":Z
    .end local v6    # "conn":Ljava/net/HttpURLConnection;
    .end local v9    # "code":I
    .end local v10    # "total":J
    .end local v12    # "in":Ljava/io/InputStream;
    .end local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "part":Ljava/io/File;
    .end local p3    # "st":Ljava/io/File;
    .end local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_2
    throw v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v13    # "out":Ljava/io/OutputStream;
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "ok":Z
    .restart local v6    # "conn":Ljava/net/HttpURLConnection;
    .restart local v9    # "code":I
    .restart local v10    # "total":J
    .restart local v12    # "in":Ljava/io/InputStream;
    .restart local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "part":Ljava/io/File;
    .restart local p3    # "st":Ljava/io/File;
    .restart local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_2
    move-exception v0

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object/from16 v1, p1

    :goto_3
    move-object v7, v0

    if-eqz v12, :cond_8

    :try_start_7
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    move-object v8, v0

    :try_start_8
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "ok":Z
    .end local v6    # "conn":Ljava/net/HttpURLConnection;
    .end local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "part":Ljava/io/File;
    .end local p3    # "st":Ljava/io/File;
    .end local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_8
    :goto_4
    throw v7

    .line 154
    .end local v10    # "total":J
    .end local v12    # "in":Ljava/io/InputStream;
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "ok":Z
    .restart local v6    # "conn":Ljava/net/HttpURLConnection;
    .restart local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "part":Ljava/io/File;
    .restart local p3    # "st":Ljava/io/File;
    .restart local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :cond_9
    move-object/from16 v1, p1

    new-instance v0, Ljava/io/IOException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0627\u0633\u062a\u062c\u0627\u0628 \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u0627\u0644\u062e\u0637\u0623 HTTP "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "ok":Z
    .end local v6    # "conn":Ljava/net/HttpURLConnection;
    .end local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .end local p1    # "dest":Ljava/io/File;
    .end local p2    # "part":Ljava/io/File;
    .end local p3    # "st":Ljava/io/File;
    .end local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .end local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 170
    .end local v9    # "code":I
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "ok":Z
    .restart local v6    # "conn":Ljava/net/HttpURLConnection;
    .restart local p0    # "info":Lcom/mimax/ai/engine/Fetch$Info;
    .restart local p1    # "dest":Ljava/io/File;
    .restart local p2    # "part":Ljava/io/File;
    .restart local p3    # "st":Ljava/io/File;
    .restart local p4    # "o":Lcom/mimax/ai/engine/Fetch$Opts;
    .restart local p5    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p6    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_5
    move-exception v0

    goto :goto_5

    :catchall_6
    move-exception v0

    move-object/from16 v1, p1

    :goto_5
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 171
    if-nez v5, :cond_a

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 172
    :cond_a
    throw v0
.end method

.method static totalFrom(Ljava/lang/String;)J
    .locals 4
    .param p0, "cr"    # Ljava/lang/String;

    .line 63
    const-wide/16 v0, -0x1

    if-nez p0, :cond_0

    return-wide v0

    .line 64
    :cond_0
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 65
    .local v2, "i":I
    if-gez v2, :cond_1

    return-wide v0

    .line 66
    :cond_1
    add-int/lit8 v3, v2, 0x1

    :try_start_0
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception v3

    .local v3, "e":Ljava/lang/NumberFormatException;
    return-wide v0
.end method
