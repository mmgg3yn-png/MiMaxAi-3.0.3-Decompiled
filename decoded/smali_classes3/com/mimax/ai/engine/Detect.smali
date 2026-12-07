.class public final Lcom/mimax/ai/engine/Detect;
.super Ljava/lang/Object;
.source "Detect.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Detect$Info;
    }
.end annotation


# static fields
.field public static final CORRUPT:Ljava/lang/String; = "corrupt"

.field public static final INCOMPLETE:Ljava/lang/String; = "incomplete"

.field public static final UNSUPPORTED:Ljava/lang/String; = "unsupported"

.field public static final VALID:Ljava/lang/String; = "valid"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static detect(Ljava/io/File;)Lcom/mimax/ai/engine/Detect$Info;
    .locals 17
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    const-string v1, "vendor_boot"

    const-string v2, "\u0646\u0648\u0639 \u0627\u0644\u0635\u0648\u0631\u0629 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641 \u0623\u0648 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    new-instance v3, Lcom/mimax/ai/engine/Detect$Info;

    invoke-direct {v3}, Lcom/mimax/ai/engine/Detect$Info;-><init>()V

    .line 40
    .local v3, "i":Lcom/mimax/ai/engine/Detect$Info;
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/mimax/ai/engine/Detect$Info;->size:J

    .line 41
    iget-wide v4, v3, Lcom/mimax/ai/engine/Detect$Info;->size:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_0

    const-string v1, "\u0627\u0644\u0645\u0644\u0641 \u0641\u0627\u0631\u063a"

    iput-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    return-object v3

    .line 42
    :cond_0
    new-instance v4, Lcom/mimax/ai/engine/Vsrc$FileV;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    .line 43
    .local v4, "file":Lcom/mimax/ai/engine/Vsrc$FileV;
    move-object v8, v4

    .line 44
    .local v8, "s":Lcom/mimax/ai/engine/Vsrc;
    :try_start_0
    invoke-static {v4}, Lcom/mimax/ai/engine/Sparse;->isSparse(Lcom/mimax/ai/engine/Vsrc;)Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_1

    .line 45
    iput-boolean v10, v3, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    .line 46
    iget-object v9, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v11, "\u062a\u0631\u0648\u064a\u0633\u0629 Android Sparse (0xED26FF3A) \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 0"

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    :try_start_1
    invoke-static {v4}, Lcom/mimax/ai/engine/Sparse;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v9

    move-object v8, v9

    .line 49
    invoke-virtual {v8}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v11

    iput-wide v11, v3, Lcom/mimax/ai/engine/Detect$Info;->rawSize:J

    .line 50
    iget-object v9, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u062a\u062d\u0642\u0642 Sparse \u0646\u062c\u062d\u061b \u0627\u0644\u062d\u062c\u0645 \u0628\u0639\u062f \u0627\u0644\u0641\u0643 Raw = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v8}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    goto :goto_0

    :catch_0
    move-exception v0

    move-object v1, v0

    .local v1, "e":Ljava/io/IOException;
    :try_start_2
    const-string v2, "sparse"

    const-string v6, "Android Sparse"

    invoke-static {v3, v2, v6}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v1}, Lcom/mimax/ai/engine/Detect;->fail(Lcom/mimax/ai/engine/Detect$Info;Ljava/io/IOException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 51
    return-object v3

    .line 53
    .end local v1    # "e":Ljava/io/IOException;
    :cond_1
    :try_start_3
    iget-wide v11, v3, Lcom/mimax/ai/engine/Detect$Info;->size:J

    iput-wide v11, v3, Lcom/mimax/ai/engine/Detect$Info;->rawSize:J

    .line 54
    iget-object v9, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v11, "\u0644\u0627 \u062a\u0648\u062c\u062f \u062a\u0631\u0648\u064a\u0633\u0629 Sparse: \u0627\u0644\u0645\u0644\u0641 Raw"

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    :goto_0
    const/16 v9, 0x3000

    invoke-virtual {v8, v6, v7, v9}, Lcom/mimax/ai/engine/Vsrc;->readUpTo(JI)[B

    move-result-object v6

    .line 57
    .local v6, "head":[B
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .local v7, "b":Ljava/nio/ByteBuffer;
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 59
    .local v9, "be":Ljava/nio/ByteBuffer;
    :try_start_4
    array-length v11, v6
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/16 v12, 0x1004

    const-string v13, ""

    const-string v14, "valid"

    if-lt v11, v12, :cond_3

    const/16 v11, 0x1000

    :try_start_5
    invoke-virtual {v7, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    const v12, 0x616c4467

    if-ne v11, v12, :cond_3

    .line 60
    const-string v1, "super"

    const-string v10, "Super (Android Logical Partitions)"

    invoke-static {v3, v1, v10}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v10, "\u062a\u0648\u0642\u064a\u0639 LP Geometry (gDla) \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 4096"

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    invoke-static {v8}, Lcom/mimax/ai/engine/Lp;->read(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Lp$Meta;

    move-result-object v1

    .line 63
    .local v1, "m":Lcom/mimax/ai/engine/Lp$Meta;
    iget-object v10, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "LP Metadata "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v1, Lcom/mimax/ai/engine/Lp$Meta;->major:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v1, Lcom/mimax/ai/engine/Lp$Meta;->minor:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u0633\u0644\u064a\u0645\u0629 \u0627\u0644\u0645\u062c\u0627\u0645\u064a\u0639\u060c "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v1, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u0642\u0633\u0645"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-boolean v12, v1, Lcom/mimax/ai/engine/Lp$Meta;->usedBackup:Z

    if-eqz v12, :cond_2

    const-string v13, " (\u0645\u0646 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629)"

    :cond_2
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    iput-object v14, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    .line 65
    .end local v1    # "m":Lcom/mimax/ai/engine/Lp$Meta;
    goto/16 :goto_5

    :cond_3
    invoke-static {v6}, Lcom/mimax/ai/engine/BootImg;->isBoot([B)Z

    move-result v11
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v12, ": "

    const-string v15, "incomplete"

    const-string v10, " \u0645\u0643\u0648\u0651\u0646"

    const-string v5, "\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u062a\u0631\u0648\u064a\u0633\u0629 "

    move-object/from16 v16, v13

    const-string v13, "\u060c "

    if-eqz v11, :cond_6

    .line 66
    :try_start_6
    const-string v1, "boot"

    const-string v11, "\u0635\u0648\u0631\u0629 \u0625\u0642\u0644\u0627\u0639 Android (boot/init_boot/recovery)"

    invoke-static {v3, v1, v11}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v11, "\u062a\u0648\u0642\u064a\u0639 ANDROID! \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 0"

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    iput-object v14, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    .line 69
    iget-boolean v1, v3, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-nez v1, :cond_14

    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v1

    .local v1, "bi":Lcom/mimax/ai/engine/BootImg$Info;
    iget-object v11, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v14, v1, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v13, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v11, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mimax/ai/engine/BootImg$Comp;

    .local v10, "c":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-boolean v11, v10, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-eqz v11, :cond_4

    iput-object v15, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v10, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v13, v10, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto :goto_1

    .end local v1    # "bi":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v10    # "c":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_5
    goto/16 :goto_5

    .line 70
    :cond_6
    invoke-static {v6}, Lcom/mimax/ai/engine/BootImg;->isVendorBoot([B)Z

    move-result v11

    if-eqz v11, :cond_9

    .line 71
    invoke-static {v3, v1, v1}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v11, "\u062a\u0648\u0642\u064a\u0639 VNDRBOOT \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 0"

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    iput-object v14, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    .line 74
    iget-boolean v1, v3, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-nez v1, :cond_14

    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v1

    .restart local v1    # "bi":Lcom/mimax/ai/engine/BootImg$Info;
    iget-object v11, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v14, v1, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v13, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v11, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mimax/ai/engine/BootImg$Comp;

    .restart local v10    # "c":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-boolean v11, v10, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-eqz v11, :cond_7

    iput-object v15, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v10, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v13, v10, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto :goto_2

    .end local v1    # "bi":Lcom/mimax/ai/engine/BootImg$Info;
    .end local v10    # "c":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_8
    goto/16 :goto_5

    .line 75
    :cond_9
    array-length v1, v6

    const/16 v5, 0x43a

    if-lt v1, v5, :cond_c

    const/16 v1, 0x438

    invoke-virtual {v7, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v5, 0xffff

    and-int/2addr v1, v5

    const v5, 0xef53

    if-ne v1, v5, :cond_c

    .line 76
    const-string v1, "ext4"

    const-string v5, "\u0646\u0638\u0627\u0645 \u0645\u0644\u0641\u0627\u062a ext2/3/4"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 ext (0xEF53) \u0641\u064a \u0627\u0644\u0640 superblock \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 1080"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-static {v8}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v1

    .line 79
    .local v1, "e":Lcom/mimax/ai/engine/Ext4;
    iget-object v5, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u062d\u062c\u0645 \u0627\u0644\u0643\u062a\u0644\u0629 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v1, Lcom/mimax/ai/engine/Ext4;->bs:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-wide v11, v1, Lcom/mimax/ai/engine/Ext4;->blocks:J

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u0643\u062a\u0644\u0629"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v1, Lcom/mimax/ai/engine/Ext4;->label:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_a

    move-object/from16 v11, v16

    goto :goto_3

    :cond_a
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u060c \u0627\u0644\u0627\u0633\u0645: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v1, Lcom/mimax/ai/engine/Ext4;->label:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_3
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v1}, Lcom/mimax/ai/engine/Ext4;->hasMetadataCsum()Z

    move-result v11

    if-eqz v11, :cond_b

    const-string v13, "\u060c metadata_csum"

    goto :goto_4

    :cond_b
    move-object/from16 v13, v16

    :goto_4
    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    iput-object v14, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    .line 81
    .end local v1    # "e":Lcom/mimax/ai/engine/Ext4;
    goto/16 :goto_5

    :cond_c
    array-length v1, v6

    const/16 v5, 0x400

    const/16 v10, 0x404

    if-lt v1, v10, :cond_d

    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v11, -0x1f0a1e1e

    if-ne v1, v11, :cond_d

    .line 82
    const-string v1, "erofs"

    const-string v5, "\u0646\u0638\u0627\u0645 \u0645\u0644\u0641\u0627\u062a EROFS"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 EROFS (0xE0F5E1E2) \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 1024"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    const-string v1, "\u062a\u0645 \u0627\u0644\u062a\u0639\u0631\u0641 \u0639\u0644\u064a\u0647 \u0644\u0643\u0646 \u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0645\u062d\u062a\u0648\u064a\u0627\u062a\u0647 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 (\u064a\u0645\u0643\u0646 \u062d\u0641\u0638 \u0627\u0644\u0642\u0633\u0645 \u0643\u0645\u0627 \u0647\u0648)."

    iput-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto/16 :goto_5

    .line 85
    :cond_d
    array-length v1, v6

    if-lt v1, v10, :cond_e

    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v5, -0xd0adff0

    if-ne v1, v5, :cond_e

    .line 86
    const-string v1, "f2fs"

    const-string v5, "\u0646\u0638\u0627\u0645 \u0645\u0644\u0641\u0627\u062a F2FS"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 F2FS (0xF2F52010) \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 1024"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    const-string v1, "\u062a\u0645 \u0627\u0644\u062a\u0639\u0631\u0641 \u0639\u0644\u064a\u0647 \u0644\u0643\u0646 \u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0645\u062d\u062a\u0648\u064a\u0627\u062a\u0647 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u0625\u0635\u062f\u0627\u0631."

    iput-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto/16 :goto_5

    .line 89
    :cond_e
    array-length v1, v6

    const/4 v5, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x4

    if-lt v1, v12, :cond_f

    aget-byte v1, v6, v11

    const/16 v13, 0x68

    if-ne v1, v13, :cond_f

    const/4 v1, 0x1

    aget-byte v13, v6, v1

    const/16 v1, 0x73

    if-ne v13, v1, :cond_f

    aget-byte v13, v6, v10

    const/16 v14, 0x71

    if-ne v13, v14, :cond_f

    aget-byte v13, v6, v5

    if-ne v13, v1, :cond_f

    .line 90
    const-string v1, "squashfs"

    const-string v5, "SquashFS"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 hsqs"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "\u062a\u0645 \u0627\u0644\u062a\u0639\u0631\u0641 \u0639\u0644\u064a\u0647 \u0644\u0643\u0646 \u0627\u0633\u062a\u062e\u0631\u0627\u062c\u0647 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645."

    iput-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto/16 :goto_5

    .line 91
    :cond_f
    array-length v1, v6

    const/16 v13, 0x41

    if-lt v1, v12, :cond_10

    aget-byte v1, v6, v11

    if-ne v1, v13, :cond_10

    const/4 v1, 0x1

    aget-byte v14, v6, v1

    const/16 v1, 0x56

    if-ne v14, v1, :cond_10

    aget-byte v1, v6, v10

    const/16 v14, 0x42

    if-ne v1, v14, :cond_10

    aget-byte v1, v6, v5

    const/16 v14, 0x30

    if-ne v1, v14, :cond_10

    .line 92
    const-string v1, "vbmeta"

    const-string v5, "vbmeta (Android Verified Boot)"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 AVB0"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "\u0635\u0648\u0631\u0629 \u062a\u062d\u0642\u0642 \u0625\u0642\u0644\u0627\u0639\u061b \u0644\u0627 \u062a\u062d\u062a\u0648\u064a \u0645\u0644\u0641\u0627\u062a \u0644\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c."

    iput-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto/16 :goto_5

    .line 93
    :cond_10
    array-length v1, v6
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-string v14, "\u062a\u0645 \u0627\u0644\u062a\u0639\u0631\u0641 \u0639\u0644\u064a\u0647\u061b \u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u062d\u0631\u0643 \u0641\u0643 \u0644\u0647\u0630\u0647 \u0627\u0644\u0635\u064a\u063a\u0629."

    if-lt v1, v12, :cond_11

    :try_start_7
    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v15, -0x2ff20113

    if-ne v1, v15, :cond_11

    .line 94
    const-string v1, "dtb"

    const-string v5, "Device Tree Blob"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 FDT"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v14, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto :goto_5

    .line 95
    :cond_11
    array-length v1, v6

    if-lt v1, v12, :cond_12

    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const v15, -0x284854e2

    if-ne v1, v15, :cond_12

    .line 96
    const-string v1, "dtbo"

    const-string v5, "Device Tree Overlay"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 DTBO"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v14, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto :goto_5

    .line 97
    :cond_12
    array-length v1, v6

    if-lt v1, v12, :cond_13

    aget-byte v1, v6, v11

    const/16 v11, 0x43

    if-ne v1, v11, :cond_13

    const/4 v1, 0x1

    aget-byte v1, v6, v1

    const/16 v11, 0x72

    if-ne v1, v11, :cond_13

    aget-byte v1, v6, v10

    if-ne v1, v13, :cond_13

    aget-byte v1, v6, v5

    const/16 v5, 0x55

    if-ne v1, v5, :cond_13

    .line 98
    const-string v1, "payload"

    const-string v5, "OTA payload.bin"

    invoke-static {v3, v1, v5}, Lcom/mimax/ai/engine/Detect;->kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 CrAU"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "\u062d\u0632\u0645\u0629 OTA\u061b \u0641\u0643\u0647\u0627 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u0625\u0635\u062f\u0627\u0631."

    iput-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    goto :goto_5

    .line 100
    :cond_13
    iput-object v2, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    .line 101
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    const-string v5, "\u0644\u0645 \u064a\u0637\u0627\u0628\u0642 \u0623\u064a \u062a\u0648\u0642\u064a\u0639 \u0645\u0639\u0631\u0648\u0641 \u0641\u064a \u0623\u0648\u0644 12KB"

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 103
    :cond_14
    :goto_5
    goto :goto_6

    :catch_1
    move-exception v0

    move-object v1, v0

    .local v1, "e":Ljava/io/IOException;
    :try_start_8
    invoke-static {v3, v1}, Lcom/mimax/ai/engine/Detect;->fail(Lcom/mimax/ai/engine/Detect$Info;Ljava/io/IOException;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 104
    .end local v1    # "e":Ljava/io/IOException;
    .end local v6    # "head":[B
    .end local v7    # "b":Ljava/nio/ByteBuffer;
    .end local v8    # "s":Lcom/mimax/ai/engine/Vsrc;
    .end local v9    # "be":Ljava/nio/ByteBuffer;
    :goto_6
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 105
    .end local v4    # "file":Lcom/mimax/ai/engine/Vsrc$FileV;
    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    const-string v4, "unsupported"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    iput-object v2, v3, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    .line 106
    :cond_15
    return-object v3

    .line 42
    .restart local v4    # "file":Lcom/mimax/ai/engine/Vsrc$FileV;
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_9
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1
.end method

.method static fail(Lcom/mimax/ai/engine/Detect$Info;Ljava/io/IOException;)V
    .locals 1
    .param p0, "i"    # Lcom/mimax/ai/engine/Detect$Info;
    .param p1, "e"    # Ljava/io/IOException;

    .line 30
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    .line 31
    instance-of v0, p1, Lcom/mimax/ai/engine/Io$Unsupported;

    if-eqz v0, :cond_0

    const-string v0, "unsupported"

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    goto :goto_0

    .line 32
    :cond_0
    instance-of v0, p1, Lcom/mimax/ai/engine/Io$Corrupt;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/mimax/ai/engine/Io$Corrupt;

    iget-boolean v0, v0, Lcom/mimax/ai/engine/Io$Corrupt;->truncated:Z

    if-eqz v0, :cond_1

    const-string v0, "incomplete"

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    goto :goto_0

    .line 33
    :cond_1
    const-string v0, "corrupt"

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    .line 34
    :goto_0
    return-void
.end method

.method static kind(Lcom/mimax/ai/engine/Detect$Info;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "i"    # Lcom/mimax/ai/engine/Detect$Info;
    .param p1, "k"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;

    .line 36
    iput-object p1, p0, Lcom/mimax/ai/engine/Detect$Info;->kind:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimax/ai/engine/Detect$Info;->label:Ljava/lang/String;

    return-void
.end method
