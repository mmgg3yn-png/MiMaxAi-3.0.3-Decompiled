.class public Lcom/mimax/ai/ExtensionStoreActivity;
.super Landroid/app/Activity;
.source "ExtensionStoreActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 17
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionStoreActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method static synthetic lambda$onCreate$1(Landroid/widget/Button;Landroid/widget/TextView;Ljava/lang/Exception;)V
    .locals 2
    .param p0, "install"    # Landroid/widget/Button;
    .param p1, "status"    # Landroid/widget/TextView;
    .param p2, "e"    # Ljava/lang/Exception;

    .line 54
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setEnabled(Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0641\u0634\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-mimax-ai-ExtensionStoreActivity(Ljava/io/File;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 3
    .param p1, "out"    # Ljava/io/File;
    .param p2, "install"    # Landroid/widget/Button;
    .param p3, "status"    # Landroid/widget/TextView;

    .line 49
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "store_file_path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionStoreActivity;->startActivity(Landroid/content/Intent;)V

    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    const-string v1, "\u062a\u0645 \u0627\u0644\u062a\u0646\u0632\u064a\u0644. \u0623\u0643\u0645\u0644 \u0627\u0644\u0641\u062d\u0635 \u0648\u0627\u0644\u062a\u062b\u0628\u064a\u062a \u0641\u064a \u0645\u062f\u064a\u0631 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a."

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-ExtensionStoreActivity(Ljava/lang/String;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 16
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "install"    # Landroid/widget/Button;
    .param p3, "status"    # Landroid/widget/TextView;

    .line 35
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/ExtensionStoreActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "store-download.mt1"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 36
    .local v4, "out":Ljava/io/File;
    const/4 v5, 0x0

    .line 38
    .local v5, "connection":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v0, Ljava/net/URL;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v6, p1

    :try_start_1
    invoke-direct {v0, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v5, v0

    .line 39
    const/16 v0, 0x3a98

    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 40
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->connect()V

    .line 41
    const-string v0, "https"

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v7

    invoke-virtual {v7}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 42
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v7, 0xc8

    if-ne v0, v7, :cond_3

    .line 43
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/32 v9, 0x1400000

    cmp-long v0, v7, v9

    const-string v7, "\u062d\u062c\u0645 \u0627\u0644\u0645\u0644\u0641 \u0623\u0643\u0628\u0631 \u0645\u0646 20MB."

    if-gtz v0, :cond_2

    .line 44
    :try_start_2
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .local v0, "in":Ljava/io/InputStream;
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 45
    .local v8, "stream":Ljava/io/FileOutputStream;
    const/16 v11, 0x2000

    new-array v11, v11, [B

    .local v11, "buffer":[B
    const-wide/16 v12, 0x0

    .line 46
    .local v12, "total":J
    :goto_0
    invoke-virtual {v0, v11}, Ljava/io/InputStream;->read([B)I

    move-result v14

    move v15, v14

    .local v15, "n":I
    const/4 v9, -0x1

    if-eq v14, v9, :cond_1

    int-to-long v9, v15

    add-long/2addr v12, v9

    const-wide/32 v9, 0x1400000

    cmp-long v14, v12, v9

    if-gtz v14, :cond_0

    const/4 v14, 0x0

    invoke-virtual {v8, v11, v14, v15}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance v9, Ljava/lang/Exception;

    invoke-direct {v9, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v4    # "out":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "value":Ljava/lang/String;
    .end local p2    # "install":Landroid/widget/Button;
    .end local p3    # "status":Landroid/widget/TextView;
    throw v9

    .line 47
    .restart local v4    # "out":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "value":Ljava/lang/String;
    .restart local p2    # "install":Landroid/widget/Button;
    .restart local p3    # "status":Landroid/widget/TextView;
    :cond_1
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 48
    new-instance v7, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda0;

    invoke-direct {v7, v1, v4, v2, v3}, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionStoreActivity;Ljava/io/File;Landroid/widget/Button;Landroid/widget/TextView;)V

    invoke-virtual {v1, v7}, Lcom/mimax/ai/ExtensionStoreActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 55
    .end local v0    # "in":Ljava/io/InputStream;
    .end local v8    # "stream":Ljava/io/FileOutputStream;
    .end local v11    # "buffer":[B
    .end local v12    # "total":J
    .end local v15    # "n":I
    if-eqz v5, :cond_5

    :goto_1
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_3

    .line 43
    :cond_2
    :try_start_3
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v4    # "out":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "value":Ljava/lang/String;
    .end local p2    # "install":Landroid/widget/Button;
    .end local p3    # "status":Landroid/widget/TextView;
    throw v0

    .line 42
    .restart local v4    # "out":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "value":Ljava/lang/String;
    .restart local p2    # "install":Landroid/widget/Button;
    .restart local p3    # "status":Landroid/widget/TextView;
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HTTP "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v4    # "out":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "value":Ljava/lang/String;
    .end local p2    # "install":Landroid/widget/Button;
    .end local p3    # "status":Landroid/widget/TextView;
    throw v0

    .line 41
    .restart local v4    # "out":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "value":Ljava/lang/String;
    .restart local p2    # "install":Landroid/widget/Button;
    .restart local p3    # "status":Landroid/widget/TextView;
    :cond_4
    new-instance v0, Ljava/lang/Exception;

    const-string v7, "\u062a\u0645 \u0631\u0641\u0636 \u0627\u0644\u062a\u062d\u0648\u064a\u0644 \u0625\u0644\u0649 \u0627\u062a\u0635\u0627\u0644 \u063a\u064a\u0631 \u0622\u0645\u0646."

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v4    # "out":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "value":Ljava/lang/String;
    .end local p2    # "install":Landroid/widget/Button;
    .end local p3    # "status":Landroid/widget/TextView;
    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 55
    .restart local v4    # "out":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "value":Ljava/lang/String;
    .restart local p2    # "install":Landroid/widget/Button;
    .restart local p3    # "status":Landroid/widget/TextView;
    :catchall_0
    move-exception v0

    goto :goto_4

    .line 53
    :catch_0
    move-exception v0

    goto :goto_2

    .line 55
    :catchall_1
    move-exception v0

    move-object/from16 v6, p1

    goto :goto_4

    .line 53
    :catch_1
    move-exception v0

    move-object/from16 v6, p1

    .line 54
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    :try_start_4
    new-instance v7, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda1;

    invoke-direct {v7, v2, v3, v0}, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda1;-><init>(Landroid/widget/Button;Landroid/widget/TextView;Ljava/lang/Exception;)V

    invoke-virtual {v1, v7}, Lcom/mimax/ai/ExtensionStoreActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 55
    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v5, :cond_5

    goto :goto_1

    .line 56
    :cond_5
    :goto_3
    return-void

    .line 55
    :goto_4
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    throw v0
.end method

.method synthetic lambda$onCreate$3$com-mimax-ai-ExtensionStoreActivity(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/view/View;)V
    .locals 3
    .param p1, "url"    # Landroid/widget/EditText;
    .param p2, "status"    # Landroid/widget/TextView;
    .param p3, "install"    # Landroid/widget/Button;
    .param p4, "v"    # Landroid/view/View;

    .line 29
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 30
    .local v0, "value":Ljava/lang/String;
    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".mt1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Landroid/widget/Button;->setEnabled(Z)V

    const-string v1, "\u062c\u0627\u0631\u064d \u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629..."

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 34
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p3, p2}, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ExtensionStoreActivity;Ljava/lang/String;Landroid/widget/Button;Landroid/widget/TextView;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 56
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 57
    return-void

    .line 31
    :cond_1
    :goto_0
    const-string v1, "\u0627\u0633\u062a\u062e\u062f\u0645 \u0631\u0627\u0628\u0637 HTTPS \u0645\u0628\u0627\u0634\u0631 \u064a\u0646\u062a\u0647\u064a \u0628\u0640 .mt1"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-mimax-ai-ExtensionStoreActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 58
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionStoreActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "state"    # Landroid/os/Bundle;

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 21
    .local v0, "t":Lcom/mimax/ai/Theme;
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 22
    .local v1, "page":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionStoreActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionStoreActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionStoreActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionStoreActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 23
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v3, "title":Landroid/widget/TextView;
    const-string v4, "\u0645\u062a\u062c\u0631 \u0625\u0636\u0627\u0641\u0627\u062a Mi_Max"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    iget v4, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 24
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v4, "note":Landroid/widget/TextView;
    const-string v5, "\u0623\u062f\u062e\u0644 \u0631\u0627\u0628\u0637 HTTPS \u0645\u0628\u0627\u0634\u0631 \u0644\u0645\u0644\u0641 \u0625\u0636\u0627\u0641\u0629 .mt1. \u0633\u064a\u064f\u0646\u0632\u0651\u0644 \u0627\u0644\u0645\u0644\u0641 \u062b\u0645 \u064a\u0641\u062a\u062d \u0645\u062f\u064a\u0631 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a \u0644\u0641\u062d\u0635\u0647 \u0648\u062a\u062b\u0628\u064a\u062a\u0647. \u0644\u0627 \u062a\u062b\u0628\u0651\u062a \u0625\u0636\u0627\u0641\u0627\u062a \u0645\u0646 \u0645\u0635\u0627\u062f\u0631 \u0644\u0627 \u062a\u062b\u0642 \u0628\u0647\u0627."

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 25
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .local v5, "url":Landroid/widget/EditText;
    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v2, "https://example.com/extension.mt1"

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 26
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v2, "status":Landroid/widget/TextView;
    iget v6, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 27
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v6, "install":Landroid/widget/Button;
    const-string v7, "\u062a\u0646\u0632\u064a\u0644 \u0648\u0641\u062d\u0635 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 28
    new-instance v7, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v5, v2, v6}, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ExtensionStoreActivity;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v7, "back":Landroid/widget/Button;
    const-string v8, "\u0631\u062c\u0648\u0639"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0}, Lcom/mimax/ai/ExtensionStoreActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ExtensionStoreActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    invoke-virtual {p0, v1}, Lcom/mimax/ai/ExtensionStoreActivity;->setContentView(Landroid/view/View;)V

    .line 60
    return-void
.end method
