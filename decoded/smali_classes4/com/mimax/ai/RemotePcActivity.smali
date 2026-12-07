.class public Lcom/mimax/ai/RemotePcActivity;
.super Landroid/app/Activity;
.source "RemotePcActivity.java"


# instance fields
.field private command:Landroid/widget/EditText;

.field private confirm:Landroid/widget/EditText;

.field private container:Landroid/widget/LinearLayout;

.field private host:Landroid/widget/EditText;

.field private output:Landroid/widget/TextView;

.field private token:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 26
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/RemotePcActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 4
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 87
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 88
    .local v0, "e":Landroid/widget/EditText;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 89
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 91
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 92
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v1}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 93
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 94
    .local v1, "p":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 95
    iget-object v2, p0, Lcom/mimax/ai/RemotePcActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    return-object v0
.end method

.method private request(Z)V
    .locals 13
    .param p1, "execute"    # Z

    .line 101
    iget-object v0, p0, Lcom/mimax/ai/RemotePcActivity;->host:Landroid/widget/EditText;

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

    .line 102
    .local v0, "base":Ljava/lang/String;
    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity;->token:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 103
    .local v1, "key":Ljava/lang/String;
    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 104
    :cond_1
    const-string v2, "\u0623\u062f\u062e\u0644 \u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u0648\u0631\u0645\u0632 \u0627\u0644\u0627\u062a\u0635\u0627\u0644."

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->toast(Ljava/lang/String;)V

    .line 105
    return-void

    .line 107
    :cond_2
    iget-object v2, p0, Lcom/mimax/ai/RemotePcActivity;->command:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 108
    .local v2, "cmd":Ljava/lang/String;
    iget-object v3, p0, Lcom/mimax/ai/RemotePcActivity;->confirm:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 109
    .local v10, "conf":Ljava/lang/String;
    if-eqz p1, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fastboot flash"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "FLASH"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 110
    const-string v3, "\u0644\u0644\u062a\u0641\u0644\u064a\u0634 \u064a\u0644\u0632\u0645 \u0643\u062a\u0627\u0628\u0629 FLASH \u0641\u064a \u062e\u0627\u0646\u0629 \u0627\u0644\u062a\u0623\u0643\u064a\u062f."

    invoke-direct {p0, v3}, Lcom/mimax/ai/RemotePcActivity;->toast(Ljava/lang/String;)V

    .line 111
    return-void

    .line 113
    :cond_3
    iget-object v3, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    const-string v4, "\u062c\u0627\u0631\u064d \u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0623\u0645\u0631..."

    goto :goto_0

    :cond_4
    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644..."

    :goto_0
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    new-instance v11, Ljava/lang/Thread;

    new-instance v12, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;

    move-object v3, v12

    move-object v4, p0

    move-object v5, v0

    move v6, p1

    move-object v7, v1

    move-object v8, v2

    move-object v9, v10

    invoke-direct/range {v3 .. v9}, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/RemotePcActivity;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v11, v12}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 153
    invoke-virtual {v11}, Ljava/lang/Thread;->start()V

    .line 154
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 156
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-mimax-ai-RemotePcActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 55
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mimax/ai/RemotePcActivity;->request(Z)V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-RemotePcActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 64
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mimax/ai/RemotePcActivity;->request(Z)V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-RemotePcActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 81
    invoke-virtual {p0}, Lcom/mimax/ai/RemotePcActivity;->finish()V

    return-void
.end method

