.class final Lcom/mimax/ai/ExtensionRuntime;
.super Ljava/lang/Object;
.source "ExtensionRuntime.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fileActions(Landroid/content/Context;Ljava/io/File;)Ljava/util/ArrayList;
    .locals 21
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "selected"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 29
    move-object/from16 v1, p0

    const-string v2, ""

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 30
    .local v3, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 31
    .local v4, "dirs":[Ljava/io/File;
    if-eqz v4, :cond_a

    if-eqz p1, :cond_a

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    move-object/from16 v17, v4

    goto/16 :goto_5

    .line 32
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 33
    .local v5, "filename":Ljava/lang/String;
    array-length v6, v4

    const/4 v0, 0x0

    move v7, v0

    :goto_0
    if-ge v7, v6, :cond_9

    aget-object v8, v4, v7

    .line 34
    .local v8, "dir":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    goto/16 :goto_4

    .line 35
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v9, "manifest.json"

    invoke-direct {v0, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v0

    .line 37
    .local v9, "manifest":Ljava/io/File;
    :try_start_0
    invoke-static {v9}, Lcom/mimax/ai/ExtensionRuntime;->readManifest(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    .line 38
    .local v0, "m":Lorg/json/JSONObject;
    const-string v10, "id"

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 39
    .local v10, "id":Ljava/lang/String;
    invoke-static {v1, v10}, Lcom/mimax/ai/ExtensionState;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    goto/16 :goto_4

    .line 40
    :cond_2
    const-string v11, "read_selected_file"

    invoke-static {v1, v10, v11}, Lcom/mimax/ai/ExtensionState;->permissionGranted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    goto/16 :goto_4

    .line 41
    :cond_3
    const-string v11, "file_action"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 42
    .local v11, "action":Lorg/json/JSONObject;
    if-nez v11, :cond_4

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    goto/16 :goto_4

    .line 43
    :cond_4
    const-string v12, "filename"

    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 44
    .local v12, "exactName":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    if-nez v13, :cond_5

    :try_start_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v13, :cond_5

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    goto/16 :goto_4

    .line 57
    .end local v0    # "m":Lorg/json/JSONObject;
    .end local v10    # "id":Ljava/lang/String;
    .end local v11    # "action":Lorg/json/JSONObject;
    .end local v12    # "exactName":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v20, v8

    goto/16 :goto_3

    .line 45
    .restart local v0    # "m":Lorg/json/JSONObject;
    .restart local v10    # "id":Ljava/lang/String;
    .restart local v11    # "action":Lorg/json/JSONObject;
    .restart local v12    # "exactName":Ljava/lang/String;
    :cond_5
    :try_start_2
    const-string v13, "extensions"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    .line 46
    .local v13, "extensions":Lorg/json/JSONArray;
    if-nez v13, :cond_6

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    goto/16 :goto_4

    .line 47
    :cond_6
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_8

    .line 48
    invoke-virtual {v13, v14, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 49
    .local v1, "ext":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_7

    invoke-virtual {v5, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_7

    .line 50
    new-instance v15, Lorg/json/JSONObject;

    move-object/from16 v16, v1

    .end local v1    # "ext":Ljava/lang/String;
    .local v16, "ext":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v15, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v1, v15

    .line 51
    .local v1, "copy":Lorg/json/JSONObject;
    const-string v15, "_file_action_label"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5

    move-object/from16 v17, v4

    .end local v4    # "dirs":[Ljava/io/File;
    .local v17, "dirs":[Ljava/io/File;
    :try_start_3
    const-string v4, "label"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    move-object/from16 v18, v5

    .end local v5    # "filename":Ljava/lang/String;
    .local v18, "filename":Ljava/lang/String;
    :try_start_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    move/from16 v19, v6

    :try_start_5
    const-string v6, "\u062a\u0634\u063a\u064a\u0644 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "name"
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    move-object/from16 v20, v8

    .end local v8    # "dir":Ljava/io/File;
    .local v20, "dir":Ljava/io/File;
    :try_start_6
    const-string v8, "\u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v0, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    const-string v4, "_file_action_handler"

    const-string v5, "handler"

    invoke-virtual {v11, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 53
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 54
    goto :goto_3

    .line 57
    .end local v0    # "m":Lorg/json/JSONObject;
    .end local v1    # "copy":Lorg/json/JSONObject;
    .end local v10    # "id":Ljava/lang/String;
    .end local v11    # "action":Lorg/json/JSONObject;
    .end local v12    # "exactName":Ljava/lang/String;
    .end local v13    # "extensions":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .end local v16    # "ext":Ljava/lang/String;
    :catch_1
    move-exception v0

    goto :goto_3

    .end local v20    # "dir":Ljava/io/File;
    .restart local v8    # "dir":Ljava/io/File;
    :catch_2
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v0

    move/from16 v19, v6

    :goto_2
    move-object/from16 v20, v8

    .end local v8    # "dir":Ljava/io/File;
    .restart local v20    # "dir":Ljava/io/File;
    goto :goto_3

    .end local v18    # "filename":Ljava/lang/String;
    .end local v20    # "dir":Ljava/io/File;
    .restart local v5    # "filename":Ljava/lang/String;
    .restart local v8    # "dir":Ljava/io/File;
    :catch_4
    move-exception v0

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v20, v8

    .end local v5    # "filename":Ljava/lang/String;
    .end local v8    # "dir":Ljava/io/File;
    .restart local v18    # "filename":Ljava/lang/String;
    .restart local v20    # "dir":Ljava/io/File;
    goto :goto_3

    .line 49
    .end local v17    # "dirs":[Ljava/io/File;
    .end local v18    # "filename":Ljava/lang/String;
    .end local v20    # "dir":Ljava/io/File;
    .restart local v0    # "m":Lorg/json/JSONObject;
    .local v1, "ext":Ljava/lang/String;
    .restart local v4    # "dirs":[Ljava/io/File;
    .restart local v5    # "filename":Ljava/lang/String;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v10    # "id":Ljava/lang/String;
    .restart local v11    # "action":Lorg/json/JSONObject;
    .restart local v12    # "exactName":Ljava/lang/String;
    .restart local v13    # "extensions":Lorg/json/JSONArray;
    .restart local v14    # "i":I
    :cond_7
    move-object/from16 v16, v1

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v20, v8

    .line 47
    .end local v1    # "ext":Ljava/lang/String;
    .end local v4    # "dirs":[Ljava/io/File;
    .end local v5    # "filename":Ljava/lang/String;
    .end local v8    # "dir":Ljava/io/File;
    .restart local v17    # "dirs":[Ljava/io/File;
    .restart local v18    # "filename":Ljava/lang/String;
    .restart local v20    # "dir":Ljava/io/File;
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    move/from16 v6, v19

    move-object/from16 v8, v20

    goto/16 :goto_1

    .end local v17    # "dirs":[Ljava/io/File;
    .end local v18    # "filename":Ljava/lang/String;
    .end local v20    # "dir":Ljava/io/File;
    .restart local v4    # "dirs":[Ljava/io/File;
    .restart local v5    # "filename":Ljava/lang/String;
    .restart local v8    # "dir":Ljava/io/File;
    :cond_8
    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v20, v8

    .end local v4    # "dirs":[Ljava/io/File;
    .end local v5    # "filename":Ljava/lang/String;
    .end local v8    # "dir":Ljava/io/File;
    .restart local v17    # "dirs":[Ljava/io/File;
    .restart local v18    # "filename":Ljava/lang/String;
    .restart local v20    # "dir":Ljava/io/File;
    goto :goto_3

    .line 57
    .end local v0    # "m":Lorg/json/JSONObject;
    .end local v10    # "id":Ljava/lang/String;
    .end local v11    # "action":Lorg/json/JSONObject;
    .end local v12    # "exactName":Ljava/lang/String;
    .end local v13    # "extensions":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .end local v17    # "dirs":[Ljava/io/File;
    .end local v18    # "filename":Ljava/lang/String;
    .end local v20    # "dir":Ljava/io/File;
    .restart local v4    # "dirs":[Ljava/io/File;
    .restart local v5    # "filename":Ljava/lang/String;
    .restart local v8    # "dir":Ljava/io/File;
    :catch_5
    move-exception v0

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v20, v8

    .end local v4    # "dirs":[Ljava/io/File;
    .end local v5    # "filename":Ljava/lang/String;
    .end local v8    # "dir":Ljava/io/File;
    .restart local v17    # "dirs":[Ljava/io/File;
    .restart local v18    # "filename":Ljava/lang/String;
    .restart local v20    # "dir":Ljava/io/File;
    :goto_3
    nop

    .line 33
    .end local v9    # "manifest":Ljava/io/File;
    .end local v20    # "dir":Ljava/io/File;
    :goto_4
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    move/from16 v6, v19

    goto/16 :goto_0

    .line 59
    .end local v17    # "dirs":[Ljava/io/File;
    .end local v18    # "filename":Ljava/lang/String;
    .restart local v4    # "dirs":[Ljava/io/File;
    .restart local v5    # "filename":Ljava/lang/String;
    :cond_9
    return-object v3

    .line 31
    .end local v5    # "filename":Ljava/lang/String;
    :cond_a
    move-object/from16 v17, v4

    .end local v4    # "dirs":[Ljava/io/File;
    .restart local v17    # "dirs":[Ljava/io/File;
    :goto_5
    return-object v3
.end method

.method static synthetic lambda$run$0(Landroid/app/Activity;)V
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;

    .line 101
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 102
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionRecoveryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 104
    :cond_0
    return-void
.end method

.method static readManifest(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 6
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x20000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    .line 64
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 65
    .local v0, "in":Ljava/io/FileInputStream;
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 66
    .local v1, "data":[B
    const/4 v2, 0x0

    .line 67
    .local v2, "off":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .line 68
    .end local v4    # "n":I
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 69
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v3

    .line 63
    .end local v0    # "in":Ljava/io/FileInputStream;
    .end local v1    # "data":[B
    .end local v2    # "off":I
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0645\u0644\u0641 \u062a\u0639\u0631\u064a\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static root(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 25
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "extensions"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static run(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 7
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "manifest"    # Lorg/json/JSONObject;
    .param p2, "selectedFile"    # Ljava/io/File;

    .line 73
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 74
    .local v0, "extensionId":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    invoke-static {p0, v0}, Lcom/mimax/ai/ExtensionState;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 75
    const-string v1, "\u0647\u0630\u0647 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0645\u0639\u0637\u0644\u0629. \u0627\u0641\u062a\u062d \u0648\u0636\u0639 \u0627\u0644\u0635\u064a\u0627\u0646\u0629 \u0644\u0625\u0639\u0627\u062f\u0629 \u062a\u0641\u0639\u064a\u0644\u0647\u0627."

    invoke-static {p0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 76
    return-void

    .line 78
    :cond_0
    const-string v2, "permissions"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 79
    .local v2, "required":Lorg/json/JSONArray;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    if-eqz v2, :cond_2

    .line 80
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 81
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 82
    .local v5, "permission":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {p0, v0, v5}, Lcom/mimax/ai/ExtensionState;->permissionGranted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062a\u062d\u062a\u0627\u062c \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0625\u0644\u0649 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0629: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " \u0645\u0646 \u0645\u062f\u064a\u0631 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a."

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 84
    return-void

    .line 80
    .end local v5    # "permission":Ljava/lang/String;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 88
    .end local v4    # "i":I
    :cond_2
    const-string v4, "action"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 89
    .local v4, "action":Lorg/json/JSONObject;
    if-nez v4, :cond_3

    .line 90
    const-string v5, "_file_action_handler"

    invoke-virtual {p1, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 91
    :cond_3
    const-string v5, "handler"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    nop

    .line 92
    .local v1, "handler":Ljava/lang/String;
    const-string v5, "javascript"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-static {p0, v0}, Lcom/mimax/ai/ExtensionState;->begin(Landroid/content/Context;Ljava/lang/String;)V

    .line 95
    :cond_4
    :try_start_0
    invoke-static {p0, v0, p2}, Lcom/mimax/ai/ExtensionScriptRuntime;->execute(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V

    .line 96
    const-string v5, "JavaScript extension completed."

    invoke-static {p0, v0, v5}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    :goto_2
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearActive(Landroid/content/Context;)V

    .line 107
    goto :goto_3

    .line 97
    :catchall_0
    move-exception v5

    .line 98
    .local v5, "error":Ljava/lang/Throwable;
    :try_start_1
    invoke-static {p0, v0, v5}, Lcom/mimax/ai/ExtensionState;->recordFailure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 99
    const-string v6, "\u0641\u0634\u0644 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0648\u062a\u0645 \u062a\u0639\u0637\u064a\u0644\u0647\u0627 \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b."

    invoke-static {p0, v6, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 100
    new-instance v3, Lcom/mimax/ai/ExtensionRuntime$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ExtensionRuntime$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .end local v5    # "error":Ljava/lang/Throwable;
    goto :goto_2

    .line 108
    :goto_3
    return-void

    .line 106
    :catchall_1
    move-exception v3

    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearActive(Landroid/content/Context;)V

    .line 107
    throw v3

    .line 113
    :cond_5
    invoke-static {p0, v1, p2}, Lcom/mimax/ai/ExtensionRuntime;->runHandler(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V

    .line 114
    return-void
.end method

.method static runHandler(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V
    .locals 4
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "handler"    # Ljava/lang/String;
    .param p2, "selectedFile"    # Ljava/io/File;

    .line 119
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "logo_bin_extractor"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_1

    :sswitch_1
    const-string v1, "open_capabilities"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_2
    const-string v1, "open_pc_bridge"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto :goto_1

    :sswitch_3
    const-string v1, "open_terminal"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_4
    const-string v1, "open_agent"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_5
    const-string v1, "open_browser"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_6
    const-string v1, "open_backup"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_7
    const-string v1, "open_language_pack"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 147
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearActive(Landroid/content/Context;)V

    goto :goto_2

    .line 144
    :pswitch_0
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/RemotePcActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 145
    return-void

    .line 141
    :pswitch_1
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/BackupActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 142
    return-void

    .line 138
    :pswitch_2
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/CapabilityActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 139
    return-void

    .line 135
    :pswitch_3
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/AgentActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 136
    return-void

    .line 132
    :pswitch_4
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/BrowserActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 133
    return-void

    .line 129
    :pswitch_5
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/TerminalActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 130
    return-void

    .line 124
    :pswitch_6
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/LogoBinActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 125
    .local v1, "intent":Landroid/content/Intent;
    if-eqz p2, :cond_1

    const-string v2, "file_path"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    :cond_1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 127
    return-void

    .line 121
    .end local v1    # "intent":Landroid/content/Intent;
    :pswitch_7
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimax/ai/LanguagePackActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 122
    return-void

    .line 148
    :goto_2
    const-string v1, "\u0647\u0630\u0627 \u0627\u0644\u0625\u062c\u0631\u0627\u0621 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0641\u064a \u0625\u0635\u062f\u0627\u0631 \u0645\u062d\u0631\u0643 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a \u0627\u0644\u062d\u0627\u0644\u064a."

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    goto :goto_3

    .line 150
    :catch_0
    move-exception v1

    .line 151
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearActive(Landroid/content/Context;)V

    .line 152
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 154
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x26e0f295 -> :sswitch_7
        -0x20c37aa9 -> :sswitch_6
        0x26050e33 -> :sswitch_5
        0x28306cd0 -> :sswitch_4
        0x3d4e10d1 -> :sswitch_3
        0x4c40d7a0 -> :sswitch_2
        0x544a5b8b -> :sswitch_1
        0x78ccb958 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
