.class public Lcom/mimax/ai/ThemeStudioActivity;
.super Landroid/app/Activity;
.source "ThemeStudioActivity.java"


# static fields
.field private static final EXPORT_THEME:I = 0x3ad

.field private static final IMPORT_THEME:I = 0x3ac


# instance fields
.field private list:Landroid/widget/LinearLayout;

.field private pendingExport:Ljava/io/File;

.field private status:Landroid/widget/TextView;

.field private themesDir:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$-pmd4jgSPg8w32JIB5noW0ChQp8(Lcom/mimax/ai/ThemeStudioActivity;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public static synthetic $r8$lambda$n6xLV9--NSLFAodDZj4rQZbBx84(Lcom/mimax/ai/ThemeStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/ThemeStudioActivity;->createAi()V

    return-void
.end method

.method public static synthetic $r8$lambda$uQZJR8YW4iMPaouET4Zdbrz1uBA(Lcom/mimax/ai/ThemeStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/ThemeStudioActivity;->pickImport()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private apply(Lorg/json/JSONObject;)V
    .locals 8
    .param p1, "m"    # Lorg/json/JSONObject;

    .line 169
    :try_start_0
    const-string v0, "colors"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .local v0, "c":Lorg/json/JSONObject;
    const/16 v1, 0xc

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "base"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "surface"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "surface2"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "line"

    const/4 v5, 0x3

    aput-object v2, v1, v5

    const-string v2, "tx"

    const/4 v5, 0x4

    aput-object v2, v1, v5

    const-string v2, "mut"

    const/4 v5, 0x5

    aput-object v2, v1, v5

    const-string v2, "ac"

    const/4 v5, 0x6

    aput-object v2, v1, v5

    const-string v2, "er"

    const/4 v5, 0x7

    aput-object v2, v1, v5

    const-string v2, "b0"

    const/16 v5, 0x8

    aput-object v2, v1, v5

    const-string v2, "b1"

    const/16 v5, 0x9

    aput-object v2, v1, v5

    const-string v2, "b2"

    const/16 v5, 0xa

    aput-object v2, v1, v5

    const-string v2, "b3"

    const/16 v5, 0xb

    aput-object v2, v1, v5

    .line 170
    .local v1, "keys":[Ljava/lang/String;
    array-length v2, v1

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v5, v1, v3

    .local v5, "k":Ljava/lang/String;
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    long-to-int v6, v6

    invoke-static {v5, v6}, Lcom/mimax/ai/Store;->setCc(Ljava/lang/String;I)V

    .end local v5    # "k":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 171
    :cond_0
    const-string v2, "ccOn"

    invoke-static {v2, v4}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    sput-boolean v4, Lcom/mimax/ai/MainActivity;->extensionThemeChanged:Z

    .line 172
    const-string v2, "\u062a\u0645 \u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u062b\u064a\u0645. \u0633\u062a\u064f\u062d\u062f\u0651\u062b \u0648\u0627\u062c\u0647\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0639\u0646\u062f \u0627\u0644\u0639\u0648\u062f\u0629."

    invoke-direct {p0, v2}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mimax/ai/ThemeStudioActivity;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    .end local v0    # "c":Lorg/json/JSONObject;
    .end local v1    # "keys":[Ljava/lang/String;
    goto :goto_1

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u062b\u064a\u0645: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    .line 174
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 2
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "r"    # Ljava/lang/Runnable;

    .line 39
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    new-instance v1, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p2}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private createAi()V
    .locals 4

    .line 62
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .local v0, "prompt":Landroid/widget/EditText;
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMinLines(I)V

    const v1, 0x800033

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setGravity(I)V

    const-string v1, "\u0635\u0641 \u0627\u0644\u062b\u064a\u0645: \u0645\u062b\u0644\u0627\u064b \u0632\u062c\u0627\u062c \u062f\u0627\u0643\u0646 \u0623\u0632\u0631\u0642..."

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 63
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0625\u0646\u0634\u0627\u0621 \u062b\u064a\u0645 .mt_1"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Landroid/widget/EditText;)V

    const-string v3, "\u0625\u0646\u0634\u0627\u0621"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 64
    return-void
.end method

.method private deleteTree(Ljava/io/File;)V
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 182
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "c":[Ljava/io/File;
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .local v3, "x":Ljava/io/File;
    invoke-direct {p0, v3}, Lcom/mimax/ai/ThemeStudioActivity;->deleteTree(Ljava/io/File;)V

    .end local v3    # "x":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .end local v0    # "c":[Ljava/io/File;
    :cond_2
    :goto_1
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 36
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ThemeStudioActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private export(Ljava/io/File;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 177
    iput-object p1, p0, Lcom/mimax/ai/ThemeStudioActivity;->pendingExport:Ljava/io/File;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 178
    const/16 v1, 0x3ad

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {p0, v2}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    .line 179
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private generate(Ljava/lang/String;)V
    .locals 2
    .param p1, "description"    # Ljava/lang/String;

    .line 67
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0627\u0643\u062a\u0628 \u0648\u0635\u0641 \u0627\u0644\u062b\u064a\u0645"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 68
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0645\u0641\u062a\u0627\u062d OpenRouter \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u064a\u062a\u0645 \u062a\u0635\u0645\u064a\u0645 \u0627\u0644\u062b\u064a\u0645..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 80
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 81
    return-void
.end method

.method private importTheme(Landroid/net/Uri;)V
    .locals 17
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 105
    move-object/from16 v1, p0

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ThemeStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "theme-import-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .local v2, "temp":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 106
    const/4 v3, 0x0

    .local v3, "manifest":Lorg/json/JSONObject;
    const-wide/16 v4, 0x0

    .local v4, "total":J
    const/4 v6, 0x0

    .line 107
    .local v6, "count":I
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ThemeStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object/from16 v7, p1

    invoke-virtual {v0, v7}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v8

    .local v8, "raw":Ljava/io/InputStream;
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, v8}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_e

    move-object v9, v0

    .line 108
    .local v9, "zip":Ljava/util/zip/ZipInputStream;
    if-eqz v8, :cond_d

    .line 109
    const/16 v0, 0x1000

    :try_start_1
    new-array v0, v0, [B

    move-object v10, v0

    .line 110
    .local v10, "buf":[B
    :goto_0
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    move-object v11, v0

    .local v11, "e":Ljava/util/zip/ZipEntry;
    const-string v12, "README.txt"

    const-string v13, "theme.json"

    if-eqz v0, :cond_7

    .line 111
    :try_start_2
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v14, 0x5c

    const/16 v15, 0x2f

    invoke-virtual {v0, v14, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    .line 113
    .local v14, "n":Ljava/lang/String;
    const-string v0, "/"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "../"

    invoke-virtual {v14, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const/16 v0, 0x3a

    invoke-virtual {v14, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    if-gez v0, :cond_6

    .line 114
    add-int/lit8 v6, v6, 0x1

    const/16 v0, 0x14

    if-gt v6, v0, :cond_5

    .line 115
    :try_start_3
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-nez v0, :cond_2

    :try_start_4
    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/Exception;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u0645\u0644\u0641 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641 \u062f\u0627\u062e\u0644 \u0627\u0644\u062b\u064a\u0645: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 107
    .end local v10    # "buf":[B
    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .end local v14    # "n":Ljava/lang/String;
    .restart local v2    # "temp":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_0
    move-exception v0

    move-object/from16 v16, v3

    move-object v3, v0

    goto/16 :goto_7

    .line 116
    .restart local v10    # "buf":[B
    .restart local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v14    # "n":Ljava/lang/String;
    :cond_2
    :goto_1
    :try_start_5
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v12, v0

    .local v12, "f":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 117
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object v13, v0

    .local v13, "out":Ljava/io/FileOutputStream;
    :goto_2
    :try_start_6
    invoke-virtual {v9, v10}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move v15, v0

    move-object/from16 v16, v3

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .local v15, "k":I
    .local v16, "manifest":Lorg/json/JSONObject;
    const/4 v3, -0x1

    if-eq v0, v3, :cond_4

    move v3, v6

    .end local v6    # "count":I
    .local v3, "count":I
    int-to-long v6, v15

    add-long/2addr v4, v6

    const-wide/32 v6, 0x100000

    cmp-long v0, v4, v6

    if-gtz v0, :cond_3

    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {v13, v10, v0, v15}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v7, p1

    move v6, v3

    move-object/from16 v3, v16

    goto :goto_2

    .end local v15    # "k":I
    :catchall_1
    move-exception v0

    move-object v6, v0

    goto :goto_3

    .restart local v15    # "k":I
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v6, "\u062d\u062c\u0645 \u0627\u0644\u062b\u064a\u0645 \u0623\u0643\u0628\u0631 \u0645\u0646 1MB"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v3    # "count":I
    .end local v4    # "total":J
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "buf":[B
    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .end local v12    # "f":Ljava/io/File;
    .end local v13    # "out":Ljava/io/FileOutputStream;
    .end local v14    # "n":Ljava/lang/String;
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .restart local v2    # "temp":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "buf":[B
    .restart local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v12    # "f":Ljava/io/File;
    .restart local v13    # "out":Ljava/io/FileOutputStream;
    .restart local v14    # "n":Ljava/lang/String;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_4
    move v3, v6

    .end local v6    # "count":I
    .end local v15    # "k":I
    .restart local v3    # "count":I
    :try_start_8
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V

    .line 118
    .end local v13    # "out":Ljava/io/FileOutputStream;
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 119
    .end local v12    # "f":Ljava/io/File;
    .end local v14    # "n":Ljava/lang/String;
    move-object/from16 v7, p1

    move v6, v3

    move-object/from16 v3, v16

    goto/16 :goto_0

    .line 117
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .local v3, "manifest":Lorg/json/JSONObject;
    .restart local v6    # "count":I
    .restart local v12    # "f":Ljava/io/File;
    .restart local v13    # "out":Ljava/io/FileOutputStream;
    .restart local v14    # "n":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v16, v3

    move v3, v6

    move-object v6, v0

    .end local v6    # "count":I
    .local v3, "count":I
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    :goto_3
    :try_start_9
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object v7, v0

    :try_start_a
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v3    # "count":I
    .end local v4    # "total":J
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_4
    throw v6

    .line 107
    .end local v10    # "buf":[B
    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .end local v12    # "f":Ljava/io/File;
    .end local v13    # "out":Ljava/io/FileOutputStream;
    .end local v14    # "n":Ljava/lang/String;
    .restart local v2    # "temp":Ljava/io/File;
    .local v3, "manifest":Lorg/json/JSONObject;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_4
    move-exception v0

    move-object/from16 v16, v3

    move v3, v6

    move-object v3, v0

    .end local v6    # "count":I
    .local v3, "count":I
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    goto/16 :goto_7

    .line 114
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .local v3, "manifest":Lorg/json/JSONObject;
    .restart local v6    # "count":I
    .restart local v10    # "buf":[B
    .restart local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v14    # "n":Ljava/lang/String;
    :cond_5
    move-object/from16 v16, v3

    move v3, v6

    .end local v6    # "count":I
    .local v3, "count":I
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/Exception;

    const-string v6, "\u0645\u0644\u0641\u0627\u062a \u0643\u062b\u064a\u0631\u0629 \u062f\u0627\u062e\u0644 \u0627\u0644\u062b\u064a\u0645"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v3    # "count":I
    .end local v4    # "total":J
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 107
    .end local v10    # "buf":[B
    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .end local v14    # "n":Ljava/lang/String;
    .restart local v2    # "temp":Ljava/io/File;
    .restart local v3    # "count":I
    .restart local v4    # "total":J
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_5
    move-exception v0

    move v6, v3

    move-object v3, v0

    goto/16 :goto_7

    .line 113
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .local v3, "manifest":Lorg/json/JSONObject;
    .restart local v6    # "count":I
    .restart local v10    # "buf":[B
    .restart local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v14    # "n":Ljava/lang/String;
    :cond_6
    move-object/from16 v16, v3

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    :try_start_b
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u0645\u0633\u0627\u0631 \u063a\u064a\u0631 \u0622\u0645\u0646"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_c

    .line 110
    .end local v14    # "n":Ljava/lang/String;
    .restart local v2    # "temp":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_7
    move-object/from16 v16, v3

    .line 120
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v10    # "buf":[B
    .end local v11    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    :try_start_c
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    if-eqz v8, :cond_8

    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 121
    .end local v8    # "raw":Ljava/io/InputStream;
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .local v3, "mf":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 122
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v7

    long-to-int v0, v7

    new-array v7, v0, [B

    .local v7, "bytes":[B
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v8, v0

    .local v8, "in":Ljava/io/FileInputStream;
    :try_start_d
    invoke-virtual {v8, v7}, Ljava/io/FileInputStream;->read([B)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    .line 123
    .end local v8    # "in":Ljava/io/FileInputStream;
    new-instance v0, Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/String;

    const-string v9, "UTF-8"

    invoke-direct {v8, v7, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v8, v0

    .line 124
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .local v8, "manifest":Lorg/json/JSONObject;
    const-string v0, "format"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v9, "MiMaxTheme"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "formatVersion"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/4 v9, 0x1

    if-ne v0, v9, :cond_b

    .line 125
    const-string v0, "colors"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mimax/ai/ThemeStudioActivity;->validateColors(Lorg/json/JSONObject;)V

    .line 126
    const-string v0, "id"

    const-string v9, ""

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v9, "[^A-Za-z0-9._-]"

    const-string v10, "_"

    invoke-virtual {v0, v9, v10}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .local v9, "id":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v10, 0x3

    if-lt v0, v10, :cond_a

    .line 127
    new-instance v0, Ljava/io/File;

    iget-object v10, v1, Lcom/mimax/ai/ThemeStudioActivity;->themesDir:Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, ".mt_1"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v10, v0

    .local v10, "out":Ljava/io/File;
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    .line 128
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v11}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v11, v0

    .local v11, "z":Ljava/util/zip/ZipOutputStream;
    const/4 v0, 0x2

    :try_start_e
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v11, v13, v0}, Lcom/mimax/ai/ThemeStudioActivity;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Imported Mi_Max Ai theme package."

    invoke-direct {v1, v11, v12, v0}, Lcom/mimax/ai/ThemeStudioActivity;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    invoke-virtual {v11}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 129
    .end local v11    # "z":Ljava/util/zip/ZipOutputStream;
    invoke-direct {v1, v2}, Lcom/mimax/ai/ThemeStudioActivity;->deleteTree(Ljava/io/File;)V

    .line 130
    return-void

    .line 128
    .restart local v11    # "z":Ljava/util/zip/ZipOutputStream;
    :catchall_6
    move-exception v0

    move-object v12, v0

    :try_start_f
    invoke-virtual {v11}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_5

    :catchall_7
    move-exception v0

    move-object v13, v0

    invoke-virtual {v12, v13}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v12

    .line 127
    .end local v11    # "z":Ljava/util/zip/ZipOutputStream;
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string v11, "\u0627\u0644\u062b\u064a\u0645 \u0645\u0633\u062a\u0648\u0631\u062f \u0645\u0633\u0628\u0642\u0627\u064b"

    invoke-direct {v0, v11}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    .end local v10    # "out":Ljava/io/File;
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    const-string v10, "\u0645\u0639\u0631\u0651\u0641 \u0627\u0644\u062b\u064a\u0645 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 124
    .end local v9    # "id":Ljava/lang/String;
    :cond_b
    new-instance v0, Ljava/lang/Exception;

    const-string v9, "\u0635\u064a\u063a\u0629 \u0627\u0644\u062b\u064a\u0645 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629"

    invoke-direct {v0, v9}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    .local v8, "in":Ljava/io/FileInputStream;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    :catchall_8
    move-exception v0

    move-object v9, v0

    :try_start_10
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    goto :goto_6

    :catchall_9
    move-exception v0

    move-object v10, v0

    invoke-virtual {v9, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v9

    .line 121
    .end local v7    # "bytes":[B
    .end local v8    # "in":Ljava/io/FileInputStream;
    :cond_c
    new-instance v0, Ljava/lang/Exception;

    const-string v7, "theme.json \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 107
    .end local v3    # "mf":Ljava/io/File;
    .local v8, "raw":Ljava/io/InputStream;
    :catchall_a
    move-exception v0

    move-object v3, v0

    goto :goto_9

    .end local v16    # "manifest":Lorg/json/JSONObject;
    .local v3, "manifest":Lorg/json/JSONObject;
    .local v9, "zip":Ljava/util/zip/ZipInputStream;
    :catchall_b
    move-exception v0

    move-object/from16 v16, v3

    move-object v3, v0

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    goto :goto_7

    .line 108
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    :cond_d
    move-object/from16 v16, v3

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    :try_start_11
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    .line 107
    .restart local v2    # "temp":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_c
    move-exception v0

    move-object v3, v0

    :goto_7
    :try_start_12
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    goto :goto_8

    :catchall_d
    move-exception v0

    move-object v7, v0

    :try_start_13
    invoke-virtual {v3, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "temp":Ljava/io/File;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local v8    # "raw":Ljava/io/InputStream;
    .end local v16    # "manifest":Lorg/json/JSONObject;
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_8
    throw v3
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v2    # "temp":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v8    # "raw":Ljava/io/InputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_e
    move-exception v0

    move-object/from16 v16, v3

    move-object v3, v0

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v16    # "manifest":Lorg/json/JSONObject;
    :goto_9
    if-eqz v8, :cond_e

    :try_start_14
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    goto :goto_a

    :catchall_f
    move-exception v0

    move-object v7, v0

    invoke-virtual {v3, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_a
    throw v3
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "r"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 39
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private makeTheme(Lorg/json/JSONObject;)Ljava/io/File;
    .locals 9
    .param p1, "spec"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    const-string v0, "Custom Theme"

    const-string v1, "name"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "name":Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[^a-z0-9_-]"

    const-string v4, "_"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 97
    .local v2, "id":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x24

    const/4 v6, 0x2

    if-ge v3, v6, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "theme_"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8, v5}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 98
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .local v3, "manifest":Lorg/json/JSONObject;
    const-string v7, "format"

    const-string v8, "MiMaxTheme"

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "formatVersion"

    const/4 v8, 0x1

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8, v5}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, ""

    const-string v4, "description"

    invoke-virtual {p1, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "colors"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lcom/mimax/ai/ThemeStudioActivity;->themesDir:Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".mt_1"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 100
    .local v1, "out":Ljava/io/File;
    new-instance v4, Ljava/util/zip/ZipOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .local v4, "z":Ljava/util/zip/ZipOutputStream;
    :try_start_0
    const-string v5, "theme.json"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/ThemeStudioActivity;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "README.txt"

    const-string v6, "Mi_Max Ai Theme Package (.mt_1)\nFormat version 1\n"

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/ThemeStudioActivity;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 101
    .end local v4    # "z":Ljava/util/zip/ZipOutputStream;
    return-object v1

    .line 100
    .restart local v4    # "z":Ljava/util/zip/ZipOutputStream;
    :catchall_0
    move-exception v5

    :try_start_1
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v6

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v5
.end method

.method private parse(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6
    .param p1, "raw"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    const/16 v0, 0x7b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .local v0, "a":I
    const/16 v1, 0x7d

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .local v1, "b":I
    if-ltz v0, :cond_1

    if-le v1, v0, :cond_1

    .line 85
    new-instance v2, Lorg/json/JSONObject;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .local v2, "o":Lorg/json/JSONObject;
    const-string v3, "colors"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .local v3, "colors":Lorg/json/JSONObject;
    if-eqz v3, :cond_0

    .line 86
    invoke-direct {p0, v3}, Lcom/mimax/ai/ThemeStudioActivity;->validateColors(Lorg/json/JSONObject;)V

    return-object v2

    .line 85
    :cond_0
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "\u0627\u0644\u0623\u0644\u0648\u0627\u0646 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f\u0629"

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 84
    .end local v2    # "o":Lorg/json/JSONObject;
    .end local v3    # "colors":Lorg/json/JSONObject;
    :cond_1
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u0644\u0645 \u064a\u0635\u0644 JSON \u0635\u0627\u0644\u062d"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private pickImport()V
    .locals 3

    .line 57
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .local v0, "i":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 58
    const/16 v1, 0x3ac

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0645\u062f\u064a\u0631 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {p0, v2}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    .line 59
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private preview(Lorg/json/JSONObject;)V
    .locals 7
    .param p1, "m"    # Lorg/json/JSONObject;

    .line 161
    const-string v0, "colors"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .local v0, "c":Lorg/json/JSONObject;
    if-nez v0, :cond_0

    return-void

    .line 162
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "name"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 163
    .local v1, "b":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .local v4, "k":Ljava/lang/String;
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 164
    .end local v4    # "k":Ljava/lang/String;
    :cond_1
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0645\u0639\u0627\u064a\u0646\u0629 \u0644\u0648\u062d\u0629 \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 165
    return-void
.end method

.method private put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "z"    # Ljava/util/zip/ZipOutputStream;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    const-string v0, "UTF-8"

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method

.method private readManifest(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 8
    .param p1, "archive"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    new-instance v0, Ljava/util/zip/ZipInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 152
    .local v0, "z":Ljava/util/zip/ZipInputStream;
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    move-object v2, v1

    .local v2, "e":Ljava/util/zip/ZipEntry;
    if-eqz v1, :cond_4

    const-string v1, "theme.json"

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 153
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    const/16 v3, 0x800

    new-array v3, v3, [B

    .local v3, "b":[B
    :goto_0
    invoke-virtual {v0, v3}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    const/4 v6, -0x1

    if-eq v4, v6, :cond_2

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v5

    const/high16 v6, 0x100000

    if-gt v4, v6, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/lang/Exception;

    const-string v6, "\u0645\u0644\u0641 \u0643\u0628\u064a\u0631"

    invoke-direct {v4, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "z":Ljava/util/zip/ZipInputStream;
    .end local p1    # "archive":Ljava/io/File;
    throw v4

    .line 154
    .restart local v0    # "z":Ljava/util/zip/ZipInputStream;
    .restart local p1    # "archive":Ljava/io/File;
    :cond_2
    new-instance v4, Lorg/json/JSONObject;

    const-string v6, "UTF-8"

    invoke-virtual {v1, v6}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .local v4, "m":Lorg/json/JSONObject;
    const-string v6, "MiMaxTheme"

    const-string v7, "format"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "formatVersion"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_3

    const-string v6, "colors"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mimax/ai/ThemeStudioActivity;->validateColors(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    .line 154
    return-object v4

    :cond_3
    :try_start_1
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "\u0635\u064a\u063a\u0629 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "z":Ljava/util/zip/ZipInputStream;
    .end local p1    # "archive":Ljava/io/File;
    throw v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "e":Ljava/util/zip/ZipEntry;
    .end local v3    # "b":[B
    .end local v4    # "m":Lorg/json/JSONObject;
    .end local v5    # "n":I
    .restart local v0    # "z":Ljava/util/zip/ZipInputStream;
    .restart local p1    # "archive":Ljava/io/File;
    :cond_4
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    .line 157
    .end local v0    # "z":Ljava/util/zip/ZipInputStream;
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "theme.json \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    .restart local v0    # "z":Ljava/util/zip/ZipInputStream;
    :catchall_0
    move-exception v1

    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method private refresh()V
    .locals 15

    .line 133
    iget-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->themesDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "files":[Ljava/io/File;
    const/4 v1, 0x0

    .line 134
    .local v1, "n":I
    const v2, -0x9b8b75

    const/16 v3, 0xd

    if-eqz v0, :cond_2

    array-length v4, v0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v0, v5

    .local v6, "f":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".mt_1"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    goto/16 :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 136
    :try_start_0
    invoke-direct {p0, v6}, Lcom/mimax/ai/ThemeStudioActivity;->readManifest(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v7

    .local v7, "m":Lorg/json/JSONObject;
    const-string v8, "name"

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 137
    .local v8, "name":Ljava/lang/String;
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v9, "card":Landroid/widget/LinearLayout;
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0xa

    invoke-direct {p0, v11}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v12

    const/16 v13, 0x8

    invoke-direct {p0, v13}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v14

    invoke-direct {p0, v11}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v13}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v13

    invoke-virtual {v9, v12, v14, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v11, -0x1

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 138
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u2022 .mt_1"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x10

    const v13, -0xe8ded3

    invoke-direct {p0, v11, v12, v13}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    .local v11, "t":Landroid/widget/TextView;
    const/4 v12, 0x0

    invoke-virtual {v11, v12, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    const-string v10, "description"

    const-string v12, "\u062b\u064a\u0645 \u0645\u0633\u062a\u0648\u0631\u062f"

    invoke-virtual {v7, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v12, 0xc

    invoke-direct {p0, v10, v12, v2}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    const-string v10, "\u0645\u0639\u0627\u064a\u0646\u0629 \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    new-instance v12, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda8;

    invoke-direct {v12, p0, v7}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Lorg/json/JSONObject;)V

    invoke-direct {p0, v10, v12}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    const-string v10, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u062b\u064a\u0645"

    new-instance v12, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda9;

    invoke-direct {v12, p0, v7}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Lorg/json/JSONObject;)V

    invoke-direct {p0, v10, v12}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    const-string v10, "\u062a\u0635\u062f\u064a\u0631 .mt_1"

    new-instance v12, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda10;

    invoke-direct {v12, p0, v6}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Ljava/io/File;)V

    invoke-direct {p0, v10, v12}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    const-string v10, "\u062d\u0630\u0641"

    new-instance v12, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda11;

    invoke-direct {v12, p0, v6}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Ljava/io/File;)V

    invoke-direct {p0, v10, v12}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    iget-object v10, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    .end local v7    # "m":Lorg/json/JSONObject;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "card":Landroid/widget/LinearLayout;
    .end local v11    # "t":Landroid/widget/TextView;
    goto :goto_1

    :catch_0
    move-exception v7

    .local v7, "e":Ljava/lang/Exception;
    iget-object v8, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u062b\u064a\u0645 \u062a\u0627\u0644\u0641: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const v10, -0x46e3e4

    invoke-direct {p0, v9, v3, v10}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 147
    :cond_2
    if-nez v1, :cond_3

    iget-object v4, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    const-string v5, "\u0644\u0627 \u062a\u0648\u062c\u062f \u062b\u064a\u0645\u0627\u062a \u0645\u0633\u062a\u0648\u0631\u062f\u0629 \u0628\u0639\u062f."

    invoke-direct {p0, v5, v3, v2}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    :cond_3
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "size"    # I
    .param p3, "color"    # I

    .line 38
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 37
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private validateColors(Lorg/json/JSONObject;)V
    .locals 6
    .param p1, "c"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "base"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "surface"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, "surface2"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "line"

    aput-object v3, v0, v1

    const/4 v1, 0x4

    const-string v3, "tx"

    aput-object v3, v0, v1

    const/4 v1, 0x5

    const-string v3, "mut"

    aput-object v3, v0, v1

    const/4 v1, 0x6

    const-string v3, "ac"

    aput-object v3, v0, v1

    const/4 v1, 0x7

    const-string v3, "er"

    aput-object v3, v0, v1

    const/16 v1, 0x8

    const-string v3, "b0"

    aput-object v3, v0, v1

    const/16 v1, 0x9

    const-string v3, "b1"

    aput-object v3, v0, v1

    const/16 v1, 0xa

    const-string v3, "b2"

    aput-object v3, v0, v1

    const/16 v1, 0xb

    const-string v3, "b3"

    aput-object v3, v0, v1

    .line 91
    .local v0, "keys":[Ljava/lang/String;
    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .local v3, "k":Ljava/lang/String;
    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "#[0-9a-fA-F]{8}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .end local v3    # "k":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .restart local v3    # "k":Ljava/lang/String;
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0644\u0648\u0646 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 92
    .end local v3    # "k":Ljava/lang/String;
    :cond_1
    return-void
.end method


# virtual methods
.method synthetic lambda$createAi$1$com-mimax-ai-ThemeStudioActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "prompt"    # Landroid/widget/EditText;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 63
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->generate(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$generate$2$com-mimax-ai-ThemeStudioActivity(Lorg/json/JSONObject;)V
    .locals 3
    .param p1, "spec"    # Lorg/json/JSONObject;

    .line 78
    iget-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0635\u064a\u063a\u0629 .mt_1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/mimax/ai/ThemeStudioActivity;->refresh()V

    const-string v0, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u062b\u064a\u0645"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$generate$3$com-mimax-ai-ThemeStudioActivity(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Exception;

    .line 79
    iget-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u062b\u064a\u0645: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$generate$4$com-mimax-ai-ThemeStudioActivity(Ljava/lang/String;)V
    .locals 13
    .param p1, "description"    # Ljava/lang/String;

    .line 72
    const-string v0, "content"

    const-string v1, "role"

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 73
    .local v2, "messages":Lorg/json/JSONArray;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object v11, v3

    .local v11, "sys":Lorg/json/JSONObject;
    const-string v3, "system"

    invoke-virtual {v11, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    const-string v3, "\u0635\u0645\u0645 \u0644\u0648\u062d\u0629 \u0623\u0644\u0648\u0627\u0646 \u0644\u062a\u0637\u0628\u064a\u0642 Android. \u0623\u0639\u062f JSON \u0641\u0642\u0637 \u0628\u0647\u0630\u0627 \u0627\u0644\u0634\u0643\u0644 {\"name\":\"Theme\",\"description\":\"...\",\"colors\":{\"base\":\"#AARRGGBB\",\"surface\":\"#AARRGGBB\",\"surface2\":\"#AARRGGBB\",\"line\":\"#AARRGGBB\",\"tx\":\"#AARRGGBB\",\"mut\":\"#AARRGGBB\",\"ac\":\"#AARRGGBB\",\"er\":\"#AARRGGBB\",\"b0\":\"#AARRGGBB\",\"b1\":\"#AARRGGBB\",\"b2\":\"#AARRGGBB\",\"b3\":\"#AARRGGBB\"}}. \u0643\u0644 \u0644\u0648\u0646 8 \u062e\u0627\u0646\u0627\u062a hex \u0628\u0639\u062f #. \u0644\u0627 Markdown."

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 75
    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object v12, v3

    .local v12, "user":Lorg/json/JSONObject;
    const-string v3, "user"

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 76
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/Models;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const/4 v8, 0x0

    move-object v5, v2

    invoke-static/range {v3 .. v10}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;

    move-result-object v0

    .line 77
    .local v0, "answer":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->parse(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .local v1, "spec":Lorg/json/JSONObject;
    invoke-direct {p0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->makeTheme(Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v3

    .line 78
    .local v3, "f":Ljava/io/File;
    new-instance v4, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v1}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v4}, Lcom/mimax/ai/ThemeStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    .end local v0    # "answer":Ljava/lang/String;
    .end local v1    # "spec":Lorg/json/JSONObject;
    .end local v2    # "messages":Lorg/json/JSONArray;
    .end local v3    # "f":Ljava/io/File;
    .end local v11    # "sys":Lorg/json/JSONObject;
    .end local v12    # "user":Lorg/json/JSONObject;
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 80
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$refresh$5$com-mimax-ai-ThemeStudioActivity(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "m"    # Lorg/json/JSONObject;

    .line 140
    invoke-direct {p0, p1}, Lcom/mimax/ai/ThemeStudioActivity;->preview(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$refresh$6$com-mimax-ai-ThemeStudioActivity(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "m"    # Lorg/json/JSONObject;

    .line 141
    invoke-direct {p0, p1}, Lcom/mimax/ai/ThemeStudioActivity;->apply(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$refresh$7$com-mimax-ai-ThemeStudioActivity(Ljava/io/File;)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;

    .line 142
    invoke-direct {p0, p1}, Lcom/mimax/ai/ThemeStudioActivity;->export(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$refresh$8$com-mimax-ai-ThemeStudioActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 143
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    invoke-direct {p0}, Lcom/mimax/ai/ThemeStudioActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$refresh$9$com-mimax-ai-ThemeStudioActivity(Ljava/io/File;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 143
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u062d\u0630\u0641 \u0627\u0644\u062b\u064a\u0645\u061f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/ThemeStudioActivity;Ljava/io/File;)V

    const-string v2, "\u062d\u0630\u0641"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6
    .param p1, "rq"    # I
    .param p2, "rs"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 185
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_6

    if-eqz p3, :cond_6

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_6

    .line 187
    :cond_0
    const/16 v1, 0x3ac

    if-ne p1, v1, :cond_1

    :try_start_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->importTheme(Landroid/net/Uri;)V

    invoke-direct {p0}, Lcom/mimax/ai/ThemeStudioActivity;->refresh()V

    const-string v0, "\u062a\u0645 \u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0627\u0644\u062b\u064a\u0645"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 189
    :catch_0
    move-exception v0

    goto :goto_3

    .line 188
    :cond_1
    const/16 v1, 0x3ad

    if-ne p1, v1, :cond_5

    iget-object v1, p0, Lcom/mimax/ai/ThemeStudioActivity;->pendingExport:Ljava/io/File;

    if-eqz v1, :cond_5

    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/mimax/ai/ThemeStudioActivity;->pendingExport:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    invoke-virtual {p0}, Lcom/mimax/ai/ThemeStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .local v2, "out":Ljava/io/OutputStream;
    const/16 v3, 0x1000

    :try_start_2
    new-array v3, v3, [B

    .local v3, "b":[B
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-eq v4, v0, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .end local v3    # "b":[B
    .end local v5    # "n":I
    :cond_2
    if-eqz v2, :cond_3

    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v2    # "out":Ljava/io/OutputStream;
    :cond_3
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .end local v1    # "in":Ljava/io/InputStream;
    const-string v0, "\u062a\u0645 \u062a\u0635\u062f\u064a\u0631 \u0627\u0644\u062b\u064a\u0645"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local v2    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    if-eqz v2, :cond_4

    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "in":Ljava/io/InputStream;
    .end local p1    # "rq":I
    .end local p2    # "rs":I
    .end local p3    # "data":Landroid/content/Intent;
    :cond_4
    :goto_1
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v2    # "out":Ljava/io/OutputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "rq":I
    .restart local p2    # "rs":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_2
    move-exception v0

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v2

    :try_start_8
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "rq":I
    .end local p2    # "rs":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_2
    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 189
    .end local v1    # "in":Ljava/io/InputStream;
    .local v0, "e":Ljava/lang/Exception;
    .restart local p1    # "rq":I
    .restart local p2    # "rs":I
    .restart local p3    # "data":Landroid/content/Intent;
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644\u062a \u0627\u0644\u0639\u0645\u0644\u064a\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ThemeStudioActivity;->toast(Ljava/lang/String;)V

    goto :goto_5

    .end local v0    # "e":Ljava/lang/Exception;
    :cond_5
    :goto_4
    nop

    .line 190
    :goto_5
    return-void

    .line 185
    :cond_6
    :goto_6
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8
    .param p1, "b"    # Landroid/os/Bundle;

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 43
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ThemeStudioActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "themes"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->themesDir:Ljava/io/File;

    iget-object v0, p0, Lcom/mimax/ai/ThemeStudioActivity;->themesDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 44
    invoke-virtual {p0}, Lcom/mimax/ai/ThemeStudioActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xe8ded3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lcom/mimax/ai/ThemeStudioActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 45
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "root":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/mimax/ai/ThemeStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0xd0b09

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 46
    const-string v4, "Mi_Max Theme Studio \u2022 .mt_1"

    const/16 v5, 0x14

    invoke-direct {p0, v4, v5, v1}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .local v1, "title":Landroid/widget/TextView;
    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 47
    const-string v4, "\u062d\u0632\u0645 \u0627\u0644\u062b\u064a\u0645\u0627\u062a \u0645\u0633\u062a\u0642\u0644\u0629 \u0639\u0646 \u0625\u0636\u0627\u0641\u0627\u062a .mt1. \u064a\u0645\u0643\u0646 \u0627\u0633\u062a\u064a\u0631\u0627\u062f\u0647\u0627 \u0648\u0645\u0639\u0627\u064a\u0646\u062a\u0647\u0627 \u0648\u062a\u0637\u0628\u064a\u0642\u0647\u0627 \u0648\u062a\u0635\u062f\u064a\u0631\u0647\u0627."

    const/16 v5, 0xd

    const v6, -0xac9d8d

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v4, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/ThemeStudioActivity;)V

    const-string v5, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f \u062b\u064a\u0645 .mt_1"

    invoke-direct {p0, v5, v4}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    new-instance v4, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ThemeStudioActivity;)V

    const-string v5, "\u0625\u0646\u0634\u0627\u0621 \u062b\u064a\u0645 \u0628\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-direct {p0, v5, v4}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 50
    const-string v4, "\u062c\u0627\u0647\u0632"

    invoke-direct {p0, v4, v3, v6}, Lcom/mimax/ai/ThemeStudioActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/mimax/ai/ThemeStudioActivity;->status:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/mimax/ai/ThemeStudioActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .local v3, "sc":Landroid/widget/ScrollView;
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/mimax/ai/ThemeStudioActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v2, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    new-instance v2, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ThemeStudioActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ThemeStudioActivity;)V

    const-string v4, "\u0627\u0644\u0639\u0648\u062f\u0629"

    invoke-direct {p0, v4, v2}, Lcom/mimax/ai/ThemeStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ThemeStudioActivity;->setContentView(Landroid/view/View;)V

    .line 53
    invoke-static {p0, v0}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    invoke-direct {p0}, Lcom/mimax/ai/ThemeStudioActivity;->refresh()V

    .line 54
    return-void
.end method
