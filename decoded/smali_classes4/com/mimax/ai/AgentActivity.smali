.class public Lcom/mimax/ai/AgentActivity;
.super Landroid/app/Activity;
.source "AgentActivity.java"


# static fields
.field private static final EXPORT_WORKSPACE:I = 0x48

.field private static final PICK_FILE:I = 0x47


# instance fields
.field private apply:Landroid/widget/Button;

.field private attachedName:Ljava/lang/String;

.field private attachedText:Ljava/lang/String;

.field private output:Landroid/widget/TextView;

.field private pcHost:Landroid/widget/EditText;

.field private pcToken:Landroid/widget/EditText;

.field private pending:Lorg/json/JSONArray;

.field private task:Landroid/widget/EditText;

.field private workspace:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 42
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/AgentActivity;->attachedName:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/mimax/ai/AgentActivity;->attachedText:Ljava/lang/String;

    .line 44
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    return-void
.end method

.method private applyActions()V
    .locals 9

    .line 499
    const/4 v0, 0x0

    .line 501
    .local v0, "done":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_2

    .line 502
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 503
    .local v2, "a":Lorg/json/JSONObject;
    const-string v4, "path"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 504
    .local v4, "path":Ljava/lang/String;
    invoke-direct {p0, v4}, Lcom/mimax/ai/AgentActivity;->validPath(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 505
    :cond_0
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 506
    .local v5, "f":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    .line 507
    .local v6, "parent":Ljava/io/File;
    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 508
    :cond_1
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object v3, v7

    .line 509
    .local v3, "out":Ljava/io/FileOutputStream;
    const-string v7, "content"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "UTF-8"

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/io/FileOutputStream;->write([B)V

    .line 510
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 511
    add-int/lit8 v0, v0, 0x1

    .line 501
    .end local v2    # "a":Lorg/json/JSONObject;
    .end local v3    # "out":Ljava/io/FileOutputStream;
    .end local v4    # "path":Ljava/lang/String;
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "parent":Ljava/io/File;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 513
    .end local v1    # "i":I
    :cond_2
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iput-object v1, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    .line 514
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 515
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\n\n\u062a\u0645 \u062d\u0641\u0638 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0645\u0644\u0641 \u062f\u0627\u062e\u0644 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0627\u0644\u062e\u0627\u0635\u0629 \u0628\u0627\u0644\u062a\u0637\u0628\u064a\u0642."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 516
    const-string v1, "\u062a\u0645 \u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a"

    invoke-direct {p0, v1}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 517
    goto :goto_2

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0641\u0634\u0644 \u0627\u0644\u062d\u0641\u0638: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    .line 518
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method

.method private buildOnPc()V
    .locals 4

    .line 267
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 268
    .local v0, "key":Ljava/lang/String;
    :try_start_0
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->pcBase()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    .local v1, "base":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    const-string v3, "\u062c\u0627\u0631\u064d \u062a\u0634\u063a\u064a\u0644 Gradle \u0639\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631..."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0, v1, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 297
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 298
    return-void

    .line 268
    .end local v1    # "base":Ljava/lang/String;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private collect(Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 6
    .param p1, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 410
    .local p2, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_0

    return-void

    .line 411
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 412
    .local v0, "list":[Ljava/io/File;
    if-nez v0, :cond_1

    return-void

    .line 413
    :cond_1
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v0, v3

    .line 414
    .local v4, "f":Ljava/io/File;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v5, v1, :cond_2

    return-void

    .line 415
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-direct {p0, v4, p2}, Lcom/mimax/ai/AgentActivity;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 413
    .end local v4    # "f":Ljava/io/File;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 417
    :cond_4
    return-void
.end method

.method private collectAll(Ljava/io/File;Ljava/util/ArrayList;I)V
    .locals 5
    .param p1, "dir"    # Ljava/io/File;
    .param p3, "limit"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;I)V"
        }
    .end annotation

    .line 372
    .local p2, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, p3, :cond_0

    return-void

    .line 373
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 374
    .local v0, "list":[Ljava/io/File;
    if-nez v0, :cond_1

    return-void

    .line 375
    :cond_1
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    .line 376
    .local v3, "f":Ljava/io/File;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v4, p3, :cond_2

    return-void

    .line 377
    :cond_2
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {p0, v3, p2, p3}, Lcom/mimax/ai/AgentActivity;->collectAll(Ljava/io/File;Ljava/util/ArrayList;I)V

    goto :goto_1

    .line 378
    :cond_3
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 375
    .end local v3    # "f":Ljava/io/File;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 380
    :cond_4
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 301
    invoke-virtual {p0}, Lcom/mimax/ai/AgentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 302
    .local v0, "c":Landroid/database/Cursor;
    if-eqz v0, :cond_1

    .line 304
    :try_start_0
    const-string v1, "_display_name"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 305
    .local v1, "i":I
    if-ltz v1, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 306
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 305
    return-object v2

    .line 306
    .end local v1    # "i":I
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    throw v1

    .line 308
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "attached.txt"

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    :goto_1
    return-object v1
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 48
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/AgentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private exportWorkspaceTo(Landroid/net/Uri;)V
    .locals 13
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 350
    invoke-virtual {p0}, Lcom/mimax/ai/AgentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    .line 351
    .local v0, "raw":Ljava/io/OutputStream;
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 352
    .local v1, "zip":Ljava/util/zip/ZipOutputStream;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 353
    .local v2, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    iget-object v3, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    const/16 v4, 0x7d0

    invoke-direct {p0, v3, v2, v4}, Lcom/mimax/ai/AgentActivity;->collectAll(Ljava/io/File;Ljava/util/ArrayList;I)V

    .line 354
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 355
    .local v3, "buffer":[B
    const-wide/16 v4, 0x0

    .line 356
    .local v4, "total":J
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    .line 357
    .local v7, "f":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v4, v8

    .line 358
    const-wide/32 v8, 0x6400000

    cmp-long v8, v4, v8

    if-gtz v8, :cond_1

    .line 359
    iget-object v8, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v8

    invoke-virtual {v7}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v8

    invoke-virtual {v8}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 360
    .local v8, "rel":Ljava/lang/String;
    new-instance v9, Ljava/util/zip/ZipEntry;

    invoke-direct {v9, v8}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 361
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 362
    .local v9, "in":Ljava/io/FileInputStream;
    :goto_1
    invoke-virtual {v9, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v10

    move v11, v10

    .local v11, "n":I
    const/4 v12, -0x1

    if-eq v10, v12, :cond_0

    const/4 v10, 0x0

    invoke-virtual {v1, v3, v10, v11}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_1

    .line 363
    :cond_0
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V

    .line 364
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 365
    .end local v7    # "f":Ljava/io/File;
    .end local v8    # "rel":Ljava/lang/String;
    .end local v9    # "in":Ljava/io/FileInputStream;
    .end local v11    # "n":I
    goto :goto_0

    .line 358
    .restart local v7    # "f":Ljava/io/File;
    :cond_1
    new-instance v6, Ljava/lang/Exception;

    const-string v8, "\u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0623\u0643\u0628\u0631 \u0645\u0646 \u062d\u062f \u0627\u0644\u062a\u0635\u062f\u064a\u0631 (100MB)."

    invoke-direct {v6, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    .line 366
    .end local v7    # "f":Ljava/io/File;
    :cond_2
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->finish()V

    .line 367
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 368
    const-string v6, "\u062a\u0645 \u062a\u0635\u062f\u064a\u0631 \u0645\u0644\u0641\u0627\u062a \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644"

    invoke-direct {p0, v6}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    .line 369
    return-void
.end method

.method private importZip(Landroid/net/Uri;)V
    .locals 17
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 312
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/AgentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    .line 313
    .local v1, "raw":Ljava/io/InputStream;
    new-instance v3, Ljava/util/zip/ZipInputStream;

    invoke-direct {v3, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 314
    .local v3, "zip":Ljava/util/zip/ZipInputStream;
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 315
    .local v4, "buffer":[B
    const-wide/16 v5, 0x0

    .line 316
    .local v5, "total":J
    const/4 v7, 0x0

    .line 318
    .local v7, "count":I
    :goto_0
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v8

    move-object v9, v8

    .local v9, "entry":Ljava/util/zip/ZipEntry;
    if-eqz v8, :cond_8

    .line 319
    add-int/lit8 v7, v7, 0x1

    const/16 v8, 0x1f4

    if-gt v7, v8, :cond_7

    .line 320
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x5c

    const/16 v11, 0x2f

    invoke-virtual {v8, v10, v11}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v8

    .line 321
    .local v8, "name":Ljava/lang/String;
    const-string v10, "/"

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    const-string v10, "../"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_6

    const-string v10, ".."

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    const-string v10, ":"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 323
    new-instance v10, Ljava/io/File;

    iget-object v11, v0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-direct {v10, v11, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 324
    .local v10, "out":Ljava/io/File;
    iget-object v11, v0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v11

    .line 325
    .local v11, "base":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v12

    .line 326
    .local v12, "full":Ljava/lang/String;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    sget-object v14, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_1

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    goto :goto_1

    .line 327
    :cond_0
    new-instance v13, Ljava/lang/Exception;

    const-string v14, "\u0645\u0633\u0627\u0631 \u062e\u0627\u0631\u062c \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644."

    invoke-direct {v13, v14}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v13

    .line 328
    :cond_1
    :goto_1
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    move-object v15, v1

    goto :goto_3

    .line 330
    :cond_2
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    .line 331
    .local v13, "parent":Ljava/io/File;
    if-eqz v13, :cond_3

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    .line 332
    :cond_3
    new-instance v14, Ljava/io/FileOutputStream;

    invoke-direct {v14, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 334
    .local v14, "fos":Ljava/io/FileOutputStream;
    :goto_2
    invoke-virtual {v3, v4}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v15

    move/from16 v16, v15

    .local v16, "n":I
    const/4 v0, -0x1

    if-eq v15, v0, :cond_5

    .line 335
    move-object v15, v1

    move/from16 v0, v16

    .end local v1    # "raw":Ljava/io/InputStream;
    .end local v16    # "n":I
    .local v0, "n":I
    .local v15, "raw":Ljava/io/InputStream;
    int-to-long v1, v0

    add-long/2addr v5, v1

    .line 336
    const-wide/32 v1, 0x3200000

    cmp-long v1, v5, v1

    if-gtz v1, :cond_4

    .line 340
    const/4 v1, 0x0

    invoke-virtual {v14, v4, v1, v0}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v1, v15

    goto :goto_2

    .line 337
    :cond_4
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V

    .line 338
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u062d\u062c\u0645 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0628\u0639\u062f \u0641\u0643 \u0627\u0644\u0636\u063a\u0637 \u062a\u062c\u0627\u0648\u0632 50MB."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 342
    .end local v0    # "n":I
    .end local v15    # "raw":Ljava/io/InputStream;
    .restart local v1    # "raw":Ljava/io/InputStream;
    .restart local v16    # "n":I
    :cond_5
    move-object v15, v1

    move/from16 v0, v16

    .end local v1    # "raw":Ljava/io/InputStream;
    .end local v16    # "n":I
    .restart local v0    # "n":I
    .restart local v15    # "raw":Ljava/io/InputStream;
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V

    .line 344
    .end local v0    # "n":I
    .end local v13    # "parent":Ljava/io/File;
    .end local v14    # "fos":Ljava/io/FileOutputStream;
    :goto_3
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 345
    .end local v8    # "name":Ljava/lang/String;
    .end local v10    # "out":Ljava/io/File;
    .end local v11    # "base":Ljava/lang/String;
    .end local v12    # "full":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v1, v15

    goto/16 :goto_0

    .line 321
    .end local v15    # "raw":Ljava/io/InputStream;
    .restart local v1    # "raw":Ljava/io/InputStream;
    .restart local v8    # "name":Ljava/lang/String;
    :cond_6
    move-object v15, v1

    .line 322
    .end local v1    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0645\u0633\u0627\u0631 \u063a\u064a\u0631 \u0622\u0645\u0646 \u062f\u0627\u062e\u0644 \u0645\u0644\u0641 ZIP."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 319
    .end local v8    # "name":Ljava/lang/String;
    .end local v15    # "raw":Ljava/io/InputStream;
    .restart local v1    # "raw":Ljava/io/InputStream;
    :cond_7
    move-object v15, v1

    .end local v1    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u064a\u062d\u062a\u0648\u064a \u0639\u0644\u0649 \u0623\u0643\u062b\u0631 \u0645\u0646 500 \u0639\u0646\u0635\u0631."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 346
    .end local v15    # "raw":Ljava/io/InputStream;
    .restart local v1    # "raw":Ljava/io/InputStream;
    :cond_8
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V

    .line 347
    return-void
.end method

.method private parse(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 482
    const/16 v0, 0x7b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 483
    .local v0, "start":I
    const/16 v1, 0x7d

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 484
    .local v1, "end":I
    if-ltz v0, :cond_0

    if-le v1, v0, :cond_0

    .line 485
    new-instance v2, Lorg/json/JSONObject;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 484
    :cond_0
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0644\u0645 \u064a\u064f\u0631\u062c\u0639 JSON \u0635\u0627\u0644\u062d\u0627\u064b. \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629."

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private pcBase()Ljava/lang/String;
    .locals 3

    .line 207
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/+$"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 208
    .local v0, "base":Ljava/lang/String;
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 210
    return-object v0

    .line 209
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u0623\u062f\u062e\u0644 \u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u0648\u0631\u0645\u0632 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0623\u0648\u0644\u0627\u064b."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private pickFile()V
    .locals 3

    .line 168
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 169
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 171
    const/16 v1, 0x47

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/AgentActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0645\u0646\u062a\u0642\u064a \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {p0, v2}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    .line 173
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private runAgent()V
    .locals 3

    .line 420
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 421
    .local v0, "request":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0645\u0647\u0645\u0629 \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v1}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 422
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0623\u0636\u0641 \u0645\u0641\u062a\u0627\u062d OpenRouter \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v1}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 423
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    const-string v2, "\u0627\u0644\u0648\u0643\u064a\u0644 \u064a\u062d\u0644\u0644 \u0627\u0644\u0645\u0647\u0645\u0629 \u0648\u0645\u0644\u0641\u0627\u062a \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 425
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iput-object v1, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    .line 426
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 478
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 479
    return-void
.end method

.method private snapshot()Ljava/lang/String;
    .locals 13

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 384
    .local v0, "b":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 385
    .local v1, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-direct {p0, v2, v1}, Lcom/mimax/ai/AgentActivity;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 386
    const/4 v2, 0x0

    .line 387
    .local v2, "total":I
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 388
    .local v4, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v6, 0x14

    if-le v5, v6, :cond_0

    goto/16 :goto_3

    .line 389
    :cond_0
    iget-object v5, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 390
    .local v5, "rel":Ljava/lang/String;
    const-string v6, "\n--- "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ---\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x6000

    cmp-long v6, v6, v8

    if-gtz v6, :cond_3

    const v6, 0x19000

    if-le v2, v6, :cond_1

    goto :goto_2

    .line 396
    :cond_1
    :try_start_0
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 397
    .local v6, "in":Ljava/io/FileInputStream;
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    long-to-int v7, v7

    new-array v7, v7, [B

    .line 398
    .local v7, "data":[B
    invoke-virtual {v6, v7}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    .local v8, "n":I
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V

    .line 399
    new-instance v9, Ljava/lang/String;

    const/4 v10, 0x0

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v11

    const-string v12, "UTF-8"

    invoke-direct {v9, v7, v10, v11, v12}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 400
    .local v9, "text":Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-ltz v10, :cond_2

    const-string v10, "[\u0645\u062d\u062a\u0648\u0649 \u062b\u0646\u0627\u0626\u064a]\n"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 401
    :cond_2
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0xa

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 402
    add-int/2addr v2, v8

    .line 403
    .end local v6    # "in":Ljava/io/FileInputStream;
    .end local v7    # "data":[B
    .end local v8    # "n":I
    .end local v9    # "text":Ljava/lang/String;
    goto :goto_1

    :catch_0
    move-exception v6

    .local v6, "e":Ljava/lang/Exception;
    const-string v7, "[\u062a\u0639\u0630\u0631\u062a \u0627\u0644\u0642\u0631\u0627\u0621\u0629]\n"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "rel":Ljava/lang/String;
    .end local v6    # "e":Ljava/lang/Exception;
    :goto_1
    goto/16 :goto_0

    .line 392
    .restart local v4    # "f":Ljava/io/File;
    .restart local v5    # "rel":Ljava/lang/String;
    :cond_3
    :goto_2
    const-string v6, "[\u0645\u0644\u0641 \u063a\u064a\u0631 \u0646\u0635\u064a \u0623\u0648 \u0643\u0628\u064a\u0631\u061b \u0644\u0645 \u064a\u064f\u0636\u0645\u064e\u0651\u0646 \u0645\u062d\u062a\u0648\u0627\u0647]\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    goto/16 :goto_0

    .line 405
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "rel":Ljava/lang/String;
    :cond_4
    :goto_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "\n[\u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0641\u0627\u0631\u063a\u0629]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 520
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private uploadWorkspaceToPc()V
    .locals 4

    .line 215
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 216
    .local v0, "key":Ljava/lang/String;
    :try_start_0
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->pcBase()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 217
    .local v1, "base":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    const-string v3, "\u062c\u0627\u0631\u064d \u0636\u063a\u0637 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0648\u0625\u0631\u0633\u0627\u0644\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631..."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v1, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 262
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 263
    return-void

    .line 216
    .end local v1    # "base":Ljava/lang/String;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private validPath(Ljava/lang/String;)Z
    .locals 6
    .param p1, "path"    # Ljava/lang/String;

    .line 489
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, ".."

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\\"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb4

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 490
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 492
    .local v1, "f":Ljava/io/File;
    :try_start_0
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    .line 493
    .local v2, "base":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    .line 494
    .local v3, "full":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    .line 495
    .end local v2    # "base":Ljava/lang/String;
    .end local v3    # "full":Ljava/lang/String;
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    return v0

    .line 489
    .end local v1    # "f":Ljava/io/File;
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_3
    :goto_0
    return v0
.end method


# virtual methods
.method synthetic lambda$buildOnPc$10$com-mimax-ai-AgentActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 292
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$buildOnPc$11$com-mimax-ai-AgentActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 295
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$buildOnPc$12$com-mimax-ai-AgentActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 13
    .param p1, "base"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    .line 271
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    .line 273
    .local v1, "c":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/run"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    move-object v1, v2

    .line 274
    const-string v2, "POST"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 275
    const/16 v2, 0x3a98

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 276
    const v2, 0xe7ef0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 277
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 278
    const-string v2, "X-MiMax-Token"

    invoke-virtual {v1, v2, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    const-string v2, "Content-Type"

    const-string v3, "application/json; charset=utf-8"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 281
    .local v2, "body":Lorg/json/JSONObject;
    const-string v3, "command"

    const-string v4, "gradle --no-daemon :app:assembleDebug"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 282
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 283
    .local v3, "out":Ljava/io/OutputStream;
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 284
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 285
    .local v4, "status":I
    const/16 v5, 0x190

    if-ge v4, v5, :cond_0

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    .line 286
    .local v5, "response":Ljava/io/InputStream;
    :goto_0
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v5, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v0, v6

    .line 287
    .local v0, "reader":Ljava/io/BufferedReader;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 288
    .local v6, "text":Ljava/lang/StringBuilder;
    :goto_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    move-object v8, v7

    .local v8, "line":Ljava/lang/String;
    if-eqz v7, :cond_1

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v9, 0xa

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 289
    :cond_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 290
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 291
    .local v7, "result":Lorg/json/JSONObject;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "output"

    const-string v11, "error"

    const-string v12, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u062e\u0631\u062c\u0627\u062a"

    invoke-virtual {v7, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\nHTTP "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u2014 exit "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "exit_code"

    const/4 v11, -0x1

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 292
    .local v9, "message":Ljava/lang/String;
    new-instance v10, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda0;

    invoke-direct {v10, p0, v9}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v10}, Lcom/mimax/ai/AgentActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    .end local v0    # "reader":Ljava/io/BufferedReader;
    .end local v2    # "body":Lorg/json/JSONObject;
    .end local v3    # "out":Ljava/io/OutputStream;
    .end local v4    # "status":I
    .end local v5    # "response":Ljava/io/InputStream;
    .end local v6    # "text":Ljava/lang/StringBuilder;
    .end local v7    # "result":Lorg/json/JSONObject;
    .end local v8    # "line":Ljava/lang/String;
    .end local v9    # "message":Ljava/lang/String;
    if-eqz v1, :cond_3

    :goto_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    .line 293
    :catch_0
    move-exception v0

    .line 294
    .local v0, "e":Ljava/lang/Exception;
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0641\u0634\u0644 \u0627\u0644\u0628\u0646\u0627\u0621 \u0639\u0646 \u0628\u0639\u062f: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    const-string v3, "\u062e\u0637\u0623 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    goto :goto_3

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 295
    .local v2, "message":Ljava/lang/String;
    new-instance v3, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v2}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/mimax/ai/AgentActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 296
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "message":Ljava/lang/String;
    if-eqz v1, :cond_3

    goto :goto_2

    .line 297
    :cond_3
    :goto_4
    return-void

    .line 296
    :goto_5
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    throw v0
.end method

.method synthetic lambda$onCreate$0$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 88
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->pickFile()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 112
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->uploadWorkspaceToPc()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 118
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->buildOnPc()V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 124
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->runAgent()V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 144
    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->applyActions()V

    return-void
.end method

.method synthetic lambda$onCreate$5$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 151
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 152
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 154
    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "MiMaxAi-workspace.zip"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    const/16 v1, 0x48

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/AgentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 156
    return-void
.end method

.method synthetic lambda$onCreate$6$com-mimax-ai-AgentActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 162
    invoke-virtual {p0}, Lcom/mimax/ai/AgentActivity;->finish()V

    return-void
.end method

.method synthetic lambda$runAgent$13$com-mimax-ai-AgentActivity(Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 5
    .param p1, "finalActions"    # Lorg/json/JSONArray;
    .param p2, "finalReply"    # Ljava/lang/String;

    .line 466
    iput-object p1, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    .line 467
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "\n\n\u0645\u0644\u0641\u0627\u062a \u0645\u0642\u062a\u0631\u062d\u0629 \u0644\u0644\u062a\u0639\u062f\u064a\u0644:"

    goto :goto_0

    :cond_0
    const-string v2, "\n\n\u0644\u0627 \u062a\u0648\u062c\u062f \u062a\u063a\u064a\u064a\u0631\u0627\u062a \u0645\u0644\u0641\u0627\u062a \u0645\u0639\u0644\u0651\u0642\u0629."

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 469
    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 470
    .local v1, "a":Lorg/json/JSONObject;
    iget-object v2, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n\n\u2022 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "path"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "content"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u062d\u0631\u0641)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 468
    .end local v1    # "a":Lorg/json/JSONObject;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 472
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    iget-object v1, p0, Lcom/mimax/ai/AgentActivity;->pending:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 473
    return-void
.end method

.method synthetic lambda$runAgent$14$com-mimax-ai-AgentActivity(Ljava/lang/String;)V
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 476
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u0648\u0643\u064a\u0644: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$runAgent$15$com-mimax-ai-AgentActivity(Ljava/lang/String;)V
    .locals 22
    .param p1, "request"    # Ljava/lang/String;

    .line 428
    move-object/from16 v1, p0

    const-string v0, ""

    const-string v2, "path"

    const-string v3, "type"

    const-string v4, "write_file"

    const-string v5, "role"

    const-string v6, "content"

    :try_start_0
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 429
    .local v7, "msgs":Lorg/json/JSONArray;
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    move-object v15, v8

    .line 430
    .local v15, "sys":Lorg/json/JSONObject;
    const-string v8, "system"

    invoke-virtual {v15, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 431
    const-string v8, "\u0623\u0646\u062a \u0648\u0643\u064a\u0644 \u0628\u0631\u0645\u062c\u064a \u062f\u0627\u062e\u0644 \u062a\u0637\u0628\u064a\u0642 Mi_Max Ai. \u062d\u0644\u0651\u0644 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0648\u0627\u0644\u0645\u0647\u0645\u0629. \u0644\u0627 \u062a\u062f\u0651\u0639 \u062a\u0646\u0641\u064a\u0630 \u0634\u064a\u0621. \u0623\u0639\u062f JSON \u0635\u0627\u0644\u062d\u0627\u064b \u0641\u0642\u0637 \u0628\u0627\u0644\u0634\u0643\u0644: {\"reply\":\"\u0634\u0631\u062d \u0639\u0631\u0628\u064a \u0645\u0648\u062c\u0632\",\"actions\":[{\"type\":\"write_file\",\"path\":\"relative/path\",\"content\":\"full file content\"}]}. \u0623\u0646\u0634\u0626 \u0645\u0644\u0641\u0627\u062a \u0643\u0627\u0645\u0644\u0629 \u0623\u0648 \u062a\u0639\u062f\u064a\u0644\u0627\u062a \u0643\u0627\u0645\u0644\u0629 \u0641\u0642\u0637 \u0639\u0646\u062f \u0627\u0644\u062d\u0627\u062c\u0629. \u0644\u0627 \u062a\u0633\u062a\u062e\u062f\u0645 \u0645\u0633\u0627\u0631\u0627\u062a \u0645\u0637\u0644\u0642\u0629 \u0623\u0648 .. \u0648\u0644\u0627 \u062a\u062d\u0630\u0641 \u0645\u0644\u0641\u0627\u062a. \u0644\u0627 \u062a\u0636\u0641 \u0623\u0648\u0627\u0645\u0631 \u062e\u0637\u0631\u0629 \u0623\u0648 \u0623\u0648\u0627\u0645\u0631 \u062a\u0641\u0644\u064a\u0634. \u0625\u0630\u0627 \u0644\u0645 \u062a\u0643\u0646 \u0645\u062a\u0623\u0643\u062f\u0627\u064b \u0641\u0627\u0637\u0644\u0628 \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0628\u062f\u0644\u0627\u064b \u0645\u0646 \u0627\u0644\u062a\u062e\u0645\u064a\u0646. \u0644\u0627 \u062a\u0636\u0639 Markdown fences \u062d\u0648\u0644 JSON."

    invoke-virtual {v15, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 437
    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 438
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    move-object v14, v8

    .line 439
    .local v14, "user":Lorg/json/JSONObject;
    const-string v8, "user"

    invoke-virtual {v14, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 440
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0627\u0644\u0645\u0647\u0645\u0629: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v13, p1

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "\n\n\u0645\u0644\u0641\u0627\u062a \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0627\u0644\u062d\u0627\u0644\u064a\u0629:"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct/range {p0 .. p0}, Lcom/mimax/ai/AgentActivity;->snapshot()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 441
    .local v5, "context":Ljava/lang/String;
    iget-object v8, v1, Lcom/mimax/ai/AgentActivity;->attachedText:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n\n\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u0631\u0641\u0642 ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Lcom/mimax/ai/AgentActivity;->attachedName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "):\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Lcom/mimax/ai/AgentActivity;->attachedText:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v5, v8

    .line 442
    :cond_0
    invoke-virtual {v14, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 443
    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 444
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/mimax/ai/Models;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 445
    .local v9, "model":Ljava/lang/String;
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/mimax/ai/Store;->temp()D

    move-result-wide v10

    const-wide v12, 0x3fd999999999999aL    # 0.4

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v13, 0x0

    move-object v10, v7

    move-object/from16 v18, v14

    .end local v14    # "user":Lorg/json/JSONObject;
    .local v18, "user":Lorg/json/JSONObject;
    move-object/from16 v14, v16

    move-object/from16 v16, v15

    .end local v15    # "sys":Lorg/json/JSONObject;
    .local v16, "sys":Lorg/json/JSONObject;
    move-object/from16 v15, v17

    invoke-static/range {v8 .. v15}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;

    move-result-object v8

    .line 446
    .local v8, "response":Ljava/lang/String;
    invoke-direct {v1, v8}, Lcom/mimax/ai/AgentActivity;->parse(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 447
    .local v10, "parsed":Lorg/json/JSONObject;
    const-string v11, "reply"

    invoke-virtual {v10, v11, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 448
    .local v11, "reply":Ljava/lang/String;
    const-string v12, "actions"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 449
    .local v12, "actions":Lorg/json/JSONArray;
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 450
    .local v13, "safe":Lorg/json/JSONArray;
    if-eqz v12, :cond_6

    .line 451
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_0
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_5

    const/16 v15, 0xa

    if-ge v14, v15, :cond_5

    .line 452
    invoke-virtual {v12, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 453
    .local v15, "a":Lorg/json/JSONObject;
    if-eqz v15, :cond_4

    move-object/from16 v17, v5

    .end local v5    # "context":Ljava/lang/String;
    .local v17, "context":Ljava/lang/String;
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    move-object/from16 v19, v0

    move-object/from16 v21, v7

    goto :goto_1

    .line 454
    :cond_1
    invoke-virtual {v15, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 455
    .local v5, "path":Ljava/lang/String;
    invoke-virtual {v15, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v20, v19

    .line 456
    .local v20, "content":Ljava/lang/String;
    invoke-direct {v1, v5}, Lcom/mimax/ai/AgentActivity;->validPath(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_3

    move-object/from16 v19, v0

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v21, v7

    .end local v7    # "msgs":Lorg/json/JSONArray;
    .local v21, "msgs":Lorg/json/JSONArray;
    const v7, 0x7a120

    if-gt v0, v7, :cond_2

    .line 457
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 458
    .local v0, "clean":Lorg/json/JSONObject;
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v7, v20

    .end local v20    # "content":Ljava/lang/String;
    .local v7, "content":Ljava/lang/String;
    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 459
    invoke-virtual {v13, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 456
    .end local v0    # "clean":Lorg/json/JSONObject;
    .end local v7    # "content":Ljava/lang/String;
    .restart local v20    # "content":Ljava/lang/String;
    :cond_2
    move-object/from16 v7, v20

    .end local v20    # "content":Ljava/lang/String;
    .restart local v7    # "content":Ljava/lang/String;
    goto :goto_1

    .end local v21    # "msgs":Lorg/json/JSONArray;
    .local v7, "msgs":Lorg/json/JSONArray;
    .restart local v20    # "content":Ljava/lang/String;
    :cond_3
    move-object/from16 v19, v0

    move-object/from16 v21, v7

    move-object/from16 v7, v20

    .end local v20    # "content":Ljava/lang/String;
    .local v7, "content":Ljava/lang/String;
    .restart local v21    # "msgs":Lorg/json/JSONArray;
    goto :goto_1

    .line 453
    .end local v17    # "context":Ljava/lang/String;
    .end local v21    # "msgs":Lorg/json/JSONArray;
    .local v5, "context":Ljava/lang/String;
    .local v7, "msgs":Lorg/json/JSONArray;
    :cond_4
    move-object/from16 v19, v0

    move-object/from16 v17, v5

    move-object/from16 v21, v7

    .line 451
    .end local v5    # "context":Ljava/lang/String;
    .end local v7    # "msgs":Lorg/json/JSONArray;
    .end local v15    # "a":Lorg/json/JSONObject;
    .restart local v17    # "context":Ljava/lang/String;
    .restart local v21    # "msgs":Lorg/json/JSONArray;
    :goto_1
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, v17

    move-object/from16 v0, v19

    move-object/from16 v7, v21

    goto :goto_0

    .end local v17    # "context":Ljava/lang/String;
    .end local v21    # "msgs":Lorg/json/JSONArray;
    .restart local v5    # "context":Ljava/lang/String;
    .restart local v7    # "msgs":Lorg/json/JSONArray;
    :cond_5
    move-object/from16 v17, v5

    move-object/from16 v21, v7

    .end local v5    # "context":Ljava/lang/String;
    .end local v7    # "msgs":Lorg/json/JSONArray;
    .restart local v17    # "context":Ljava/lang/String;
    .restart local v21    # "msgs":Lorg/json/JSONArray;
    goto :goto_2

    .line 450
    .end local v14    # "i":I
    .end local v17    # "context":Ljava/lang/String;
    .end local v21    # "msgs":Lorg/json/JSONArray;
    .restart local v5    # "context":Ljava/lang/String;
    .restart local v7    # "msgs":Lorg/json/JSONArray;
    :cond_6
    move-object/from16 v17, v5

    move-object/from16 v21, v7

    .line 463
    .end local v5    # "context":Ljava/lang/String;
    .end local v7    # "msgs":Lorg/json/JSONArray;
    .restart local v17    # "context":Ljava/lang/String;
    .restart local v21    # "msgs":Lorg/json/JSONArray;
    :goto_2
    move-object v0, v13

    .line 464
    .local v0, "finalActions":Lorg/json/JSONArray;
    move-object v2, v11

    .line 465
    .local v2, "finalReply":Ljava/lang/String;
    new-instance v3, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1, v0, v2}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/AgentActivity;Lorg/json/JSONArray;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/mimax/ai/AgentActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 477
    .end local v0    # "finalActions":Lorg/json/JSONArray;
    .end local v2    # "finalReply":Ljava/lang/String;
    .end local v8    # "response":Ljava/lang/String;
    .end local v9    # "model":Ljava/lang/String;
    .end local v10    # "parsed":Lorg/json/JSONObject;
    .end local v11    # "reply":Ljava/lang/String;
    .end local v12    # "actions":Lorg/json/JSONArray;
    .end local v13    # "safe":Lorg/json/JSONArray;
    .end local v16    # "sys":Lorg/json/JSONObject;
    .end local v17    # "context":Ljava/lang/String;
    .end local v18    # "user":Lorg/json/JSONObject;
    .end local v21    # "msgs":Lorg/json/JSONArray;
    goto :goto_4

    .line 474
    :catch_0
    move-exception v0

    .line 475
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0645\u0647\u0645\u0629"

    goto :goto_3

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 476
    .local v2, "msg":Ljava/lang/String;
    :goto_3
    new-instance v3, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, v1, v2}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/mimax/ai/AgentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 478
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "msg":Ljava/lang/String;
    :goto_4
    return-void
.end method

.method synthetic lambda$uploadWorkspaceToPc$7$com-mimax-ai-AgentActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 257
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$uploadWorkspaceToPc$8$com-mimax-ai-AgentActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 260
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$uploadWorkspaceToPc$9$com-mimax-ai-AgentActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 21
    .param p1, "base"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    .line 219
    move-object/from16 v1, p0

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/AgentActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "mimax-workspace-upload.zip"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .line 221
    .local v2, "archive":Ljava/io/File;
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 222
    .local v0, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    iget-object v3, v1, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    const/16 v4, 0x7d0

    invoke-direct {v1, v3, v0, v4}, Lcom/mimax/ai/AgentActivity;->collectAll(Ljava/io/File;Ljava/util/ArrayList;I)V

    .line 223
    const-wide/16 v3, 0x0

    .line 224
    .local v3, "total":J
    new-instance v5, Ljava/util/zip/ZipOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v6}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 225
    .local v5, "zip":Ljava/util/zip/ZipOutputStream;
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 226
    .local v6, "buffer":[B
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, -0x1

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    .line 227
    .local v8, "file":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v11

    add-long/2addr v3, v11

    .line 228
    const-wide/32 v11, 0x6400000

    cmp-long v11, v3, v11

    if-gtz v11, :cond_1

    .line 229
    iget-object v11, v1, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v11

    invoke-virtual {v8}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v11

    .line 230
    .local v11, "rel":Ljava/lang/String;
    new-instance v12, Ljava/util/zip/ZipEntry;

    invoke-direct {v12, v11}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v12}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 231
    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v8}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 232
    .local v12, "in":Ljava/io/FileInputStream;
    :goto_1
    invoke-virtual {v12, v6}, Ljava/io/FileInputStream;->read([B)I

    move-result v13

    move v14, v13

    .local v14, "n":I
    if-eq v13, v10, :cond_0

    invoke-virtual {v5, v6, v9, v14}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_1

    .line 233
    :cond_0
    invoke-virtual {v12}, Ljava/io/FileInputStream;->close()V

    .line 234
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 235
    .end local v8    # "file":Ljava/io/File;
    .end local v11    # "rel":Ljava/lang/String;
    .end local v12    # "in":Ljava/io/FileInputStream;
    .end local v14    # "n":I
    goto :goto_0

    .line 228
    .restart local v8    # "file":Ljava/io/File;
    :cond_1
    new-instance v7, Ljava/lang/Exception;

    const-string v9, "\u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0623\u0643\u0628\u0631 \u0645\u0646 \u062d\u062f \u0627\u0644\u0631\u0641\u0639 (100MB)."

    invoke-direct {v7, v9}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "archive":Ljava/io/File;
    .end local p1    # "base":Ljava/lang/String;
    .end local p2    # "key":Ljava/lang/String;
    throw v7

    .line 236
    .end local v8    # "file":Ljava/io/File;
    .restart local v2    # "archive":Ljava/io/File;
    .restart local p1    # "base":Ljava/lang/String;
    .restart local p2    # "key":Ljava/lang/String;
    :cond_2
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 237
    new-instance v7, Ljava/net/URL;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v11, p1

    :try_start_1
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, "/upload"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    check-cast v7, Ljava/net/HttpURLConnection;

    .line 238
    .local v7, "c":Ljava/net/HttpURLConnection;
    const-string v8, "POST"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 239
    const/16 v8, 0x3a98

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 240
    const v8, 0x2bf20

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 241
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 242
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    .line 243
    const-string v8, "X-MiMax-Token"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v12, p2

    :try_start_2
    invoke-virtual {v7, v8, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    const-string v8, "Content-Type"

    const-string v13, "application/zip"

    invoke-virtual {v7, v8, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    .line 246
    .local v8, "out":Ljava/io/OutputStream;
    new-instance v13, Ljava/io/FileInputStream;

    invoke-direct {v13, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 247
    .local v13, "in":Ljava/io/FileInputStream;
    :goto_2
    invoke-virtual {v13, v6}, Ljava/io/FileInputStream;->read([B)I

    move-result v14

    move v15, v14

    .local v15, "n":I
    if-eq v14, v10, :cond_3

    invoke-virtual {v8, v6, v9, v15}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2

    .line 248
    :cond_3
    invoke-virtual {v13}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 249
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9

    .line 250
    .local v9, "status":I
    const/16 v10, 0x190

    if-ge v9, v10, :cond_4

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    goto :goto_3

    :cond_4
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v10

    .line 251
    .local v10, "response":Ljava/io/InputStream;
    :goto_3
    new-instance v14, Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    .end local v0    # "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    .local v16, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    new-instance v0, Ljava/io/InputStreamReader;

    move-wide/from16 v17, v3

    .end local v3    # "total":J
    .local v17, "total":J
    const-string v3, "UTF-8"

    invoke-direct {v0, v10, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v14, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v0, v14

    .line 252
    .local v0, "reader":Ljava/io/BufferedReader;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 253
    .local v3, "text":Ljava/lang/StringBuilder;
    :goto_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v14, v4

    .local v14, "line":Ljava/lang/String;
    if-eqz v4, :cond_5

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 254
    :cond_5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 255
    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v19, v0

    .end local v0    # "reader":Ljava/io/BufferedReader;
    .local v19, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    .line 256
    .local v0, "result":Lorg/json/JSONObject;
    const-string v4, "ok"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v3

    .end local v3    # "text":Ljava/lang/StringBuilder;
    .local v20, "text":Ljava/lang/StringBuilder;
    const-string v3, "\u062a\u0645 \u0631\u0641\u0639 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644. \u0627\u0644\u0639\u0646\u0627\u0635\u0631: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "files"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u064a\u0645\u0643\u0646\u0643 \u0627\u0644\u0622\u0646 \u062a\u0634\u063a\u064a\u0644 \u0628\u0646\u0627\u0621 APK \u0639\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .end local v20    # "text":Ljava/lang/StringBuilder;
    .restart local v3    # "text":Ljava/lang/StringBuilder;
    :cond_6
    move-object/from16 v20, v3

    .end local v3    # "text":Ljava/lang/StringBuilder;
    .restart local v20    # "text":Ljava/lang/StringBuilder;
    const-string v3, "error"

    const-string v4, "\u0641\u0634\u0644 \u0627\u0644\u0631\u0641\u0639"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 257
    .local v3, "message":Ljava/lang/String;
    :goto_5
    new-instance v4, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda12;

    invoke-direct {v4, v1, v3}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/mimax/ai/AgentActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 261
    .end local v0    # "result":Lorg/json/JSONObject;
    .end local v3    # "message":Ljava/lang/String;
    .end local v5    # "zip":Ljava/util/zip/ZipOutputStream;
    .end local v6    # "buffer":[B
    .end local v7    # "c":Ljava/net/HttpURLConnection;
    .end local v8    # "out":Ljava/io/OutputStream;
    .end local v9    # "status":I
    .end local v10    # "response":Ljava/io/InputStream;
    .end local v13    # "in":Ljava/io/FileInputStream;
    .end local v14    # "line":Ljava/lang/String;
    .end local v15    # "n":I
    .end local v16    # "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    .end local v17    # "total":J
    .end local v19    # "reader":Ljava/io/BufferedReader;
    .end local v20    # "text":Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_a

    .line 258
    :catch_0
    move-exception v0

    goto :goto_8

    .line 261
    :catchall_0
    move-exception v0

    goto :goto_6

    .line 258
    :catch_1
    move-exception v0

    goto :goto_7

    .line 261
    :catchall_1
    move-exception v0

    move-object/from16 v11, p1

    :goto_6
    move-object/from16 v12, p2

    goto :goto_b

    .line 258
    :catch_2
    move-exception v0

    move-object/from16 v11, p1

    :goto_7
    move-object/from16 v12, p2

    .line 259
    .local v0, "e":Ljava/lang/Exception;
    :goto_8
    :try_start_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0641\u0634\u0644 \u0631\u0641\u0639 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_7

    const-string v4, "\u062e\u0637\u0623 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    goto :goto_9

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    :goto_9
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 260
    .restart local v3    # "message":Ljava/lang/String;
    new-instance v4, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda13;

    invoke-direct {v4, v1, v3}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/AgentActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/mimax/ai/AgentActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 261
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v3    # "message":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    :goto_a
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 262
    :cond_8
    return-void

    .line 261
    :catchall_2
    move-exception v0

    :goto_b
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_9
    throw v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 9
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 176
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 177
    const/4 v0, -0x1

    if-ne p2, v0, :cond_5

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 178
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 180
    .local v1, "uri":Landroid/net/Uri;
    const/16 v2, 0x48

    if-ne p1, v2, :cond_1

    .line 181
    :try_start_0
    invoke-direct {p0, v1}, Lcom/mimax/ai/AgentActivity;->exportWorkspaceTo(Landroid/net/Uri;)V

    .line 182
    return-void

    .line 201
    :catch_0
    move-exception v0

    goto/16 :goto_2

    .line 184
    :cond_1
    const/16 v2, 0x47

    if-eq p1, v2, :cond_2

    return-void

    .line 185
    :cond_2
    invoke-direct {p0, v1}, Lcom/mimax/ai/AgentActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 186
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".zip"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 187
    invoke-direct {p0, v1}, Lcom/mimax/ai/AgentActivity;->importZip(Landroid/net/Uri;)V

    .line 188
    iput-object v2, p0, Lcom/mimax/ai/AgentActivity;->attachedName:Ljava/lang/String;

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0645 \u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0645\u0634\u0631\u0648\u0639 ZIP \u0625\u0644\u0649 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644.\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mimax/ai/AgentActivity;->snapshot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/AgentActivity;->attachedText:Ljava/lang/String;

    .line 190
    const-string v0, "\u062a\u0645 \u0641\u0643 \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u062f\u0627\u062e\u0644 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644"

    invoke-direct {p0, v0}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 192
    :cond_3
    invoke-virtual {p0}, Lcom/mimax/ai/AgentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 193
    .local v3, "in":Ljava/io/InputStream;
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 194
    .local v4, "buf":[B
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 195
    .local v5, "out":Ljava/io/ByteArrayOutputStream;
    :goto_0
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-eq v6, v0, :cond_4

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    const v8, 0x19000

    if-ge v6, v8, :cond_4

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 196
    :cond_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 197
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    const-string v8, "UTF-8"

    invoke-direct {v0, v6, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/AgentActivity;->attachedText:Ljava/lang/String;

    .line 198
    iput-object v2, p0, Lcom/mimax/ai/AgentActivity;->attachedName:Ljava/lang/String;

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062a\u0645 \u0625\u0631\u0641\u0627\u0642 \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/mimax/ai/AgentActivity;->attachedName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 201
    .end local v2    # "name":Ljava/lang/String;
    .end local v3    # "in":Ljava/io/InputStream;
    .end local v4    # "buf":[B
    .end local v5    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v7    # "n":I
    :goto_1
    goto :goto_3

    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631\u062a \u0627\u0644\u0639\u0645\u0644\u064a\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/AgentActivity;->toast(Ljava/lang/String;)V

    .line 202
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    return-void

    .line 177
    .end local v1    # "uri":Landroid/net/Uri;
    :cond_5
    :goto_4
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 16
    .param p1, "state"    # Landroid/os/Bundle;

    .line 51
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/AgentActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "workspace"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    .line 53
    iget-object v1, v0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 54
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/AgentActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, -0xe8ded3

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 55
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/AgentActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 57
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 58
    .local v1, "root":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 59
    const/16 v4, 0xc

    invoke-direct {v0, v4}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {v0, v6}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v6}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v5, v7, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 60
    const v4, -0xb0908

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 61
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    .local v4, "title":Landroid/widget/TextView;
    const-string v5, "Mi_Max Ai Agent"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 64
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 65
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 66
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x30

    invoke-direct {v0, v7}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    .local v5, "info":Landroid/widget/TextView;
    const-string v8, "\u0648\u0643\u064a\u0644 \u0628\u0631\u0645\u062c\u064a \u064a\u0639\u0645\u0644 \u0628\u0646\u0645\u0648\u0630\u062c OpenRouter. \u064a\u0633\u062a\u0648\u0631\u062f \u0645\u0634\u0631\u0648\u0639 ZIP\u060c \u064a\u0642\u0631\u0623 \u0645\u0644\u0641\u0627\u062a\u0647 \u0648\u064a\u0642\u062a\u0631\u062d \u062a\u0639\u062f\u064a\u0644\u0627\u062a \u0644\u0627 \u062a\u064f\u062d\u0641\u0638 \u0625\u0644\u0627 \u0628\u0639\u062f \u0645\u0648\u0627\u0641\u0642\u062a\u0643. \u064a\u0645\u0643\u0646\u0643 \u0631\u0641\u0639 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0625\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u0648\u062a\u0634\u063a\u064a\u0644 \u0628\u0646\u0627\u0621 Gradle."

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const v8, -0xac9d8d

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    .line 74
    iget-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    const-string v11, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0645\u0647\u0645\u0629: \u062d\u0644\u0651\u0644 \u0645\u0644\u0641\u0627\u064b\u060c \u0623\u0646\u0634\u0626 \u0643\u0648\u062f\u0627\u064b\u060c \u0623\u0648 \u0639\u062f\u0651\u0644 \u0645\u0634\u0631\u0648\u0639\u0627\u064b \u062f\u0627\u062e\u0644 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644..."

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setTextSize(F)V

    .line 76
    iget-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    const/4 v11, 0x3

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setMinLines(I)V

    .line 77
    iget-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    const v11, 0x800033

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setGravity(I)V

    .line 78
    iget-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    invoke-virtual {v10, v9}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 79
    iget-object v10, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    const/16 v11, 0xa

    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v6}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v6}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v15

    invoke-virtual {v10, v12, v13, v14, v15}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 80
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 81
    .local v10, "tp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 82
    iget-object v12, v0, Lcom/mimax/ai/AgentActivity;->task:Landroid/widget/EditText;

    invoke-virtual {v1, v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    new-instance v12, Landroid/widget/Button;

    invoke-direct {v12, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 85
    .local v12, "pick":Landroid/widget/Button;
    const-string v13, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0645\u0644\u0641 \u0646\u0635\u064a \u0623\u0648 \u0645\u0634\u0631\u0648\u0639 ZIP"

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 86
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 87
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x2c

    invoke-direct {v0, v15}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v7

    invoke-direct {v14, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    new-instance v7, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda14;

    invoke-direct {v7, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v12, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    .line 91
    iget-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    invoke-virtual {v7, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 92
    iget-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    const-string v14, "\u0639\u0646\u0648\u0627\u0646 PC Bridge \u0645\u062b\u0644 http://192.168.1.5:8765"

    invoke-virtual {v7, v14}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 94
    iget-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    invoke-virtual {v7, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 95
    iget-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    invoke-virtual {v7, v9}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 96
    iget-object v7, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v6

    invoke-virtual {v7, v14, v13, v6, v13}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 97
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcHost:Landroid/widget/EditText;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v14

    invoke-direct {v7, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    .line 100
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 101
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    const-string v7, "\u0631\u0645\u0632 PC Bridge"

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 103
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 104
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 105
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v11}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v14

    invoke-virtual {v6, v7, v13, v14, v13}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 106
    iget-object v6, v0, Lcom/mimax/ai/AgentActivity;->pcToken:Landroid/widget/EditText;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v14

    invoke-direct {v7, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 109
    .local v6, "uploadPc":Landroid/widget/Button;
    const-string v7, "\u0631\u0641\u0639 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0625\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-virtual {v6, v13}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 111
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v14

    invoke-direct {v7, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v7, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda15;

    invoke-direct {v7, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 115
    .local v7, "buildPc":Landroid/widget/Button;
    const-string v14, "\u0628\u0646\u0627\u0621 APK \u0639\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631"

    invoke-virtual {v7, v14}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 116
    invoke-virtual {v7, v13}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 117
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v11

    invoke-direct {v14, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v11, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda1;

    invoke-direct {v11, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v7, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    new-instance v11, Landroid/widget/Button;

    invoke-direct {v11, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 121
    .local v11, "send":Landroid/widget/Button;
    const-string v14, "\u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0645\u0647\u0645\u0629 \u0625\u0644\u0649 \u0627\u0644\u0648\u0643\u064a\u0644"

    invoke-virtual {v11, v14}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 122
    invoke-virtual {v11, v13}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 123
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x2e

    invoke-direct {v0, v15}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v15

    invoke-direct {v14, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance v14, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda2;

    invoke-direct {v14, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v11, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    new-instance v14, Landroid/widget/ScrollView;

    invoke-direct {v14, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 127
    .local v14, "sc":Landroid/widget/ScrollView;
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v15, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    .line 128
    iget-object v15, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644: "

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v13, v0, Lcom/mimax/ai/AgentActivity;->workspace:Ljava/io/File;

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, "\n\u0627\u0631\u0641\u0642 \u0645\u0644\u0641\u0627\u064b \u0623\u0648 \u0627\u0643\u062a\u0628 \u0645\u0647\u0645\u0629 \u062b\u0645 \u0623\u0631\u0633\u0644\u0647\u0627."

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    iget-object v9, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 130
    iget-object v2, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 131
    iget-object v2, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 132
    iget-object v2, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    const/16 v3, 0xa

    invoke-direct {v0, v3}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v3}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v3}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v3}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v8, v9, v13, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 133
    iget-object v2, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 134
    iget-object v2, v0, Lcom/mimax/ai/AgentActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v14, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 135
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct {v2, v3, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 136
    .local v2, "sp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 137
    invoke-virtual {v1, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    .line 140
    iget-object v3, v0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    const-string v8, "\u0627\u0639\u062a\u0645\u0627\u062f \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a \u0648\u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v3, v0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 142
    iget-object v3, v0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setEnabled(Z)V

    .line 143
    iget-object v3, v0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v0, v9}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v9

    const/4 v13, -0x1

    invoke-direct {v8, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    iget-object v3, v0, Lcom/mimax/ai/AgentActivity;->apply:Landroid/widget/Button;

    new-instance v8, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda3;

    invoke-direct {v8, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 147
    .local v3, "exportWorkspace":Landroid/widget/Button;
    const-string v8, "\u062a\u0635\u062f\u064a\u0631 \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 ZIP"

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 148
    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 149
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2c

    invoke-direct {v0, v9}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v9

    const/4 v13, -0x1

    invoke-direct {v8, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance v8, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda4;

    invoke-direct {v8, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 159
    .local v8, "back":Landroid/widget/Button;
    const-string v9, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 Mi_Max Ai"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 160
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 161
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x2a

    invoke-direct {v0, v13}, Lcom/mimax/ai/AgentActivity;->dp(I)I

    move-result v13

    const/4 v15, -0x1

    invoke-direct {v9, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v9, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0}, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/AgentActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    invoke-virtual {v0, v1}, Lcom/mimax/ai/AgentActivity;->setContentView(Landroid/view/View;)V

    .line 164
    invoke-static {v0, v1}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 165
    return-void
.end method
