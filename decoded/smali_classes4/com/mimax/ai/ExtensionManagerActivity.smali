.class public Lcom/mimax/ai/ExtensionManagerActivity;
.super Landroid/app/Activity;
.source "ExtensionManagerActivity.java"


# static fields
.field private static final PICK_MT1:I = 0x32a


# instance fields
.field private list:Landroid/widget/LinearLayout;

.field private root:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addBuiltinExtractor()V
    .locals 5

    .line 331
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 332
    .local v0, "card":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 333
    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 334
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v1

    invoke-static {v1}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v1

    iget v1, v1, Lcom/mimax/ai/Theme;->surface:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 335
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 336
    .local v1, "label":Landroid/widget/TextView;
    const-string v2, "Logo.bin Extractor  \u2022  1.0.0"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 338
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v2

    invoke-static {v2}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v2

    iget v2, v2, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 339
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 341
    .local v2, "desc":Landroid/widget/TextView;
    const-string v3, "\u0625\u0636\u0627\u0641\u0629 \u0645\u062f\u0645\u062c\u0629: \u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0635\u0648\u0631 MediaTek logo.bin \u0625\u0644\u0649 PNG \u0623\u0648 RGBA \u0648\u062a\u0635\u062f\u064a\u0631\u0647\u0627 \u0643\u0645\u0644\u0641 ZIP. \u0642\u0631\u0627\u0621\u0629 \u0641\u0642\u0637."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v3

    invoke-static {v3}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v3

    iget v3, v3, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 343
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 344
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 345
    .local v3, "open":Landroid/widget/Button;
    const-string v4, "\u0641\u062a\u062d \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 346
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 347
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    new-instance v4, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 349
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->addCard(Landroid/widget/LinearLayout;)V

    .line 350
    return-void
.end method

.method private addCard(Landroid/widget/LinearLayout;)V
    .locals 3
    .param p1, "card"    # Landroid/widget/LinearLayout;

    .line 353
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 354
    .local v0, "p":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 355
    iget-object v1, p0, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    return-void
.end method

