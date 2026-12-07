.class public Lcom/mimax/ai/ExtensionDeveloperActivity;
.super Landroid/app/Activity;
.source "ExtensionDeveloperActivity.java"


# instance fields
.field private pendingProjectId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 21
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 2
    .param p1, "hint"    # Ljava/lang/String;

    .line 99
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .local v0, "e":Landroid/widget/EditText;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private zipTree(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)V
    .locals 11
    .param p1, "root"    # Ljava/io/File;
    .param p2, "current"    # Ljava/io/File;
    .param p3, "zip"    # Ljava/util/zip/ZipOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "children":[Ljava/io/File;
    if-nez v0, :cond_0

    return-void

    .line 89
    :cond_0
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 90
    .local v1, "buffer":[B
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 91
    .local v5, "child":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-direct {p0, p1, v5, p3}, Lcom/mimax/ai/ExtensionDeveloperActivity;->zipTree(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)V

    goto :goto_2

    .line 92
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v6

    .line 93
    .local v6, "name":Ljava/lang/String;
    new-instance v7, Ljava/util/zip/ZipEntry;

    invoke-direct {v7, v6}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v7}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 94
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 95
    .local v7, "in":Ljava/io/FileInputStream;
    :goto_1
    invoke-virtual {v7, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    move v9, v8

    .local v9, "n":I
    const/4 v10, -0x1

    if-eq v8, v10, :cond_2

    invoke-virtual {p3, v1, v3, v9}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_1

    .line 96
    :cond_2
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p3}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 90
    .end local v5    # "child":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "in":Ljava/io/FileInputStream;
    .end local v9    # "n":I
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 98
    :cond_3
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-mimax-ai-ExtensionDeveloperActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 17
    .param p1, "id"    # Landroid/widget/EditText;
    .param p2, "name"    # Landroid/widget/EditText;
    .param p3, "handler"    # Landroid/widget/EditText;
    .param p4, "label"    # Landroid/widget/EditText;
    .param p5, "v"    # Landroid/view/View;

    .line 36
    move-object/from16 v1, p0

    const-string v0, "UTF-8"

    const-string v2, "\u062d\u0633\u0646\u0627\u064b"

    const-string v3, "javascript"

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 37
    .local v5, "safeId":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 38
    .local v6, "safeName":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 39
    .local v7, "h":Ljava/lang/String;
    const-string v8, "[A-Za-z0-9._-]{2,64}"

    invoke-virtual {v5, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    .line 40
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 41
    .local v8, "m":Lorg/json/JSONObject;
    const-string v9, "id"

    invoke-virtual {v8, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "name"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "version"

    const-string v10, "1.0.0"

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 42
    const-string v9, "description"

    const-string v10, "\u0625\u0636\u0627\u0641\u0629 \u062a\u0645 \u0625\u0646\u0634\u0627\u0624\u0647\u0627 \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 Mi_Max Extension Developer."

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 43
    const-string v9, "runtime"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    move-object v10, v3

    goto :goto_0

    :cond_0
    const-string v10, "declarative"

    :goto_0
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 44
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .local v9, "action":Lorg/json/JSONObject;
    const-string v10, "label"

    invoke-virtual/range {p4 .. p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1

    move-object v11, v6

    goto :goto_1

    :cond_1
    invoke-virtual/range {p4 .. p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    :goto_1
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "handler"

    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    const-string v10, "action"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 46
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 47
    .local v10, "perms":Lorg/json/JSONArray;
    const/4 v11, 0x7

    new-array v12, v11, [Ljava/lang/String;

    const-string v13, "ui_control"

    const/4 v14, 0x0

    aput-object v13, v12, v14

    const-string v13, "theme_control"

    const/4 v15, 0x1

    aput-object v13, v12, v15

    const-string v13, "app_settings"

    const/4 v15, 0x2

    aput-object v13, v12, v15

    const-string v13, "app_navigation"

    const/16 v16, 0x3

    aput-object v13, v12, v16

    const-string v13, "read_selected_file"

    const/16 v16, 0x4

    aput-object v13, v12, v16

    const-string v13, "write_selected_file"

    const/16 v16, 0x5

    aput-object v13, v12, v16

    const-string v13, "manage_extensions"

    const/16 v16, 0x6

    aput-object v13, v12, v16

    :goto_2
    if-ge v14, v11, :cond_2

    aget-object v13, v12, v14

    .local v13, "permission":Ljava/lang/String;
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .end local v13    # "permission":Ljava/lang/String;
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 48
    :cond_2
    const-string v11, "permissions"

    invoke-virtual {v8, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    new-instance v11, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->getFilesDir()Ljava/io/File;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "extension_projects/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v11, "dir":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0627\u0644\u0645\u0634\u0631\u0648\u0639."

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p1    # "id":Landroid/widget/EditText;
    .end local p2    # "name":Landroid/widget/EditText;
    .end local p3    # "handler":Landroid/widget/EditText;
    .end local p4    # "label":Landroid/widget/EditText;
    .end local p5    # "v":Landroid/view/View;
    throw v0

    .line 50
    .restart local p1    # "id":Landroid/widget/EditText;
    .restart local p2    # "name":Landroid/widget/EditText;
    .restart local p3    # "handler":Landroid/widget/EditText;
    .restart local p4    # "label":Landroid/widget/EditText;
    .restart local p5    # "v":Landroid/view/View;
    :cond_4
    :goto_3
    new-instance v12, Ljava/io/File;

    const-string v13, "manifest.json"

    invoke-direct {v12, v11, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v12, "out":Ljava/io/File;
    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .local v13, "stream":Ljava/io/FileOutputStream;
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V

    .line 51
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 52
    new-instance v3, Ljava/io/File;

    const-string v14, "main.js"

    invoke-direct {v3, v11, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    .local v3, "js":Ljava/io/File;
    new-instance v14, Ljava/io/FileOutputStream;

    invoke-direct {v14, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 54
    .local v14, "script":Ljava/io/FileOutputStream;
    const-string v15, "// Mi_Max Ai Extension API v2.0\napi.toast(\'Hello from your extension\');\n// api.showUi(JSON.stringify({title:\'My extension\',items:[{type:\'text\',text:\'Welcome\'},{type:\'button\',text:\'Open Logo tool\',action:\'tool:logo_bin\'}]}));\n// api.applyTheme(JSON.stringify({base:\'#10131F\',surface:\'#1B2030\',surface2:\'#252C40\',line:\'#39425B\',tx:\'#F3F5FF\',mut:\'#A8B0C8\',ac:\'#9A7BFF\',er:\'#FF6B86\'}));\n// api.setAppSetting(\'temp\',\'0.8\');\n// api.openTool(\'extensions\');\n"

    .line 59
    invoke-virtual {v15, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 54
    invoke-virtual {v14, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 60
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V

    .line 62
    .end local v3    # "js":Ljava/io/File;
    .end local v14    # "script":Ljava/io/FileOutputStream;
    :cond_5
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0642\u0627\u0644\u0628"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, "\n\u064a\u0645\u0643\u0646\u0643 \u0636\u063a\u0637 \u0645\u062c\u0644\u062f \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u0625\u0644\u0649 \u0645\u0644\u0641 .mt1 \u0628\u0639\u062f \u0625\u0636\u0627\u0641\u0629 \u0645\u0644\u0641\u0627\u062a\u0643."

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 63
    nop

    .end local v5    # "safeId":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "h":Ljava/lang/String;
    .end local v8    # "m":Lorg/json/JSONObject;
    .end local v9    # "action":Lorg/json/JSONObject;
    .end local v10    # "perms":Lorg/json/JSONArray;
    .end local v11    # "dir":Ljava/io/File;
    .end local v12    # "out":Ljava/io/File;
    .end local v13    # "stream":Ljava/io/FileOutputStream;
    goto :goto_4

    .line 39
    .restart local v5    # "safeId":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "h":Ljava/lang/String;
    :cond_6
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u0623\u0643\u0645\u0644 \u0627\u0644\u0645\u0639\u0631\u0651\u0641 \u0648\u0627\u0644\u0627\u0633\u0645 \u0648\u0627\u0644\u0645\u0639\u0627\u0644\u062c."

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p1    # "id":Landroid/widget/EditText;
    .end local p2    # "name":Landroid/widget/EditText;
    .end local p3    # "handler":Landroid/widget/EditText;
    .end local p4    # "label":Landroid/widget/EditText;
    .end local p5    # "v":Landroid/view/View;
    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    .end local v5    # "safeId":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "h":Ljava/lang/String;
    .restart local p1    # "id":Landroid/widget/EditText;
    .restart local p2    # "name":Landroid/widget/EditText;
    .restart local p3    # "handler":Landroid/widget/EditText;
    .restart local p4    # "label":Landroid/widget/EditText;
    .restart local p5    # "v":Landroid/view/View;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 64
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_4
    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-ExtensionDeveloperActivity(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 3
    .param p1, "id"    # Landroid/widget/EditText;
    .param p2, "v"    # Landroid/view/View;

    .line 67
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ExtensionDeveloperActivity;->pendingProjectId:Ljava/lang/String;

    .line 68
    iget-object v0, p0, Lcom/mimax/ai/ExtensionDeveloperActivity;->pendingProjectId:Ljava/lang/String;

    const-string v1, "[A-Za-z0-9._-]{2,64}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0623\u062f\u062e\u0644 \u0645\u0639\u0631\u0651\u0641 \u0645\u0634\u0631\u0648\u0639 \u0635\u062d\u064a\u062d\u0627\u064b \u0623\u0648\u0644\u0627\u064b."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u062d\u0633\u0646\u0627\u064b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 69
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .local v0, "pick":Landroid/content/Intent;
    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mimax/ai/ExtensionDeveloperActivity;->pendingProjectId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".mt1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 70
    const/16 v1, 0x1c8e

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ExtensionDeveloperActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 71
    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-ExtensionDeveloperActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 72
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->finish()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 7
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 76
    const-string v0, "\u062d\u0633\u0646\u0627\u064b"

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 77
    const/16 v1, 0x1c8e

    if-ne p1, v1, :cond_2

    const/4 v1, -0x1

    if-ne p2, v1, :cond_2

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/ExtensionDeveloperActivity;->pendingProjectId:Ljava/lang/String;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 79
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "extension_projects/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mimax/ai/ExtensionDeveloperActivity;->pendingProjectId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    .line 81
    .local v3, "raw":Ljava/io/OutputStream;
    if-eqz v3, :cond_1

    .line 82
    new-instance v4, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 83
    .local v4, "zip":Ljava/util/zip/ZipOutputStream;
    invoke-direct {p0, v2, v2, v4}, Lcom/mimax/ai/ExtensionDeveloperActivity;->zipTree(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)V

    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 84
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v6, "\u062a\u0645 \u062a\u0635\u062f\u064a\u0631 \u0645\u0644\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 .mt1"

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 85
    nop

    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "raw":Ljava/io/OutputStream;
    .end local v4    # "zip":Ljava/util/zip/ZipOutputStream;
    goto :goto_0

    .line 81
    .restart local v2    # "dir":Ljava/io/File;
    .restart local v3    # "raw":Ljava/io/OutputStream;
    :cond_1
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0645\u0644\u0641 \u0627\u0644\u062a\u0635\u062f\u064a\u0631."

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p1    # "requestCode":I
    .end local p2    # "resultCode":I
    .end local p3    # "data":Landroid/content/Intent;
    throw v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 85
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "raw":Ljava/io/OutputStream;
    .restart local p1    # "requestCode":I
    .restart local p2    # "resultCode":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0641\u0634\u0644 \u0627\u0644\u062a\u0635\u062f\u064a\u0631: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 86
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    return-void

    .line 77
    :cond_2
    :goto_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 17
    .param p1, "state"    # Landroid/os/Bundle;

    .line 23
    move-object/from16 v6, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v7

    .line 25
    .local v7, "t":Lcom/mimax/ai/Theme;
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v8, v0

    .line 26
    .local v8, "page":Landroid/widget/LinearLayout;
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-direct {v6, v0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {v6, v2}, Lcom/mimax/ai/ExtensionDeveloperActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->dp(I)I

    move-result v0

    invoke-direct {v6, v2}, Lcom/mimax/ai/ExtensionDeveloperActivity;->dp(I)I

    move-result v2

    invoke-virtual {v8, v1, v3, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v0, v7, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 27
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v9, v0

    .local v9, "title":Landroid/widget/TextView;
    const-string v0, "\u0645\u0646\u0634\u0626 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a"

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41a80000    # 21.0f

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextSize(F)V

    iget v0, v7, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 28
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v10, v0

    .local v10, "note":Landroid/widget/TextView;
    const-string v0, "\u0623\u0646\u0634\u0626 \u0625\u0636\u0627\u0641\u0629 .mt1 \u062a\u0639\u0645\u0644 \u0628\u0639\u062f \u062a\u062b\u0628\u064a\u062a\u0647\u0627 \u062f\u0648\u0646 \u0625\u0639\u0627\u062f\u0629 \u0628\u0646\u0627\u0621 APK. \u0627\u0643\u062a\u0628 javascript \u0641\u064a \u062e\u0627\u0646\u0629 \u0627\u0644\u0645\u0639\u0627\u0644\u062c \u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0645\u062d\u0631\u0643 JavaScript \u0627\u0644\u0645\u062f\u0645\u062c \u0648\u0648\u0627\u062c\u0647\u0629 API \u0627\u0644\u0622\u0645\u0646\u0629."

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, v7, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 29
    const-string v0, "\u0627\u0644\u0645\u0639\u0631\u0651\u0641: example.my.extension"

    invoke-direct {v6, v0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v11

    .local v11, "id":Landroid/widget/EditText;
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    const-string v0, "\u0627\u0633\u0645 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {v6, v0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v12

    .local v12, "name":Landroid/widget/EditText;
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 31
    const-string v0, "\u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0625\u062c\u0631\u0627\u0621"

    invoke-direct {v6, v0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v13

    .local v13, "label":Landroid/widget/EditText;
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 32
    const-string v0, "\u0645\u0639\u0627\u0644\u062c \u0645\u062f\u0639\u0648\u0645 \u0645\u062b\u0644 open_terminal \u0623\u0648 logo_bin_extractor"

    invoke-direct {v6, v0}, Lcom/mimax/ai/ExtensionDeveloperActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v14

    .local v14, "handler":Landroid/widget/EditText;
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v15, v0

    .local v15, "make":Landroid/widget/Button;
    const-string v0, "\u0625\u0646\u0634\u0627\u0621 manifest.json"

    invoke-virtual {v15, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    new-instance v5, Lcom/mimax/ai/ExtensionDeveloperActivity$$ExternalSyntheticLambda0;

    move-object v0, v5

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v3, v12

    move-object v4, v14

    move-object/from16 v16, v7

    move-object v7, v5

    .end local v7    # "t":Lcom/mimax/ai/Theme;
    .local v16, "t":Lcom/mimax/ai/Theme;
    move-object v5, v13

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/ExtensionDeveloperActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionDeveloperActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v15, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "export":Landroid/widget/Button;
    const-string v1, "\u062a\u0635\u062f\u064a\u0631 \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u0643\u0645\u0644\u0641 .mt1"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    new-instance v1, Lcom/mimax/ai/ExtensionDeveloperActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, v6, v11}, Lcom/mimax/ai/ExtensionDeveloperActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ExtensionDeveloperActivity;Landroid/widget/EditText;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v1, "back":Landroid/widget/Button;
    const-string v2, "\u0631\u062c\u0648\u0639"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/mimax/ai/ExtensionDeveloperActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, v6}, Lcom/mimax/ai/ExtensionDeveloperActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ExtensionDeveloperActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    invoke-virtual {v6, v8}, Lcom/mimax/ai/ExtensionDeveloperActivity;->setContentView(Landroid/view/View;)V

    .line 74
    return-void
.end method