.method synthetic lambda$request$3$com-mimax-ai-RemotePcActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "show"    # Ljava/lang/String;

    .line 148
    iget-object v0, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$request$4$com-mimax-ai-RemotePcActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 151
    iget-object v0, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$request$5$com-mimax-ai-RemotePcActivity(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 17
    .param p1, "base"    # Ljava/lang/String;
    .param p2, "execute"    # Z
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "cmd"    # Ljava/lang/String;
    .param p5, "conf"    # Ljava/lang/String;

    .line 115
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 117
    .local v2, "c":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v0, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v4, p1

    :try_start_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_0

    const-string v5, "/run"

    goto :goto_0

    :cond_0
    const-string v5, "/status"

    :goto_0
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 118
    .local v0, "u":Ljava/net/URL;
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    move-object v2, v3

    .line 119
    const/16 v3, 0x2710

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 120
    if-eqz p2, :cond_1

    const v3, 0x1fbd0

    goto :goto_1

    :cond_1
    const/16 v3, 0x3a98

    :goto_1
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 121
    const-string v3, "X-MiMax-Token"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v5, p3

    :try_start_2
    invoke-virtual {v2, v3, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    const-string v3, "Accept"

    const-string v6, "application/json"

    invoke-virtual {v2, v3, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 123
    const-string v3, "UTF-8"

    if-eqz p2, :cond_2

    .line 124
    :try_start_3
    const-string v6, "POST"

    invoke-virtual {v2, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 125
    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 126
    const-string v6, "Content-Type"

    const-string v7, "application/json; charset=utf-8"

    invoke-virtual {v2, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 128
    .local v6, "body":Lorg/json/JSONObject;
    const-string v7, "command"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v8, p4

    :try_start_4
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 129
    const-string v7, "confirm"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v9, p5

    :try_start_5
    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    .line 131
    .local v7, "os":Ljava/io/OutputStream;
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/io/OutputStream;->write([B)V

    .line 132
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    goto :goto_2

    .line 152
    .end local v0    # "u":Ljava/net/URL;
    .end local v6    # "body":Lorg/json/JSONObject;
    .end local v7    # "os":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    goto/16 :goto_a

    .line 149
    :catch_0
    move-exception v0

    goto/16 :goto_d

    .line 123
    .restart local v0    # "u":Ljava/net/URL;
    :cond_2
    move-object/from16 v8, p4

    move-object/from16 v9, p5

    .line 134
    :goto_2
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 135
    .local v6, "status":I
    const/16 v7, 0x190

    if-ge v6, v7, :cond_3

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v7

    .line 136
    .local v7, "in":Ljava/io/InputStream;
    :goto_3
    new-instance v10, Ljava/io/BufferedReader;

    new-instance v11, Ljava/io/InputStreamReader;

    invoke-direct {v11, v7, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v10, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v3, v10

    .line 137
    .local v3, "reader":Ljava/io/BufferedReader;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    .local v10, "data":Ljava/lang/StringBuilder;
    :goto_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v11

    move-object v12, v11

    .local v12, "line":Ljava/lang/String;
    if-eqz v11, :cond_4

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 139
    :cond_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 140
    new-instance v11, Lorg/json/JSONObject;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 142
    .local v11, "result":Lorg/json/JSONObject;
    if-eqz p2, :cond_5

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "output"

    const-string v15, "error"

    move-object/from16 v16, v0

    .end local v0    # "u":Ljava/net/URL;
    .local v16, "u":Ljava/net/URL;
    const-string v0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u062e\u0631\u062c\u0627\u062a"

    invoke-virtual {v11, v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "\n\nHTTP "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, " \u2014 exit "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "exit_code"

    .line 143
    const/4 v14, -0x1

    invoke-virtual {v11, v13, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "text":Ljava/lang/String;
    goto :goto_6

    .line 144
    .end local v16    # "u":Ljava/net/URL;
    .local v0, "u":Ljava/net/URL;
    :cond_5
    move-object/from16 v16, v0

    .end local v0    # "u":Ljava/net/URL;
    .restart local v16    # "u":Ljava/net/URL;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u0627\u0644\u0627\u062a\u0635\u0627\u0644: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "ok"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_6

    const-string v13, "\u0646\u0627\u062c\u062d"

    goto :goto_5

    :cond_6
    const-string v13, "\u0641\u0634\u0644"

    :goto_5
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "\nADB: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "adb"

    .line 145
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "\nFastboot: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "fastboot"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "\nWorkspace: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "workspace"

    .line 146
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "\nHTTP "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 147
    .local v0, "text":Ljava/lang/String;
    :goto_6
    move-object v13, v0

    .line 148
    .local v13, "show":Ljava/lang/String;
    new-instance v14, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda0;

    invoke-direct {v14, v1, v13}, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/RemotePcActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v14}, Lcom/mimax/ai/RemotePcActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 152
    .end local v0    # "text":Ljava/lang/String;
    .end local v3    # "reader":Ljava/io/BufferedReader;
    .end local v6    # "status":I
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v10    # "data":Ljava/lang/StringBuilder;
    .end local v11    # "result":Lorg/json/JSONObject;
    .end local v12    # "line":Ljava/lang/String;
    .end local v13    # "show":Ljava/lang/String;
    .end local v16    # "u":Ljava/net/URL;
    if-eqz v2, :cond_8

    :goto_7
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_10

    .line 149
    :catch_1
    move-exception v0

    goto :goto_e

    .line 152
    :catchall_1
    move-exception v0

    goto :goto_9

    .line 149
    :catch_2
    move-exception v0

    goto :goto_c

    .line 152
    :catchall_2
    move-exception v0

    goto :goto_8

    .line 149
    :catch_3
    move-exception v0

    goto :goto_b

    .line 152
    :catchall_3
    move-exception v0

    move-object/from16 v4, p1

    :goto_8
    move-object/from16 v5, p3

    :goto_9
    move-object/from16 v8, p4

    :goto_a
    move-object/from16 v9, p5

    goto :goto_11

    .line 149
    :catch_4
    move-exception v0

    move-object/from16 v4, p1

    :goto_b
    move-object/from16 v5, p3

    :goto_c
    move-object/from16 v8, p4

    :goto_d
    move-object/from16 v9, p5

    .line 150
    .local v0, "e":Ljava/lang/Exception;
    :goto_e
    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0644\u0627\u062a\u0635\u0627\u0644: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_7

    const-string v6, "\u062e\u0637\u0623 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    goto :goto_f

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    :goto_f
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 151
    .local v3, "msg":Ljava/lang/String;
    new-instance v6, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6, v1, v3}, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/RemotePcActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Lcom/mimax/ai/RemotePcActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 152
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v3    # "msg":Ljava/lang/String;
    if-eqz v2, :cond_8

    goto :goto_7

    .line 153
    :cond_8
    :goto_10
    return-void

    .line 152
    :catchall_4
    move-exception v0

    :goto_11
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    throw v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 13
    .param p1, "state"    # Landroid/os/Bundle;

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    invoke-virtual {p0}, Lcom/mimax/ai/RemotePcActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xe8ded3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 31
    invoke-virtual {p0}, Lcom/mimax/ai/RemotePcActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 32
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 33
    .local v0, "root":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 34
    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 35
    const v3, -0xb0908

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 36
    iput-object v0, p0, Lcom/mimax/ai/RemotePcActivity;->container:Landroid/widget/LinearLayout;

    .line 38
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 39
    .local v3, "title":Landroid/widget/TextView;
    const-string v4, "\u0627\u062a\u0635\u0627\u0644 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u2014 ADB / Fastboot"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    const/high16 v4, 0x41980000    # 19.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 42
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-direct {p0, v5}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 44
    .local v4, "note":Landroid/widget/TextView;
    const-string v6, "\u0634\u063a\u0651\u0644 pc-agent/mimax_pc_agent.py \u0639\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u0623\u0648\u0644\u0627\u064b. \u0627\u0644\u0647\u0627\u062a\u0641 \u0648\u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u064a\u062c\u0628 \u0623\u0646 \u064a\u0643\u0648\u0646\u0627 \u0639\u0644\u0649 \u0646\u0641\u0633 \u0634\u0628\u0643\u0629 Wi\u2011Fi. \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0645\u062d\u0644\u064a \u0628\u0631\u0645\u0632 \u0639\u0634\u0648\u0627\u0626\u064a."

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    const v6, -0xad9e8e

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 47
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    const-string v8, "\u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631"

    const-string v9, "http://192.168.1.100:8765"

    invoke-direct {p0, v8, v9}, Lcom/mimax/ai/RemotePcActivity;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    iput-object v8, p0, Lcom/mimax/ai/RemotePcActivity;->host:Landroid/widget/EditText;

    .line 50
    const-string v8, "\u0631\u0645\u0632 \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    const-string v9, ""

    invoke-direct {p0, v8, v9}, Lcom/mimax/ai/RemotePcActivity;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    iput-object v8, p0, Lcom/mimax/ai/RemotePcActivity;->token:Landroid/widget/EditText;

    .line 51
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 52
    .local v8, "connect":Landroid/widget/Button;
    const-string v10, "\u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 53
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 54
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x2c

    invoke-direct {p0, v12}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v12

    invoke-direct {v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    new-instance v11, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda3;

    invoke-direct {v11, p0}, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/RemotePcActivity;)V

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    const-string v11, "\u0623\u0645\u0631 ADB / Fastboot"

    const-string v12, "adb devices"

    invoke-direct {p0, v11, v12}, Lcom/mimax/ai/RemotePcActivity;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v11

    iput-object v11, p0, Lcom/mimax/ai/RemotePcActivity;->command:Landroid/widget/EditText;

    .line 58
    const-string v11, "\u062a\u0623\u0643\u064a\u062f \u0625\u0636\u0627\u0641\u064a \u0644\u0644\u062a\u0641\u0644\u064a\u0634 \u0641\u0642\u0637"

    invoke-direct {p0, v11, v9}, Lcom/mimax/ai/RemotePcActivity;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v9

    iput-object v9, p0, Lcom/mimax/ai/RemotePcActivity;->confirm:Landroid/widget/EditText;

    .line 59
    iget-object v9, p0, Lcom/mimax/ai/RemotePcActivity;->confirm:Landroid/widget/EditText;

    const-string v11, "\u0627\u062a\u0631\u0643\u0647 \u0641\u0627\u0631\u063a\u0627\u064b \u0625\u0644\u0627 \u0625\u0630\u0627 \u0643\u0646\u062a \u0645\u062a\u0623\u0643\u062f\u0627\u064b \u2014 \u0627\u0643\u062a\u0628 FLASH"

    invoke-virtual {v9, v11}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 60
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 61
    .local v9, "run":Landroid/widget/Button;
    const-string v11, "\u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0623\u0645\u0631 \u0639\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631"

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {v9, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 63
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v5

    invoke-direct {v11, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v5, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0}, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/RemotePcActivity;)V

    invoke-virtual {v9, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 67
    .local v5, "sc":Landroid/widget/ScrollView;
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v11, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    .line 68
    iget-object v11, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    const-string v12, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0639\u062f."

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v11, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 72
    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v2}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v6, v11, v12, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 73
    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 74
    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity;->output:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 75
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 78
    .local v1, "back":Landroid/widget/Button;
    const-string v2, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 Mi_Max Ai"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 79
    invoke-virtual {v1, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 80
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2a

    invoke-direct {p0, v6}, Lcom/mimax/ai/RemotePcActivity;->dp(I)I

    move-result v6

    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v2, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/RemotePcActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    invoke-virtual {p0, v0}, Lcom/mimax/ai/RemotePcActivity;->setContentView(Landroid/view/View;)V

    .line 83
    invoke-static {p0, v0}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 84
    return-void
.end method
