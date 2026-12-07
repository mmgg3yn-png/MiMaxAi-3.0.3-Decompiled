.class public Lcom/mimax/ai/TermuxResultReceiver;
.super Landroid/content/BroadcastReceiver;
.source "TermuxResultReceiver.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "queue"

.field private static final PREFS:Ljava/lang/String; = "mimax_termux_bridge_results"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 17
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v0, "queue"

    if-nez v2, :cond_0

    return-void

    .line 18
    :cond_0
    const-string v3, "mimax_session_id"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 19
    .local v3, "sessionId":Ljava/lang/String;
    if-nez v3, :cond_1

    return-void

    .line 21
    :cond_1
    const-string v4, "result"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    .line 22
    .local v4, "result":Landroid/os/Bundle;
    const-string v5, ""

    if-nez v4, :cond_2

    move-object v6, v5

    goto :goto_0

    :cond_2
    const-string v6, "stdout"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 23
    .local v6, "stdout":Ljava/lang/String;
    :goto_0
    if-nez v4, :cond_3

    move-object v7, v5

    goto :goto_1

    :cond_3
    const-string v7, "stderr"

    invoke-virtual {v4, v7, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 24
    .local v7, "stderr":Ljava/lang/String;
    :goto_1
    if-nez v4, :cond_4

    const-string v5, "\u0644\u0645 \u064a\u064f\u0631\u062c\u0639 Termux \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0646\u0641\u064a\u0630"

    goto :goto_2

    :cond_4
    const-string v8, "errmsg"

    invoke-virtual {v4, v8, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 25
    .local v5, "error":Ljava/lang/String;
    :goto_2
    const-string v8, "exitCode"

    const/4 v9, -0x1

    if-nez v4, :cond_5

    move v10, v9

    goto :goto_3

    :cond_5
    invoke-virtual {v4, v8, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 26
    .local v10, "exit":I
    :goto_3
    if-nez v4, :cond_6

    move v11, v9

    goto :goto_4

    :cond_6
    const-string v11, "err"

    invoke-virtual {v4, v11, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 28
    .local v11, "internalError":I
    :goto_4
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    .local v12, "output":Ljava/lang/StringBuilder;
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_7

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    :cond_7
    const/16 v13, 0xa

    if-eqz v7, :cond_9

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_9

    .line 31
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    if-lez v14, :cond_8

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 32
    :cond_8
    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    :cond_9
    if-eqz v5, :cond_b

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_b

    .line 35
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    if-lez v14, :cond_a

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 36
    :cond_a
    const-string v14, "Termux: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    :cond_b
    if-eqz v11, :cond_d

    if-eq v11, v9, :cond_d

    .line 39
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_c

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 40
    :cond_c
    const-string v9, "Termux internal error: "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    :cond_d
    :try_start_0
    const-string v9, "mimax_termux_bridge_results"

    const/4 v13, 0x0

    invoke-virtual {v1, v9, v13}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    .line 45
    .local v9, "prefs":Landroid/content/SharedPreferences;
    new-instance v13, Lorg/json/JSONArray;

    const-string v14, "[]"

    invoke-interface {v9, v0, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 46
    .local v13, "queue":Lorg/json/JSONArray;
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 47
    .local v14, "item":Lorg/json/JSONObject;
    const-string v15, "sessionId"

    invoke-virtual {v14, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    const-string v15, "output"

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    invoke-virtual {v14, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 50
    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 51
    :goto_5
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v8, 0x14

    if-le v2, v8, :cond_f

    .line 52
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 53
    .local v2, "trimmed":Lorg/json/JSONArray;
    const/4 v8, 0x1

    .local v8, "i":I
    :goto_6
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v8, v15, :cond_e

    invoke-virtual {v13, v8}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v2, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 54
    .end local v8    # "i":I
    :cond_e
    move-object v13, v2

    .line 55
    .end local v2    # "trimmed":Lorg/json/JSONArray;
    goto :goto_5

    .line 56
    :cond_f
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {v13}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v0, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    nop

    .end local v9    # "prefs":Landroid/content/SharedPreferences;
    .end local v13    # "queue":Lorg/json/JSONArray;
    .end local v14    # "item":Lorg/json/JSONObject;
    goto :goto_7

    :catch_0
    move-exception v0

    .line 59
    :goto_7
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.mimax.ai.TERMUX_COMMAND_RESULT"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 60
    .local v0, "update":Landroid/content/Intent;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 61
    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 62
    return-void
.end method
