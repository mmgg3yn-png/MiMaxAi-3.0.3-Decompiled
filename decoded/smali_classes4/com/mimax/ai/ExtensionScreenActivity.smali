.class public Lcom/mimax/ai/ExtensionScreenActivity;
.super Landroid/app/Activity;
.source "ExtensionScreenActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addComponent(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 7
    .param p1, "parent"    # Landroid/widget/LinearLayout;
    .param p2, "c"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    const-string v0, "type"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "type":Ljava/lang/String;
    const-string v1, ""

    const-string v2, "text"

    invoke-virtual {p2, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 45
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x1f4

    if-gt v3, v4, :cond_3

    .line 46
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 47
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v2, "t":Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "style"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "title"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/high16 v3, 0x41900000    # 18.0f

    goto :goto_0

    :cond_0
    const/high16 v3, 0x41600000    # 14.0f

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, -0xe8ded3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    .end local v2    # "t":Landroid/widget/TextView;
    goto :goto_1

    :cond_1
    const-string v2, "button"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 49
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v2, "b":Landroid/widget/Button;
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-direct {p0, v4}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    new-instance v3, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p2}, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ExtensionScreenActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    .end local v2    # "b":Landroid/widget/Button;
    nop

    .line 52
    :goto_1
    return-void

    .line 51
    :cond_2
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u0646\u0648\u0639 \u0639\u0646\u0635\u0631 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 45
    :cond_3
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u0646\u0635 \u0639\u0646\u0635\u0631 \u0637\u0648\u064a\u0644"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 20
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private runAction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 55
    :try_start_0
    const-string v0, "toast"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lcom/mimax/ai/ExtensionScreenActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 56
    :cond_0
    const-string v0, "openUrl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "https://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u064a\u0633\u0645\u062d \u0628\u0631\u0648\u0627\u0628\u0637 HTTPS \u0641\u0642\u0637"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScreenActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionScreenActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 57
    :cond_2
    const-string v0, "openTool"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 59
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_3
    goto :goto_0

    :sswitch_0
    const-string v0, "browser"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_1
    const-string v0, "agent"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "theme_studio"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_3
    const-string v0, "terminal"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-string v0, "backup"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_5
    const-string v0, "developer_studio"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_6
    const-string v0, "extensions"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x6

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 67
    const-string v0, "\u0627\u0644\u0623\u062f\u0627\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629"

    goto :goto_3

    .line 66
    :pswitch_0
    const-class v0, Lcom/mimax/ai/ExtensionActivity;

    .local v0, "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 65
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :pswitch_1
    const-class v0, Lcom/mimax/ai/BackupActivity;

    .restart local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 64
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :pswitch_2
    const-class v0, Lcom/mimax/ai/ThemeStudioActivity;

    .restart local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 63
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :pswitch_3
    const-class v0, Lcom/mimax/ai/DeveloperStudioActivity;

    .restart local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 62
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :pswitch_4
    const-class v0, Lcom/mimax/ai/AgentActivity;

    .restart local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 61
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :pswitch_5
    const-class v0, Lcom/mimax/ai/BrowserActivity;

    .restart local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 60
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :pswitch_6
    const-class v0, Lcom/mimax/ai/TerminalActivity;

    .line 69
    .restart local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/ExtensionScreenActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 67
    .end local v0    # "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_3
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScreenActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 71
    :cond_4
    const-string v0, "\u0625\u062c\u0631\u0627\u0621 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScreenActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    goto :goto_4

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0625\u062c\u0631\u0627\u0621: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionScreenActivity;->toast(Ljava/lang/String;)V

    .line 73
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_4
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6bd993ec -> :sswitch_6
        -0x5dbeb815 -> :sswitch_5
        -0x533f8a3e -> :sswitch_4
        -0x46686d84 -> :sswitch_3
        -0x1c5e32f4 -> :sswitch_2
        0x5874305 -> :sswitch_1
        0x8ff2b28 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 21
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$addComponent$1$com-mimax-ai-ExtensionScreenActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 2
    .param p1, "c"    # Lorg/json/JSONObject;
    .param p2, "v"    # Landroid/view/View;

    .line 50
    const-string v0, "action"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "value"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/mimax/ai/ExtensionScreenActivity;->runAction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-mimax-ai-ExtensionScreenActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 38
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 14
    .param p1, "b"    # Landroid/os/Bundle;

    .line 23
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 24
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "extension_id"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 25
    .local v0, "id":Ljava/lang/String;
    new-instance v1, Lcom/mimax/ai/ExtensionEngine;

    invoke-direct {v1, p0}, Lcom/mimax/ai/ExtensionEngine;-><init>(Landroid/content/Context;)V

    const-string v2, ""

    if-nez v0, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    invoke-virtual {v1, v3}, Lcom/mimax/ai/ExtensionEngine;->find(Ljava/lang/String;)Lcom/mimax/ai/ExtensionEngine$Item;

    move-result-object v1

    .line 26
    .local v1, "item":Lcom/mimax/ai/ExtensionEngine$Item;
    if-eqz v1, :cond_6

    iget-boolean v3, v1, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    if-eqz v3, :cond_6

    iget-object v3, v1, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v4, "type"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ui"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 28
    :cond_1
    :try_start_0
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    const-string v4, "app/screen.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v2, "f":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x40000

    cmp-long v3, v3, v5

    if-gtz v3, :cond_5

    .line 29
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v3, v3

    new-array v3, v3, [B

    .local v3, "bytes":[B
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v4, "in":Ljava/io/FileInputStream;
    const/4 v5, 0x0

    .local v5, "p":I
    :goto_1
    :try_start_1
    array-length v6, v3

    if-ge v5, v6, :cond_2

    array-length v6, v3

    sub-int/2addr v6, v5

    invoke-virtual {v4, v3, v5, v6}, Ljava/io/FileInputStream;->read([BII)I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_2

    add-int/2addr v5, v7

    goto :goto_1

    .end local v5    # "p":I
    .end local v7    # "n":I
    :cond_2
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 30
    .end local v4    # "in":Ljava/io/FileInputStream;
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .local v4, "spec":Lorg/json/JSONObject;
    const-string v5, "components"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 31
    .local v5, "components":Lorg/json/JSONArray;
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/16 v7, 0x28

    if-gt v6, v7, :cond_4

    .line 32
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const v7, -0xe8ded3

    invoke-virtual {v6, v7}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 33
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v6, "root":Landroid/widget/LinearLayout;
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0xe

    invoke-direct {p0, v9}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v10

    const/16 v11, 0xa

    invoke-direct {p0, v11}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v9}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v11}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v13

    invoke-virtual {v6, v10, v12, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v9, -0xd0b09

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 34
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v9, "title":Landroid/widget/TextView;
    const-string v10, "title"

    iget-object v12, v1, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    invoke-virtual {v4, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41a80000    # 21.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v7, 0x0

    invoke-virtual {v9, v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .local v7, "sc":Landroid/widget/ScrollView;
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v10, "body":Landroid/widget/LinearLayout;
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {p0, v11}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v11}, Lcom/mimax/ai/ExtensionScreenActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v10, v12, v8, v12, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v7, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 36
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v8, v11, :cond_3

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-direct {p0, v10, v11}, Lcom/mimax/ai/ExtensionScreenActivity;->addComponent(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 37
    .end local v8    # "i":I
    :cond_3
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v8, v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v8, "close":Landroid/widget/Button;
    const-string v11, "\u0625\u063a\u0644\u0627\u0642"

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v11, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionScreenActivity;)V

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 39
    invoke-virtual {p0, v6}, Lcom/mimax/ai/ExtensionScreenActivity;->setContentView(Landroid/view/View;)V

    .line 40
    invoke-static {p0, v6}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 41
    .end local v2    # "f":Ljava/io/File;
    .end local v3    # "bytes":[B
    .end local v4    # "spec":Lorg/json/JSONObject;
    .end local v5    # "components":Lorg/json/JSONArray;
    .end local v6    # "root":Landroid/widget/LinearLayout;
    .end local v7    # "sc":Landroid/widget/ScrollView;
    .end local v8    # "close":Landroid/widget/Button;
    .end local v9    # "title":Landroid/widget/TextView;
    .end local v10    # "body":Landroid/widget/LinearLayout;
    goto :goto_4

    .line 31
    .restart local v2    # "f":Ljava/io/File;
    .restart local v3    # "bytes":[B
    .restart local v4    # "spec":Lorg/json/JSONObject;
    .restart local v5    # "components":Lorg/json/JSONArray;
    :cond_4
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "\u0639\u062f\u062f \u0627\u0644\u0639\u0646\u0627\u0635\u0631 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .end local p1    # "b":Landroid/os/Bundle;
    throw v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 29
    .end local v5    # "components":Lorg/json/JSONArray;
    .restart local v0    # "id":Ljava/lang/String;
    .restart local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .local v4, "in":Ljava/io/FileInputStream;
    .restart local p1    # "b":Landroid/os/Bundle;
    :catchall_0
    move-exception v5

    :try_start_3
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v6

    :try_start_4
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .end local p1    # "b":Landroid/os/Bundle;
    :goto_3
    throw v5

    .line 28
    .end local v3    # "bytes":[B
    .end local v4    # "in":Ljava/io/FileInputStream;
    .restart local v0    # "id":Ljava/lang/String;
    .restart local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .restart local p1    # "b":Landroid/os/Bundle;
    :cond_5
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0645\u0644\u0641 \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .end local p1    # "b":Landroid/os/Bundle;
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 41
    .end local v2    # "f":Ljava/io/File;
    .restart local v0    # "id":Ljava/lang/String;
    .restart local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .restart local p1    # "b":Landroid/os/Bundle;
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0625\u0636\u0627\u0641\u0629: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionScreenActivity;->toast(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->finish()V

    .line 42
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_4
    return-void

    .line 26
    :cond_6
    :goto_5
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScreenActivity;->finish()V

    return-void
.end method