.method private deleteTree(Ljava/io/File;)Z
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 359
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 360
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 361
    .local v0, "children":[Ljava/io/File;
    if-eqz v0, :cond_1

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .local v4, "child":Ljava/io/File;
    invoke-direct {p0, v4}, Lcom/mimax/ai/ExtensionManagerActivity;->deleteTree(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_0

    return v1

    .end local v4    # "child":Ljava/io/File;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 363
    .end local v0    # "children":[Ljava/io/File;
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 33
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private install(Landroid/net/Uri;)V
    .locals 23
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    move-object/from16 v1, p0

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mt1-stage-"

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

    .line 124
    .local v2, "stage":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 125
    const/4 v0, 0x0

    .line 126
    .local v0, "manifest":Lorg/json/JSONObject;
    const-wide/16 v3, 0x0

    .line 127
    .local v3, "total":J
    const/4 v5, 0x0

    .line 128
    .local v5, "count":I
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 129
    .local v6, "buffer":[B
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    move-object/from16 v8, p1

    invoke-virtual {v7, v8}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v7

    .line 130
    .local v7, "raw":Ljava/io/InputStream;
    if-eqz v7, :cond_1e

    .line 131
    new-instance v9, Ljava/util/zip/ZipInputStream;

    invoke-direct {v9, v7}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    move v10, v5

    move-wide v4, v3

    move-object v3, v0

    .line 134
    .end local v0    # "manifest":Lorg/json/JSONObject;
    .end local v5    # "count":I
    .local v3, "manifest":Lorg/json/JSONObject;
    .local v4, "total":J
    .local v9, "zip":Ljava/util/zip/ZipInputStream;
    .local v10, "count":I
    :goto_0
    :try_start_0
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object v11, v0

    .local v11, "entry":Ljava/util/zip/ZipEntry;
    if-eqz v0, :cond_9

    .line 135
    add-int/lit8 v10, v10, 0x1

    const/16 v0, 0x12c

    if-gt v10, v0, :cond_8

    .line 136
    :try_start_1
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v12, 0x5c

    const/16 v13, 0x2f

    invoke-virtual {v0, v12, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 137
    .local v0, "name":Ljava/lang/String;
    const-string v12, "/"

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_7

    const-string v12, "../"

    invoke-virtual {v0, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_7

    const-string v12, ".."

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_7

    const-string v12, ":"

    invoke-virtual {v0, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_7

    .line 139
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    .local v12, "out":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v13

    .line 141
    .local v13, "base":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v14

    .line 142
    .local v14, "full":Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-wide/from16 v16, v4

    .end local v4    # "total":J
    .local v16, "total":J
    :try_start_2
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v4, :cond_1

    :try_start_3
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 143
    :cond_0
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "\u0645\u0633\u0627\u0631 \u062e\u0627\u0631\u062c \u0627\u0644\u062d\u0632\u0645\u0629."

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "stage":Ljava/io/File;
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v6    # "buffer":[B
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "count":I
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 163
    .end local v0    # "name":Ljava/lang/String;
    .end local v11    # "entry":Ljava/util/zip/ZipEntry;
    .end local v12    # "out":Ljava/io/File;
    .end local v13    # "base":Ljava/lang/String;
    .end local v14    # "full":Ljava/lang/String;
    .restart local v2    # "stage":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v6    # "buffer":[B
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "count":I
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_0
    move-exception v0

    move-object/from16 v19, v6

    move-object v15, v7

    move-wide/from16 v4, v16

    goto/16 :goto_b

    .line 144
    .restart local v0    # "name":Ljava/lang/String;
    .restart local v11    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v12    # "out":Ljava/io/File;
    .restart local v13    # "base":Ljava/lang/String;
    .restart local v14    # "full":Ljava/lang/String;
    :cond_1
    :goto_1
    :try_start_4
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v4, :cond_2

    :try_start_5
    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v18, v0

    move-object v15, v7

    move-wide/from16 v4, v16

    goto/16 :goto_3

    .line 146
    :cond_2
    :try_start_6
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 147
    .local v4, "parent":Ljava/io/File;
    if-eqz v4, :cond_3

    :try_start_7
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 148
    :cond_3
    :try_start_8
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 150
    .local v5, "fos":Ljava/io/FileOutputStream;
    :goto_2
    invoke-virtual {v9, v6}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v15
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    move/from16 v18, v15

    move-object/from16 v19, v4

    .end local v4    # "parent":Ljava/io/File;
    .local v18, "n":I
    .local v19, "parent":Ljava/io/File;
    const/4 v4, -0x1

    if-eq v15, v4, :cond_5

    .line 151
    move-object v15, v7

    move/from16 v4, v18

    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v18    # "n":I
    .local v4, "n":I
    .local v15, "raw":Ljava/io/InputStream;
    int-to-long v7, v4

    add-long v16, v16, v7

    .line 152
    const-wide/32 v7, 0x1400000

    cmp-long v7, v16, v7

    if-gtz v7, :cond_4

    .line 153
    const/4 v7, 0x0

    :try_start_9
    invoke-virtual {v5, v6, v7, v4}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v8, p1

    move-object v7, v15

    move-object/from16 v4, v19

    goto :goto_2

    .line 152
    :cond_4
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    new-instance v7, Ljava/lang/Exception;

    const-string v8, "\u062d\u062c\u0645 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u064a\u062a\u062c\u0627\u0648\u0632 20MB."

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "stage":Ljava/io/File;
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v6    # "buffer":[B
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "count":I
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v7

    .line 155
    .end local v4    # "n":I
    .restart local v2    # "stage":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v6    # "buffer":[B
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "count":I
    .restart local v16    # "total":J
    .restart local v18    # "n":I
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_5
    move-object v15, v7

    move/from16 v4, v18

    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v18    # "n":I
    .restart local v4    # "n":I
    .restart local v15    # "raw":Ljava/io/InputStream;
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 156
    const-string v7, "manifest.json"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 157
    const/high16 v7, 0x20000

    invoke-direct {v1, v12, v7}, Lcom/mimax/ai/ExtensionManagerActivity;->readFile(Ljava/io/File;I)[B

    move-result-object v7

    .line 158
    .local v7, "bytes":[B
    new-instance v8, Lorg/json/JSONObject;

    move-object/from16 v18, v0

    .end local v0    # "name":Ljava/lang/String;
    .local v18, "name":Ljava/lang/String;
    new-instance v0, Ljava/lang/String;

    move/from16 v20, v4

    .end local v4    # "n":I
    .local v20, "n":I
    const-string v4, "UTF-8"

    invoke-direct {v0, v7, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move-object v0, v8

    move-object v3, v0

    move-wide/from16 v4, v16

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .local v0, "manifest":Lorg/json/JSONObject;
    goto :goto_3

    .line 156
    .end local v7    # "bytes":[B
    .end local v18    # "name":Ljava/lang/String;
    .end local v20    # "n":I
    .local v0, "name":Ljava/lang/String;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "n":I
    :cond_6
    move-object/from16 v18, v0

    move/from16 v20, v4

    .end local v0    # "name":Ljava/lang/String;
    .end local v4    # "n":I
    .restart local v18    # "name":Ljava/lang/String;
    .restart local v20    # "n":I
    move-wide/from16 v4, v16

    .line 161
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .end local v16    # "total":J
    .end local v19    # "parent":Ljava/io/File;
    .end local v20    # "n":I
    .local v4, "total":J
    :goto_3
    :try_start_a
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 162
    .end local v12    # "out":Ljava/io/File;
    .end local v13    # "base":Ljava/lang/String;
    .end local v14    # "full":Ljava/lang/String;
    .end local v18    # "name":Ljava/lang/String;
    move-object/from16 v8, p1

    move-object v7, v15

    goto/16 :goto_0

    .line 163
    .end local v11    # "entry":Ljava/util/zip/ZipEntry;
    :catchall_1
    move-exception v0

    move-object/from16 v19, v6

    goto/16 :goto_b

    .end local v4    # "total":J
    .end local v15    # "raw":Ljava/io/InputStream;
    .local v7, "raw":Ljava/io/InputStream;
    .restart local v16    # "total":J
    :catchall_2
    move-exception v0

    move-object v15, v7

    move-object/from16 v19, v6

    move-wide/from16 v4, v16

    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    goto/16 :goto_b

    .line 137
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .restart local v0    # "name":Ljava/lang/String;
    .restart local v4    # "total":J
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v11    # "entry":Ljava/util/zip/ZipEntry;
    :cond_7
    move-object/from16 v18, v0

    move-wide/from16 v16, v4

    move-object v15, v7

    .line 138
    .end local v0    # "name":Ljava/lang/String;
    .end local v4    # "total":J
    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v16    # "total":J
    .restart local v18    # "name":Ljava/lang/String;
    :try_start_b
    new-instance v0, Ljava/lang/Exception;

    const-string v4, "\u0645\u0633\u0627\u0631 \u063a\u064a\u0631 \u0622\u0645\u0646 \u062f\u0627\u062e\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629."

    invoke-direct {v0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "stage":Ljava/io/File;
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v6    # "buffer":[B
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "count":I
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 163
    .end local v11    # "entry":Ljava/util/zip/ZipEntry;
    .end local v18    # "name":Ljava/lang/String;
    .restart local v2    # "stage":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "total":J
    .restart local v6    # "buffer":[B
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "count":I
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_3
    move-exception v0

    move-wide/from16 v16, v4

    move-object v15, v7

    move-object/from16 v19, v6

    .end local v4    # "total":J
    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v16    # "total":J
    goto/16 :goto_b

    .line 135
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .restart local v4    # "total":J
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v11    # "entry":Ljava/util/zip/ZipEntry;
    :cond_8
    move-wide/from16 v16, v4

    move-object v15, v7

    .end local v4    # "total":J
    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v16    # "total":J
    new-instance v0, Ljava/lang/Exception;

    const-string v4, "\u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062a\u062d\u062a\u0648\u064a \u0639\u0644\u0649 \u0639\u0646\u0627\u0635\u0631 \u0643\u062b\u064a\u0631\u0629."

    invoke-direct {v0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "stage":Ljava/io/File;
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v6    # "buffer":[B
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "count":I
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 163
    .end local v11    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v2    # "stage":Ljava/io/File;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v6    # "buffer":[B
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "count":I
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_4
    move-exception v0

    move-object/from16 v19, v6

    move-wide/from16 v4, v16

    goto/16 :goto_b

    .line 134
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .restart local v4    # "total":J
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v11    # "entry":Ljava/util/zip/ZipEntry;
    :cond_9
    move-wide/from16 v16, v4

    move-object v15, v7

    .line 163
    .end local v4    # "total":J
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v11    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v16    # "total":J
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V

    .line 165
    if-eqz v3, :cond_1d

    .line 166
    const-string v0, "id"

    const-string v4, ""

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    .local v0, "id":Ljava/lang/String;
    const-string v5, "name"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 168
    .local v5, "name":Ljava/lang/String;
    const-string v7, "version"

    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 169
    .local v7, "version":Ljava/lang/String;
    const-string v8, "[A-Za-z0-9._-]{2,64}"

    invoke-virtual {v0, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 170
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1b

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1b

    .line 171
    const-string v8, "runtime"

    const-string v11, "declarative"

    invoke-virtual {v3, v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 172
    .local v8, "runtime":Ljava/lang/String;
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "javascript"

    if-nez v11, :cond_b

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    goto :goto_4

    .line 173
    :cond_a
    new-instance v4, Ljava/lang/Exception;

    const-string v11, "\u0646\u0648\u0639 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645. \u0627\u0633\u062a\u062e\u062f\u0645 declarative \u0623\u0648 javascript."

    invoke-direct {v4, v11}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 174
    :cond_b
    :goto_4
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e

    .line 175
    const-string v11, "action"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 176
    .local v11, "action":Lorg/json/JSONObject;
    if-eqz v11, :cond_d

    const-string v13, "handler"

    invoke-virtual {v11, v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 178
    new-instance v12, Ljava/io/File;

    const-string v13, "main.js"

    invoke-direct {v12, v2, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 179
    .local v12, "script":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v18, 0x0

    cmp-long v13, v13, v18

    if-eqz v13, :cond_c

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/32 v18, 0x80000

    cmp-long v13, v13, v18

    if-gtz v13, :cond_c

    goto :goto_5

    .line 180
    :cond_c
    new-instance v4, Ljava/lang/Exception;

    const-string v13, "\u0645\u0644\u0641 main.js \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f \u0623\u0648 \u062d\u062c\u0645\u0647 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d."

    invoke-direct {v4, v13}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 177
    .end local v12    # "script":Ljava/io/File;
    :cond_d
    new-instance v4, Ljava/lang/Exception;

    const-string v12, "\u0625\u0636\u0627\u0641\u0629 JavaScript \u062a\u062d\u062a\u0627\u062c action.handler=javascript."

    invoke-direct {v4, v12}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 182
    .end local v11    # "action":Lorg/json/JSONObject;
    :cond_e
    :goto_5
    const-string v11, "dependencies"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 183
    .local v11, "dependencies":Lorg/json/JSONArray;
    if-eqz v11, :cond_12

    const/4 v12, 0x0

    .local v12, "i":I
    :goto_6
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_11

    .line 184
    invoke-virtual {v11, v12, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 185
    .local v13, "dependency":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_10

    new-instance v14, Ljava/io/File;

    move-object/from16 v18, v4

    iget-object v4, v1, Lcom/mimax/ai/ExtensionManagerActivity;->root:Ljava/io/File;

    invoke-direct {v14, v4, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_f

    move-object/from16 v19, v6

    goto :goto_7

    .line 186
    :cond_f
    new-instance v4, Ljava/lang/Exception;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v6

    .end local v6    # "buffer":[B
    .local v19, "buffer":[B
    const-string v6, "\u0627\u0639\u062a\u0645\u0627\u062f\u064a\u0629 \u0646\u0627\u0642\u0635\u0629: "

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 185
    .end local v19    # "buffer":[B
    .restart local v6    # "buffer":[B
    :cond_10
    move-object/from16 v18, v4

    move-object/from16 v19, v6

    .line 183
    .end local v6    # "buffer":[B
    .end local v13    # "dependency":Ljava/lang/String;
    .restart local v19    # "buffer":[B
    :goto_7
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, v18

    move-object/from16 v6, v19

    goto :goto_6

    .end local v19    # "buffer":[B
    .restart local v6    # "buffer":[B
    :cond_11
    move-object/from16 v19, v6

    .end local v6    # "buffer":[B
    .restart local v19    # "buffer":[B
    goto :goto_8

    .end local v12    # "i":I
    .end local v19    # "buffer":[B
    .restart local v6    # "buffer":[B
    :cond_12
    move-object/from16 v19, v6

    .line 188
    .end local v6    # "buffer":[B
    .restart local v19    # "buffer":[B
    :goto_8
    const-string v4, "min_app_version"

    const/16 v6, 0x1e

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 189
    .local v4, "minVersion":I
    const-string v6, "max_android_sdk"

    const/16 v12, 0x3e8

    invoke-virtual {v3, v6, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 190
    .local v6, "maxSdk":I
    const/16 v12, 0x21

    if-gt v4, v12, :cond_1a

    .line 191
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v12, v6, :cond_19

    .line 192
    new-instance v12, Ljava/io/File;

    iget-object v13, v1, Lcom/mimax/ai/ExtensionManagerActivity;->root:Ljava/io/File;

    invoke-direct {v12, v13, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 193
    .local v12, "target":Ljava/io/File;
    const/4 v13, 0x0

    .line 194
    .local v13, "backup":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_16

    .line 195
    new-instance v14, Ljava/io/File;

    move-object/from16 v18, v3

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .local v18, "manifest":Lorg/json/JSONObject;
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    move/from16 v20, v4

    .end local v4    # "minVersion":I
    .local v20, "minVersion":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v6

    .end local v6    # "maxSdk":I
    .local v21, "maxSdk":I
    const-string v6, "extension_backups/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v14, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v14

    .line 196
    .local v3, "backups":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_14

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_9

    :cond_13
    new-instance v4, Ljava/lang/Exception;

    const-string v6, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0627\u0644\u0646\u0633\u062e \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629."

    invoke-direct {v4, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 197
    :cond_14
    :goto_9
    new-instance v4, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "backup-"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move v14, v10

    move-object/from16 v22, v11

    .end local v10    # "count":I
    .end local v11    # "dependencies":Lorg/json/JSONArray;
    .local v14, "count":I
    .local v22, "dependencies":Lorg/json/JSONArray;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v13, v4

    .line 198
    invoke-virtual {v12, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_a

    :cond_15
    new-instance v4, Ljava/lang/Exception;

    const-string v6, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629\u061b \u0623\u064f\u0644\u063a\u064a \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u0644\u062d\u0645\u0627\u064a\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629."

    invoke-direct {v4, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 194
    .end local v14    # "count":I
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .end local v20    # "minVersion":I
    .end local v21    # "maxSdk":I
    .end local v22    # "dependencies":Lorg/json/JSONArray;
    .local v3, "manifest":Lorg/json/JSONObject;
    .restart local v4    # "minVersion":I
    .restart local v6    # "maxSdk":I
    .restart local v10    # "count":I
    .restart local v11    # "dependencies":Lorg/json/JSONArray;
    :cond_16
    move-object/from16 v18, v3

    move/from16 v20, v4

    move/from16 v21, v6

    move v14, v10

    move-object/from16 v22, v11

    .line 200
    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v4    # "minVersion":I
    .end local v6    # "maxSdk":I
    .end local v10    # "count":I
    .end local v11    # "dependencies":Lorg/json/JSONArray;
    .restart local v14    # "count":I
    .restart local v18    # "manifest":Lorg/json/JSONObject;
    .restart local v20    # "minVersion":I
    .restart local v21    # "maxSdk":I
    .restart local v22    # "dependencies":Lorg/json/JSONArray;
    :goto_a
    invoke-virtual {v2, v12}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_18

    .line 201
    if-eqz v13, :cond_17

    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-virtual {v13, v12}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 202
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062b\u0628\u064a\u062a \u0648\u062a\u0639\u0630\u0631\u062a \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629\u061b \u0627\u0644\u0646\u0633\u062e\u0629 \u0645\u062d\u0641\u0648\u0638\u0629 \u0641\u064a "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 203
    :cond_17
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u062a\u0639\u0630\u0631 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0625\u0636\u0627\u0641\u0629\u061b \u062a\u0645\u062a \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629 \u0625\u0646 \u0648\u062c\u062f\u062a."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 205
    :cond_18
    const/4 v3, 0x1

    invoke-static {v1, v0, v3}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 206
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a/\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v3}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") \u0645\u0639 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629 \u0625\u0646 \u0648\u062c\u062f\u062a."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    .line 208
    return-void

    .line 191
    .end local v12    # "target":Ljava/io/File;
    .end local v13    # "backup":Ljava/io/File;
    .end local v14    # "count":I
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .end local v20    # "minVersion":I
    .end local v21    # "maxSdk":I
    .end local v22    # "dependencies":Lorg/json/JSONArray;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "minVersion":I
    .restart local v6    # "maxSdk":I
    .restart local v10    # "count":I
    .restart local v11    # "dependencies":Lorg/json/JSONArray;
    :cond_19
    move-object/from16 v18, v3

    move/from16 v20, v4

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v4    # "minVersion":I
    .restart local v18    # "manifest":Lorg/json/JSONObject;
    .restart local v20    # "minVersion":I
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0645\u062a\u0648\u0627\u0641\u0642\u0629 \u0645\u0639 \u0625\u0635\u062f\u0627\u0631 Android \u0627\u0644\u062d\u0627\u0644\u064a."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 190
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .end local v20    # "minVersion":I
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v4    # "minVersion":I
    :cond_1a
    move-object/from16 v18, v3

    move/from16 v20, v4

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v4    # "minVersion":I
    .restart local v18    # "manifest":Lorg/json/JSONObject;
    .restart local v20    # "minVersion":I
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0647\u0630\u0647 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062a\u062a\u0637\u0644\u0628 \u0625\u0635\u062f\u0627\u0631 \u062a\u0637\u0628\u064a\u0642 \u0623\u062d\u062f\u062b."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 170
    .end local v8    # "runtime":Ljava/lang/String;
    .end local v11    # "dependencies":Lorg/json/JSONArray;
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .end local v19    # "buffer":[B
    .end local v20    # "minVersion":I
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .local v6, "buffer":[B
    :cond_1b
    move-object/from16 v18, v3

    move-object/from16 v19, v6

    move v14, v10

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .end local v6    # "buffer":[B
    .end local v10    # "count":I
    .restart local v14    # "count":I
    .restart local v18    # "manifest":Lorg/json/JSONObject;
    .restart local v19    # "buffer":[B
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0627\u0644\u0627\u0633\u0645 \u0648\u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0645\u0637\u0644\u0648\u0628\u0627\u0646."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 169
    .end local v14    # "count":I
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .end local v19    # "buffer":[B
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v6    # "buffer":[B
    .restart local v10    # "count":I
    :cond_1c
    move-object/from16 v18, v3

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v18    # "manifest":Lorg/json/JSONObject;
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0645\u0639\u0631\u0651\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 165
    .end local v0    # "id":Ljava/lang/String;
    .end local v5    # "name":Ljava/lang/String;
    .end local v7    # "version":Ljava/lang/String;
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    :cond_1d
    move-object/from16 v18, v3

    .end local v3    # "manifest":Lorg/json/JSONObject;
    .restart local v18    # "manifest":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u0645\u0644\u0641 manifest.json \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f."

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v16    # "total":J
    .end local v18    # "manifest":Lorg/json/JSONObject;
    .restart local v3    # "manifest":Lorg/json/JSONObject;
    .local v4, "total":J
    .local v7, "raw":Ljava/io/InputStream;
    :catchall_5
    move-exception v0

    move-object/from16 v18, v3

    move-wide/from16 v16, v4

    move-object/from16 v19, v6

    move-object v15, v7

    move v14, v10

    .end local v6    # "buffer":[B
    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v19    # "buffer":[B
    :goto_b
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V

    throw v0

    .line 130
    .end local v4    # "total":J
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "count":I
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v19    # "buffer":[B
    .local v0, "manifest":Lorg/json/JSONObject;
    .local v3, "total":J
    .local v5, "count":I
    .restart local v6    # "buffer":[B
    .restart local v7    # "raw":Ljava/io/InputStream;
    :cond_1e
    move-object/from16 v19, v6

    move-object v15, v7

    .end local v6    # "buffer":[B
    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v15    # "raw":Ljava/io/InputStream;
    .restart local v19    # "buffer":[B
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u0644\u0641."

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    .line 124
    .end local v0    # "manifest":Lorg/json/JSONObject;
    .end local v3    # "total":J
    .end local v5    # "count":I
    .end local v15    # "raw":Ljava/io/InputStream;
    .end local v19    # "buffer":[B
    :cond_1f
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0645\u0624\u0642\u062a."

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private pick()V
    .locals 3

    .line 107
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 108
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 109
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 110
    const/16 v1, 0x32a

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ExtensionManagerActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0645\u0646\u062a\u0642\u064a \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    .line 112
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private readFile(Ljava/io/File;I)[B
    .locals 5
    .param p1, "f"    # Ljava/io/File;
    .param p2, "max"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 211
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    int-to-long v2, p2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    .line 212
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 213
    .local v0, "in":Ljava/io/FileInputStream;
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 214
    .local v1, "b":[B
    const/4 v2, 0x0

    .line 215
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

    .line 216
    .end local v4    # "n":I
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 217
    return-object v1

    .line 211
    .end local v0    # "in":Ljava/io/FileInputStream;
    .end local v1    # "b":[B
    .end local v2    # "off":I
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "manifest \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private render()V
    .locals 18

    .line 221
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 222
    iget-object v0, v1, Lcom/mimax/ai/ExtensionManagerActivity;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 223
    .local v2, "dirs":[Ljava/io/File;
    const/4 v3, 0x0

    if-eqz v2, :cond_5

    array-length v0, v2

    if-nez v0, :cond_0

    move-object/from16 v16, v2

    goto/16 :goto_5

    .line 231
    :cond_0
    array-length v4, v2

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v2, v5

    .line 232
    .local v6, "dir":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    move-object/from16 v16, v2

    goto/16 :goto_4

    .line 233
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v7, "manifest.json"

    invoke-direct {v0, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v7, v0

    .line 235
    .local v7, "mf":Ljava/io/File;
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/String;

    const/high16 v9, 0x20000

    invoke-direct {v1, v7, v9}, Lcom/mimax/ai/ExtensionManagerActivity;->readFile(Ljava/io/File;I)[B

    move-result-object v9

    const-string v10, "UTF-8"

    invoke-direct {v8, v9, v10}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 236
    .local v0, "m":Lorg/json/JSONObject;
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 237
    .local v8, "card":Landroid/widget/LinearLayout;
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 238
    const/16 v9, 0xc

    invoke-direct {v1, v9}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v10

    const/16 v11, 0xa

    invoke-direct {v1, v11}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v9}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v11}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v11

    invoke-virtual {v8, v10, v12, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 239
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v9

    invoke-static {v9}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v9

    iget v9, v9, Lcom/mimax/ai/Theme;->surface:I

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 240
    const-string v9, "id"

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 241
    .local v9, "extensionId":Ljava/lang/String;
    invoke-static {v1, v9}, Lcom/mimax/ai/ExtensionState;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v10

    .line 242
    .local v10, "enabled":Z
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 243
    .local v11, "label":Landroid/widget/TextView;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "name"

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "  \u2022  "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "version"

    const-string v14, ""

    invoke-virtual {v0, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v10, :cond_2

    :try_start_1
    const-string v13, "  \u2022  \u0645\u0641\u0639\u0644\u0629"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 288
    .end local v0    # "m":Lorg/json/JSONObject;
    .end local v8    # "card":Landroid/widget/LinearLayout;
    .end local v9    # "extensionId":Ljava/lang/String;
    .end local v10    # "enabled":Z
    .end local v11    # "label":Landroid/widget/TextView;
    :catch_0
    move-exception v0

    move-object/from16 v16, v2

    goto/16 :goto_3

    .line 243
    .restart local v0    # "m":Lorg/json/JSONObject;
    .restart local v8    # "card":Landroid/widget/LinearLayout;
    .restart local v9    # "extensionId":Ljava/lang/String;
    .restart local v10    # "enabled":Z
    .restart local v11    # "label":Landroid/widget/TextView;
    :cond_2
    :try_start_2
    const-string v13, "  \u2022  \u0645\u0639\u0637\u0644\u0629"

    :goto_1
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 245
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v12

    invoke-static {v12}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v12

    iget v12, v12, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 246
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 248
    .local v12, "desc":Landroid/widget/TextView;
    const-string v13, "description"

    const-string v14, "\u0628\u062f\u0648\u0646 \u0648\u0635\u0641"

    invoke-virtual {v0, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v13

    invoke-static {v13}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v13

    iget v13, v13, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 250
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    new-instance v13, Landroid/widget/Button;

    invoke-direct {v13, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 252
    .local v13, "toggle":Landroid/widget/Button;
    if-eqz v10, :cond_3

    :try_start_3
    const-string v14, "\u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :cond_3
    :try_start_4
    const-string v14, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    :goto_2
    invoke-virtual {v13, v14}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 253
    invoke-virtual {v13, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 254
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    new-instance v14, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda13;

    invoke-direct {v14, v1, v9}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    new-instance v14, Landroid/widget/Button;

    invoke-direct {v14, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 261
    .local v14, "action":Landroid/widget/Button;
    const-string v15, "\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 262
    invoke-virtual {v14, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 263
    invoke-virtual {v14, v10}, Landroid/widget/Button;->setEnabled(Z)V

    .line 264
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    new-instance v15, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v15, v1, v0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 266
    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 267
    .local v15, "rollback":Landroid/widget/Button;
    const-string v3, "\u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u0633\u0627\u0628\u0642"

    invoke-virtual {v15, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 268
    const/4 v3, 0x0

    invoke-virtual {v15, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 269
    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 270
    new-instance v3, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, v9, v6}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v15, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 272
    .local v3, "permissions":Landroid/widget/Button;
    move-object/from16 v16, v2

    .end local v2    # "dirs":[Ljava/io/File;
    .local v16, "dirs":[Ljava/io/File;
    :try_start_5
    const-string v2, "\u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a \u0648\u0633\u062c\u0644 \u0627\u0644\u0623\u062e\u0637\u0627\u0621"

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 273
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 274
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    new-instance v2, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1, v9, v0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 277
    .local v2, "remove":Landroid/widget/Button;
    move-object/from16 v17, v3

    .end local v3    # "permissions":Landroid/widget/Button;
    .local v17, "permissions":Landroid/widget/Button;
    const-string v3, "\u0625\u0632\u0627\u0644\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 278
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 279
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 280
    new-instance v3, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, v1, v0, v9, v6}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 287
    invoke-direct {v1, v8}, Lcom/mimax/ai/ExtensionManagerActivity;->addCard(Landroid/widget/LinearLayout;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 293
    .end local v0    # "m":Lorg/json/JSONObject;
    .end local v2    # "remove":Landroid/widget/Button;
    .end local v8    # "card":Landroid/widget/LinearLayout;
    .end local v9    # "extensionId":Ljava/lang/String;
    .end local v10    # "enabled":Z
    .end local v11    # "label":Landroid/widget/TextView;
    .end local v12    # "desc":Landroid/widget/TextView;
    .end local v13    # "toggle":Landroid/widget/Button;
    .end local v14    # "action":Landroid/widget/Button;
    .end local v15    # "rollback":Landroid/widget/Button;
    .end local v17    # "permissions":Landroid/widget/Button;
    goto :goto_4

    .line 288
    :catch_1
    move-exception v0

    goto :goto_3

    .end local v16    # "dirs":[Ljava/io/File;
    .local v2, "dirs":[Ljava/io/File;
    :catch_2
    move-exception v0

    move-object/from16 v16, v2

    .line 289
    .end local v2    # "dirs":[Ljava/io/File;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "dirs":[Ljava/io/File;
    :goto_3
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 290
    .local v2, "bad":Landroid/widget/TextView;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    const v3, -0xaaab

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 292
    iget-object v3, v1, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "bad":Landroid/widget/TextView;
    .end local v6    # "dir":Ljava/io/File;
    .end local v7    # "mf":Ljava/io/File;
    :goto_4
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v2, v16

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 295
    .end local v16    # "dirs":[Ljava/io/File;
    .local v2, "dirs":[Ljava/io/File;
    :cond_4
    return-void

    .line 223
    :cond_5
    move-object/from16 v16, v2

    .line 224
    .end local v2    # "dirs":[Ljava/io/File;
    .restart local v16    # "dirs":[Ljava/io/File;
    :goto_5
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 225
    .local v0, "empty":Landroid/widget/TextView;
    const-string v2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0636\u0627\u0641\u0627\u062a \u0645\u0633\u062a\u0648\u0631\u062f\u0629 \u062d\u0627\u0644\u064a\u0627\u064b."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 227
    const/16 v2, 0x8

    invoke-direct {v1, v2}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 228
    iget-object v2, v1, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    return-void
.end method

.method private restoreBackup(Ljava/lang/String;Ljava/io/File;)V
    .locals 10
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "target"    # Ljava/io/File;

    .line 298
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "extension_backups/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 299
    .local v0, "backups":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 300
    .local v1, "versions":[Ljava/io/File;
    const/4 v2, 0x0

    .line 301
    .local v2, "latest":Ljava/io/File;
    if-eqz v1, :cond_2

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 302
    .local v5, "candidate":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v2, :cond_0

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_1

    :cond_0
    move-object v2, v5

    .line 301
    .end local v5    # "candidate":Ljava/io/File;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 303
    :cond_2
    if-nez v2, :cond_3

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u0633\u062e\u0629 \u0633\u0627\u0628\u0642\u0629."

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 304
    :cond_3
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "extension-current-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 305
    .local v3, "current":Ljava/io/File;
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u062d\u0627\u0644\u064a."

    invoke-direct {p0, v4}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 306
    :cond_4
    invoke-virtual {v2, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_5
    const-string v4, "\u0641\u0634\u0644\u062a \u0627\u0644\u0627\u0633\u062a\u0639\u0627\u062f\u0629\u061b \u062a\u0645 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u062d\u0627\u0644\u064a."

    invoke-direct {p0, v4}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 307
    :cond_6
    const/4 v4, 0x1

    invoke-static {p0, p1, v4}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 308
    const-string v4, "\u062a\u0645\u062a \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0646\u0633\u062e\u0629 \u0633\u0627\u0628\u0642\u0629."

    invoke-static {p0, p1, v4}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    const-string v4, "\u062a\u0645\u062a \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629."

    invoke-direct {p0, v4}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    .line 310
    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->render()V

    .line 311
    return-void
.end method

.method private showPermissionsAndLogs(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "manifest"    # Lorg/json/JSONObject;

    .line 314
    const-string v0, "permissions"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 315
    .local v0, "requested":Lorg/json/JSONArray;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 316
    .local v1, "labels":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 317
    .local v2, "keys":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v0, :cond_2

    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 318
    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 319
    .local v4, "key":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0, p1, v4}, Lcom/mimax/ai/ExtensionState;->permissionGranted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, " (\u0645\u0633\u0645\u0648\u062d)"

    goto :goto_1

    :cond_0
    const-string v6, " (\u063a\u064a\u0631 \u0645\u0633\u0645\u0648\u062d)"

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 317
    .end local v4    # "key":Ljava/lang/String;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 321
    .end local v3    # "i":I
    :cond_2
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 322
    .local v3, "items":[Ljava/lang/String;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Z

    .line 323
    .local v4, "checked":[Z
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_3

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {p0, p1, v6}, Lcom/mimax/ai/ExtensionState;->permissionGranted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    aput-boolean v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 324
    .end local v5    # "i":I
    :cond_3
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0635\u0644\u0627\u062d\u064a\u0627\u062a "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;

    invoke-direct {v6, p0, p1, v2}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v5, v3, v4, v6}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 325
    const-string v6, "\u062d\u0641\u0638"

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0, p1}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/lang/String;)V

    const-string v8, "\u0633\u062c\u0644 \u0627\u0644\u0623\u062e\u0637\u0627\u0621"

    invoke-virtual {v5, v8, v6}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 327
    const-string v6, "\u0625\u063a\u0644\u0627\u0642"

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 328
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 366
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$addBuiltinExtractor$13$com-mimax-ai-ExtensionManagerActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 348
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/LogoBinExtractorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-mimax-ai-ExtensionManagerActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 61
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionRecoveryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-ExtensionManagerActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 66
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionDeveloperActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-ExtensionManagerActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 71
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionStoreActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-mimax-ai-ExtensionManagerActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 76
    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->pick()V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-mimax-ai-ExtensionManagerActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 87
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->finish()V

    return-void
.end method

.method synthetic lambda$render$10$com-mimax-ai-ExtensionManagerActivity(Lorg/json/JSONObject;Ljava/lang/String;Ljava/io/File;Landroid/view/View;)V
    .locals 3
    .param p1, "m"    # Lorg/json/JSONObject;
    .param p2, "extensionId"    # Ljava/lang/String;
    .param p3, "dir"    # Ljava/io/File;
    .param p4, "v"    # Landroid/view/View;

    .line 280
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 281
    const-string v1, "\u062d\u0630\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0647\u0644 \u062a\u0631\u064a\u062f \u062d\u0630\u0641 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 282
    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p3, p2}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/io/File;Ljava/lang/String;)V

    .line 283
    const-string v2, "\u062d\u0630\u0641"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 286
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 280
    return-void
.end method

.method synthetic lambda$render$5$com-mimax-ai-ExtensionManagerActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 1
    .param p1, "extensionId"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 256
    invoke-static {p0, p1}, Lcom/mimax/ai/ExtensionState;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 257
    invoke-static {p0, p1}, Lcom/mimax/ai/ExtensionState;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    goto :goto_0

    :cond_0
    const-string v0, "\u062a\u0645 \u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    :goto_0
    invoke-static {p0, p1, v0}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->render()V

    .line 259
    return-void
.end method

.method synthetic lambda$render$6$com-mimax-ai-ExtensionManagerActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 1
    .param p1, "m"    # Lorg/json/JSONObject;
    .param p2, "v"    # Landroid/view/View;

    .line 265
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/mimax/ai/ExtensionRuntime;->run(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$render$7$com-mimax-ai-ExtensionManagerActivity(Ljava/lang/String;Ljava/io/File;Landroid/view/View;)V
    .locals 0
    .param p1, "extensionId"    # Ljava/lang/String;
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "v"    # Landroid/view/View;

    .line 270
    invoke-direct {p0, p1, p2}, Lcom/mimax/ai/ExtensionManagerActivity;->restoreBackup(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$render$8$com-mimax-ai-ExtensionManagerActivity(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0
    .param p1, "extensionId"    # Ljava/lang/String;
    .param p2, "m"    # Lorg/json/JSONObject;
    .param p3, "v"    # Landroid/view/View;

    .line 275
    invoke-direct {p0, p1, p2}, Lcom/mimax/ai/ExtensionManagerActivity;->showPermissionsAndLogs(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$render$9$com-mimax-ai-ExtensionManagerActivity(Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "extensionId"    # Ljava/lang/String;
    .param p3, "dialog"    # Landroid/content/DialogInterface;
    .param p4, "which"    # I

    .line 284
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionManagerActivity;->deleteTree(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-static {p0, p2, v0}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "\u062a\u0645\u062a \u0625\u0632\u0627\u0644\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->render()V

    goto :goto_0

    .line 285
    :cond_0
    const-string v0, "\u062a\u0639\u0630\u0631\u062a \u0625\u0632\u0627\u0644\u0629 \u0628\u0639\u0636 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    .line 286
    :goto_0
    return-void
.end method

.method synthetic lambda$showPermissionsAndLogs$11$com-mimax-ai-ExtensionManagerActivity(Ljava/lang/String;Ljava/util/ArrayList;Landroid/content/DialogInterface;IZ)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "keys"    # Ljava/util/ArrayList;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "which"    # I
    .param p5, "value"    # Z

    .line 324
    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, p1, v0, p5}, Lcom/mimax/ai/ExtensionState;->setPermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$showPermissionsAndLogs$12$com-mimax-ai-ExtensionManagerActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 326
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0633\u062c\u0644 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-static {p0, p1}, Lcom/mimax/ai/ExtensionState;->readLog(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 115
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 116
    const/16 v0, 0x32a

    if-ne p1, v0, :cond_2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 117
    :cond_0
    :try_start_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->install(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 118
    goto :goto_1

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0631\u0641\u0636\u062a \u0627\u0644\u0625\u0636\u0627\u0641\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    .line 119
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->render()V

    .line 120
    return-void

    .line 116
    :cond_2
    :goto_2
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 14
    .param p1, "state"    # Landroid/os/Bundle;

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 37
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "extensions"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/ExtensionManagerActivity;->root:Ljava/io/File;

    .line 38
    iget-object v0, p0, Lcom/mimax/ai/ExtensionManagerActivity;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ExtensionManagerActivity;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 39
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 40
    .local v0, "th":Lcom/mimax/ai/Theme;
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 41
    .local v1, "page":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    iget v3, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 45
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 46
    .local v3, "title":Landroid/widget/TextView;
    const-string v4, "\u0625\u062f\u0627\u0631\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a .mt1"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget v4, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    const/high16 v4, 0x41a80000    # 21.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 49
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 52
    .local v4, "info":Landroid/widget/TextView;
    const-string v5, "\u0625\u0636\u0627\u0641\u0627\u062a .mt1 \u0642\u0627\u0628\u0644\u0629 \u0644\u0644\u062a\u062b\u0628\u064a\u062a \u0648\u0627\u0644\u062a\u062d\u062f\u064a\u062b \u062f\u0648\u0646 \u0625\u0639\u0627\u062f\u0629 \u0628\u0646\u0627\u0621 \u0627\u0644\u062a\u0637\u0628\u064a\u0642. \u0634\u063a\u0651\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0648\u0627\u0645\u0646\u062d\u0647\u0627 \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a \u0627\u0644\u0645\u0637\u0644\u0648\u0628\u0629 \u0645\u0646 \u0634\u0627\u0634\u0629 \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a."

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget v5, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 55
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 58
    .local v5, "recovery":Landroid/widget/Button;
    const-string v6, "\u0648\u0636\u0639 \u0627\u0644\u0635\u064a\u0627\u0646\u0629 \u0648\u0627\u0644\u0625\u0646\u0642\u0627\u0630"

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 60
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    new-instance v7, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 63
    .local v7, "developer":Landroid/widget/Button;
    const-string v9, "\u0623\u062f\u0648\u0627\u062a \u0645\u0637\u0648\u0631\u064a \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a"

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {v7, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 65
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v9, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v9, p0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 68
    .local v9, "store":Landroid/widget/Button;
    const-string v11, "\u0645\u062a\u062c\u0631 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a"

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 69
    invoke-virtual {v9, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 70
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v12

    invoke-direct {v11, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v11, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v11, p0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;)V

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    new-instance v11, Landroid/widget/Button;

    invoke-direct {v11, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 73
    .local v11, "install":Landroid/widget/Button;
    const-string v12, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0625\u0636\u0627\u0641\u0629 .mt1"

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 74
    invoke-virtual {v11, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 75
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x30

    invoke-direct {p0, v13}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v13

    invoke-direct {v12, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v12, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda9;

    invoke-direct {v12, p0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 79
    .local v12, "scroll":Landroid/widget/ScrollView;
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v13, p0, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    .line 80
    iget-object v13, p0, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 81
    iget-object v2, p0, Lcom/mimax/ai/ExtensionManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 82
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 84
    .local v2, "back":Landroid/widget/Button;
    const-string v13, "\u0627\u0644\u0639\u0648\u062f\u0629"

    invoke-virtual {v2, v13}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 85
    invoke-virtual {v2, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 86
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionManagerActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v6, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0}, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/ExtensionManagerActivity;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    invoke-virtual {p0, v1}, Lcom/mimax/ai/ExtensionManagerActivity;->setContentView(Landroid/view/View;)V

    .line 89
    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->render()V

    .line 90
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v8, "store_file_path"

    invoke-virtual {v6, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 91
    .local v6, "downloaded":Ljava/lang/String;
    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    .line 92
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v10

    invoke-virtual {v10, v8}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 93
    :try_start_0
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionManagerActivity;->install(Landroid/net/Uri;)V

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->render()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    goto :goto_0

    :catch_0
    move-exception v8

    .local v8, "e":Ljava/lang/Exception;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u0631\u0641\u0636\u062a \u0627\u0644\u0625\u0636\u0627\u0641\u0629: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/mimax/ai/ExtensionManagerActivity;->toast(Ljava/lang/String;)V

    .line 96
    .end local v8    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 99
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 100
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->recoveryId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 101
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionRecoveryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionManagerActivity;->startActivity(Landroid/content/Intent;)V

    .line 102
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionManagerActivity;->finish()V

    .line 104
    :cond_0
    return-void
.end method
