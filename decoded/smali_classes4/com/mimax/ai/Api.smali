.class public Lcom/mimax/ai/Api;
.super Ljava/lang/Object;
.source "Api.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/Api$Delta;,
        Lcom/mimax/ai/Api$Item;,
        Lcom/mimax/ai/Api$Video;
    }
.end annotation


# static fields
.field static final BASE:Ljava/lang/String; = "https://openrouter.ai/api/v1"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static abs(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "u"    # Ljava/lang/String;

    .line 150
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 151
    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.tikwm.com"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    return-object v0

    .line 150
    :cond_2
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method static add(Lcom/mimax/ai/Api$Video;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "v"    # Lcom/mimax/ai/Api$Video;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/lang/String;

    .line 155
    if-nez p2, :cond_0

    return-void

    .line 156
    :cond_0
    new-instance v0, Lcom/mimax/ai/Api$Item;

    invoke-direct {v0}, Lcom/mimax/ai/Api$Item;-><init>()V

    .line 157
    .local v0, "i":Lcom/mimax/ai/Api$Item;
    iput-object p1, v0, Lcom/mimax/ai/Api$Item;->label:Ljava/lang/String;

    iput-object p2, v0, Lcom/mimax/ai/Api$Item;->url:Ljava/lang/String;

    iput-object p3, v0, Lcom/mimax/ai/Api$Item;->file:Ljava/lang/String;

    .line 158
    iget-object v1, p0, Lcom/mimax/ai/Api$Video;->items:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    return-void
.end method

.method public static chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    .locals 22
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "model"    # Ljava/lang/String;
    .param p2, "msgs"    # Lorg/json/JSONArray;
    .param p3, "temp"    # D
    .param p5, "stream"    # Z
    .param p6, "cb"    # Lcom/mimax/ai/Api$Delta;
    .param p7, "cancel"    # [Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    move/from16 v1, p5

    move-object/from16 v2, p6

    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/mimax/ai/FreeLlmRouter;->endpoint()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 78
    .local v3, "c":Ljava/net/HttpURLConnection;
    const-string v0, "POST"

    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 79
    const/16 v0, 0x4e20

    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 80
    const v0, 0x1d4c0

    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 81
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 82
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bearer "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v5, p0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "Authorization"

    invoke-virtual {v3, v6, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v4, "Content-Type"

    const-string v6, "application/json"

    invoke-virtual {v3, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string v4, "X-Title"

    const-string v6, "Mi_Max Ai"

    invoke-virtual {v3, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 86
    .local v4, "body":Lorg/json/JSONObject;
    const-string v6, "model"

    move-object/from16 v7, p1

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 87
    const-string v6, "messages"

    move-object/from16 v8, p2

    invoke-virtual {v4, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 88
    const-string v6, "temperature"

    move-wide/from16 v9, p3

    invoke-virtual {v4, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 89
    const-string v6, "stream"

    invoke-virtual {v4, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 90
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    .line 91
    .local v6, "os":Ljava/io/OutputStream;
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "UTF-8"

    invoke-virtual {v11, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/io/OutputStream;->write([B)V

    .line 92
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 93
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    .line 94
    .local v11, "st":I
    const/16 v13, 0xc8

    if-ne v11, v13, :cond_e

    .line 99
    const-string v13, "choices"

    const-string v14, "error"

    const-string v15, "message"

    move-object/from16 v16, v4

    .end local v4    # "body":Lorg/json/JSONObject;
    .local v16, "body":Lorg/json/JSONObject;
    const-string v4, "content"

    const/4 v5, 0x0

    if-nez v1, :cond_2

    .line 100
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    invoke-static {v12}, Lcom/mimax/ai/Api;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 101
    .local v0, "j":Lorg/json/JSONObject;
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 102
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 103
    .local v12, "er":Lorg/json/JSONObject;
    if-nez v12, :cond_1

    .line 104
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v13, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 105
    .local v5, "msg":Lorg/json/JSONObject;
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_0

    const-string v4, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    return-object v4

    .line 103
    .end local v5    # "msg":Lorg/json/JSONObject;
    :cond_1
    new-instance v4, Ljava/lang/Exception;

    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v5, v13}, Lcom/mimax/ai/Api;->friendly(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 107
    .end local v0    # "j":Lorg/json/JSONObject;
    .end local v12    # "er":Lorg/json/JSONObject;
    :cond_2
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v5, v1, v12}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v1, v0

    .line 108
    .local v1, "r":Ljava/io/BufferedReader;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v5, v0

    .line 111
    .local v5, "full":Ljava/lang/StringBuilder;
    :goto_1
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v12, v0

    .local v12, "line":Ljava/lang/String;
    if-eqz v0, :cond_d

    .line 112
    if-eqz p7, :cond_3

    const/16 v17, 0x0

    :try_start_1
    aget-boolean v0, p7, v17
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_3

    move-object/from16 v19, v6

    goto/16 :goto_3

    .line 131
    .end local v12    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v4, v0

    move-object/from16 v19, v6

    goto/16 :goto_5

    .line 113
    .restart local v12    # "line":Ljava/lang/String;
    :cond_3
    :try_start_2
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 114
    const-string v0, "data:"

    invoke-virtual {v12, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 115
    :cond_4
    const/4 v0, 0x5

    invoke-virtual {v12, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v0

    .line 116
    .local v18, "d":Ljava/lang/String;
    const-string v0, "[DONE]"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v19, v6

    move-object/from16 v6, v18

    .end local v18    # "d":Ljava/lang/String;
    .local v6, "d":Ljava/lang/String;
    .local v19, "os":Ljava/io/OutputStream;
    :try_start_3
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_5

    goto/16 :goto_3

    .line 118
    :cond_5
    :try_start_4
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 119
    .restart local v0    # "j":Lorg/json/JSONObject;
    :try_start_5
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v18

    move-object/from16 v20, v18

    .line 120
    .local v20, "er":Lorg/json/JSONObject;
    move-object/from16 v18, v6

    move-object/from16 v6, v20

    .end local v20    # "er":Lorg/json/JSONObject;
    .local v6, "er":Lorg/json/JSONObject;
    .restart local v18    # "d":Ljava/lang/String;
    if-nez v6, :cond_c

    .line 121
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v20

    move-object/from16 v21, v20

    .line 122
    .local v21, "ch":Lorg/json/JSONArray;
    move-object/from16 v20, v0

    move-object/from16 v0, v21

    .end local v21    # "ch":Lorg/json/JSONArray;
    .local v0, "ch":Lorg/json/JSONArray;
    .local v20, "j":Lorg/json/JSONObject;
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v21

    if-nez v21, :cond_6

    move-object/from16 v6, v19

    goto :goto_1

    .line 123
    :cond_6
    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v7, "delta"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 124
    .local v7, "delta":Lorg/json/JSONObject;
    if-eqz v7, :cond_a

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v6, v19

    goto :goto_1

    .line 125
    :cond_7
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 126
    .local v8, "t":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-eqz v21, :cond_8

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v6, v19

    goto/16 :goto_1

    .line 127
    :cond_8
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    if-eqz v2, :cond_9

    move-object/from16 v21, v0

    .end local v0    # "ch":Lorg/json/JSONArray;
    .restart local v21    # "ch":Lorg/json/JSONArray;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/mimax/ai/Api$Delta;->on(Ljava/lang/String;)V

    goto :goto_2

    .end local v21    # "ch":Lorg/json/JSONArray;
    .restart local v0    # "ch":Lorg/json/JSONArray;
    :cond_9
    move-object/from16 v21, v0

    .line 129
    .end local v0    # "ch":Lorg/json/JSONArray;
    .end local v6    # "er":Lorg/json/JSONObject;
    .end local v7    # "delta":Lorg/json/JSONObject;
    .end local v8    # "t":Ljava/lang/String;
    .end local v18    # "d":Ljava/lang/String;
    .end local v20    # "j":Lorg/json/JSONObject;
    :goto_2
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v6, v19

    goto/16 :goto_1

    .line 124
    .restart local v0    # "ch":Lorg/json/JSONArray;
    .restart local v6    # "er":Lorg/json/JSONObject;
    .restart local v7    # "delta":Lorg/json/JSONObject;
    .restart local v18    # "d":Ljava/lang/String;
    .restart local v20    # "j":Lorg/json/JSONObject;
    :cond_a
    move-object/from16 v21, v0

    .end local v0    # "ch":Lorg/json/JSONArray;
    .restart local v21    # "ch":Lorg/json/JSONArray;
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v6, v19

    goto/16 :goto_1

    .line 122
    .end local v7    # "delta":Lorg/json/JSONObject;
    .end local v21    # "ch":Lorg/json/JSONArray;
    .restart local v0    # "ch":Lorg/json/JSONArray;
    :cond_b
    move-object/from16 v21, v0

    .end local v0    # "ch":Lorg/json/JSONArray;
    .restart local v21    # "ch":Lorg/json/JSONArray;
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v6, v19

    goto/16 :goto_1

    .line 120
    .end local v20    # "j":Lorg/json/JSONObject;
    .end local v21    # "ch":Lorg/json/JSONArray;
    .local v0, "j":Lorg/json/JSONObject;
    :cond_c
    move-object/from16 v20, v0

    .end local v0    # "j":Lorg/json/JSONObject;
    .restart local v20    # "j":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/Exception;

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    invoke-static {v7, v4}, Lcom/mimax/ai/Api;->friendly(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Ljava/io/BufferedReader;
    .end local v3    # "c":Ljava/net/HttpURLConnection;
    .end local v5    # "full":Ljava/lang/StringBuilder;
    .end local v11    # "st":I
    .end local v16    # "body":Lorg/json/JSONObject;
    .end local v19    # "os":Ljava/io/OutputStream;
    .end local p0    # "key":Ljava/lang/String;
    .end local p1    # "model":Ljava/lang/String;
    .end local p2    # "msgs":Lorg/json/JSONArray;
    .end local p3    # "temp":D
    .end local p5    # "stream":Z
    .end local p6    # "cb":Lcom/mimax/ai/Api$Delta;
    .end local p7    # "cancel":[Z
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 118
    .end local v18    # "d":Ljava/lang/String;
    .end local v20    # "j":Lorg/json/JSONObject;
    .restart local v1    # "r":Ljava/io/BufferedReader;
    .restart local v3    # "c":Ljava/net/HttpURLConnection;
    .restart local v5    # "full":Ljava/lang/StringBuilder;
    .local v6, "d":Ljava/lang/String;
    .restart local v11    # "st":I
    .restart local v16    # "body":Lorg/json/JSONObject;
    .restart local v19    # "os":Ljava/io/OutputStream;
    .restart local p0    # "key":Ljava/lang/String;
    .restart local p1    # "model":Ljava/lang/String;
    .restart local p2    # "msgs":Lorg/json/JSONArray;
    .restart local p3    # "temp":D
    .restart local p5    # "stream":Z
    .restart local p6    # "cb":Lcom/mimax/ai/Api$Delta;
    .restart local p7    # "cancel":[Z
    :catch_0
    move-exception v0

    move-object/from16 v18, v6

    const/4 v7, 0x0

    .end local v6    # "d":Ljava/lang/String;
    .restart local v18    # "d":Ljava/lang/String;
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v6, v19

    .local v0, "e":Ljava/lang/Exception;
    goto/16 :goto_1

    .line 131
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v12    # "line":Ljava/lang/String;
    .end local v18    # "d":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v4, v0

    goto :goto_5

    .line 111
    .end local v19    # "os":Ljava/io/OutputStream;
    .local v6, "os":Ljava/io/OutputStream;
    .restart local v12    # "line":Ljava/lang/String;
    :cond_d
    move-object/from16 v19, v6

    .line 131
    .end local v6    # "os":Ljava/io/OutputStream;
    .restart local v19    # "os":Ljava/io/OutputStream;
    :goto_3
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 132
    :goto_4
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 133
    nop

    .line 134
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 131
    .end local v12    # "line":Ljava/lang/String;
    .end local v19    # "os":Ljava/io/OutputStream;
    .restart local v6    # "os":Ljava/io/OutputStream;
    :catchall_2
    move-exception v0

    move-object/from16 v19, v6

    move-object v4, v0

    .end local v6    # "os":Ljava/io/OutputStream;
    .restart local v19    # "os":Ljava/io/OutputStream;
    :goto_5
    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_6

    :catch_2
    move-exception v0

    .line 132
    :goto_6
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 133
    throw v4

    .line 95
    .end local v1    # "r":Ljava/io/BufferedReader;
    .end local v5    # "full":Ljava/lang/StringBuilder;
    .end local v16    # "body":Lorg/json/JSONObject;
    .end local v19    # "os":Ljava/io/OutputStream;
    .restart local v4    # "body":Lorg/json/JSONObject;
    .restart local v6    # "os":Ljava/io/OutputStream;
    :cond_e
    invoke-static {v3, v11, v0}, Lcom/mimax/ai/Api;->errMsg(Ljava/net/HttpURLConnection;IZ)Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "m":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 97
    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static errMsg(Ljava/net/HttpURLConnection;IZ)Ljava/lang/String;
    .locals 6
    .param p0, "c"    # Ljava/net/HttpURLConnection;
    .param p1, "st"    # I
    .param p2, "openRouter"    # Z

    .line 47
    const-string v0, ")"

    const-string v1, "\u0641\u0634\u0644 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 (HTTP "

    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/mimax/ai/Api;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    .line 48
    .local v2, "b":Ljava/lang/String;
    if-nez p2, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 49
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 50
    .local v3, "j":Lorg/json/JSONObject;
    const-string v4, "error"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 51
    .local v4, "e":Lorg/json/JSONObject;
    if-eqz v4, :cond_1

    const-string v5, "message"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_1
    move-object v5, v2

    :goto_0
    invoke-static {p1, v5}, Lcom/mimax/ai/Api;->friendly(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 52
    .end local v2    # "b":Ljava/lang/String;
    .end local v3    # "j":Lorg/json/JSONObject;
    .end local v4    # "e":Lorg/json/JSONObject;
    :catch_0
    move-exception v2

    .line 53
    .local v2, "e":Ljava/lang/Exception;
    if-eqz p2, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimax/ai/Api;->friendly(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method static friendly(ILjava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "st"    # I
    .param p1, "m"    # Ljava/lang/String;

    .line 29
    const/16 v0, 0x191

    if-ne p0, v0, :cond_0

    const-string v0, "\u0645\u0641\u062a\u0627\u062d API \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0623\u0648 \u0645\u0646\u062a\u0647\u064a. \u0623\u062f\u062e\u0644 \u0645\u0641\u062a\u0627\u062d\u0627\u064b \u062c\u062f\u064a\u062f\u0627\u064b \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a."

    return-object v0

    .line 30
    :cond_0
    const/16 v0, 0x192

    if-ne p0, v0, :cond_1

    const-string v0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u062d\u0633\u0627\u0628 OpenRouter. \u0627\u0634\u062d\u0646 \u0627\u0644\u0631\u0635\u064a\u062f \u0623\u0648 \u0627\u062e\u062a\u0631 \u0646\u0645\u0648\u0630\u062c\u0627\u064b \u0645\u062c\u0627\u0646\u064a\u0627\u064b."

    return-object v0

    .line 31
    :cond_1
    const/16 v0, 0x194

    if-ne p0, v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f \u0623\u0648 \u0644\u0627 \u064a\u062f\u0639\u0645 \u0647\u0630\u0627 \u0627\u0644\u0646\u0648\u0639 \u0645\u0646 \u0627\u0644\u0625\u062f\u062e\u0627\u0644. \u0627\u062e\u062a\u0631 \u0646\u0645\u0648\u0630\u062c\u0627\u064b \u0622\u062e\u0631. ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 32
    :cond_2
    const/16 v0, 0x1ad

    if-ne p0, v0, :cond_3

    const-string v0, "\u0639\u062f\u062f \u0627\u0644\u0637\u0644\u0628\u0627\u062a \u0643\u0628\u064a\u0631. \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u0627\u064b \u062b\u0645 \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629."

    return-object v0

    .line 33
    :cond_3
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    move-object v0, p1

    goto :goto_1

    :cond_5
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method static get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "auth"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 59
    .local v0, "c":Ljava/net/HttpURLConnection;
    const/16 v1, 0x4e20

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 60
    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 61
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    if-eqz p1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bearer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Authorization"

    invoke-virtual {v0, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 64
    .local v1, "st":I
    const/16 v2, 0xc8

    if-eq v1, v2, :cond_2

    .line 65
    if-eqz p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-static {v0, v1, v2}, Lcom/mimax/ai/Api;->errMsg(Ljava/net/HttpURLConnection;IZ)Ljava/lang/String;

    move-result-object v2

    .line 66
    .local v2, "m":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 67
    new-instance v3, Ljava/lang/Exception;

    invoke-direct {v3, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 69
    .end local v2    # "m":Ljava/lang/String;
    :cond_2
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/mimax/ai/Api;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    .line 70
    .local v2, "s":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 71
    return-object v2
.end method

.method public static keyInfo(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "freellmapi"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :openrouter_key_info
    invoke-static {}, Lcom/mimax/ai/Api;->models()Lorg/json/JSONArray;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "FreeLLMAPI gateway connected. Models available: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :openrouter_key_info
    .line 138
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "https://openrouter.ai/api/v1/auth/key"

    invoke-static {v1, p0}, Lcom/mimax/ai/Api;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 139
    .local v0, "d":Lorg/json/JSONObject;
    if-nez v0, :cond_0

    const-string v1, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u064a\u0639\u0645\u0644."

    return-object v1

    .line 140
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u064a\u0639\u0645\u0644. \u0627\u0644\u0627\u0633\u062a\u0647\u0644\u0627\u0643: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "usage"

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.4f"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u062f\u0648\u0644\u0627\u0631"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 141
    .local v1, "s":Ljava/lang/String;
    const-string v2, "limit"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0645\u0646 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 142
    :cond_1
    return-object v1
.end method

.method public static models()Lorg/json/JSONArray;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = { Ljava/lang/Exception; }
    .end annotation
    const-string v0, "freellmapi"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :openrouter_models
    invoke-static {}, Lcom/mimax/ai/FreeLlmRouter;->endpoint()Ljava/lang/String;
    move-result-object v1
    const-string v2, "/chat/completions"
    const-string v3, "/models"
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/mimax/ai/Api;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "data"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v0
    return-object v0
    :openrouter_models
    new-instance v0, Lorg/json/JSONObject;
    const-string v1, "https://openrouter.ai/api/v1/models"
    const/4 v2, 0x0
    invoke-static {v1, v2}, Lcom/mimax/ai/Api;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "data"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v0
    return-object v0
.end methodd

.method static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5
    .param p0, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 38
    .local v0, "r":Ljava/io/BufferedReader;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 40
    .local v1, "sb":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "l":Ljava/lang/String;
    if-eqz v2, :cond_0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 42
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public static resolve(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimax/ai/Api$Video;
    .locals 18
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "dlApi"    # Ljava/lang/String;
    .param p2, "dlKey"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 162
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lcom/mimax/ai/Api$Video;

    invoke-direct {v3}, Lcom/mimax/ai/Api$Video;-><init>()V

    .line 163
    .local v3, "v":Lcom/mimax/ai/Api$Video;
    const-string v4, "(?i).*(tiktok\\.com|douyin\\.com).*"

    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "code"

    const-string v6, "UTF-8"

    const/4 v7, 0x0

    const-string v8, ""

    if-eqz v4, :cond_2

    .line 164
    new-instance v4, Lorg/json/JSONObject;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://www.tikwm.com/api/?hd=1&url="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v0, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v7}, Lcom/mimax/ai/Api;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 165
    .local v4, "j":Lorg/json/JSONObject;
    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-nez v5, :cond_1

    .line 166
    const-string v5, "data"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 167
    .local v5, "d":Lorg/json/JSONObject;
    const-string v6, "title"

    const-string v7, "\u0641\u064a\u062f\u064a\u0648 \u062a\u064a\u0643 \u062a\u0648\u0643"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lcom/mimax/ai/Api$Video;->title:Ljava/lang/String;

    .line 168
    const-string v6, "cover"

    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mimax/ai/Api;->abs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lcom/mimax/ai/Api$Video;->cover:Ljava/lang/String;

    .line 169
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/16 v9, 0x24

    invoke-static {v6, v7, v9}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v6

    .line 170
    .local v6, "id":Ljava/lang/String;
    const-string v7, "hdplay"

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mimax/ai/Api;->abs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 171
    .local v7, "hd":Ljava/lang/String;
    const-string v9, "play"

    invoke-virtual {v5, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/mimax/ai/Api;->abs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 172
    .local v9, "sd":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "tiktok_hd_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ".mp4"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v12, "\u0641\u064a\u062f\u064a\u0648 \u0628\u062c\u0648\u062f\u0629 \u0639\u0627\u0644\u064a\u0629"

    invoke-static {v3, v12, v7, v10}, Lcom/mimax/ai/Api;->add(Lcom/mimax/ai/Api$Video;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "tiktok_"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u0641\u064a\u062f\u064a\u0648"

    invoke-static {v3, v11, v9, v10}, Lcom/mimax/ai/Api;->add(Lcom/mimax/ai/Api$Video;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const-string v10, "music"

    invoke-virtual {v5, v10, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/mimax/ai/Api;->abs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "tiktok_audio_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ".mp3"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u0627\u0644\u0635\u0648\u062a \u0641\u0642\u0637"

    invoke-static {v3, v11, v8, v10}, Lcom/mimax/ai/Api;->add(Lcom/mimax/ai/Api$Video;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object v8, v3, Lcom/mimax/ai/Api$Video;->items:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    .line 176
    return-object v3

    .line 175
    :cond_0
    new-instance v8, Ljava/lang/Exception;

    const-string v10, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0631\u0648\u0627\u0628\u0637 \u062a\u0646\u0632\u064a\u0644"

    invoke-direct {v8, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v8

    .line 165
    .end local v5    # "d":Lorg/json/JSONObject;
    .end local v6    # "id":Ljava/lang/String;
    .end local v7    # "hd":Ljava/lang/String;
    .end local v9    # "sd":Ljava/lang/String;
    :cond_1
    new-instance v5, Ljava/lang/Exception;

    const-string v6, "msg"

    const-string v7, "\u062a\u0639\u0630\u0631 \u062c\u0644\u0628 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u0645\u0646 \u062a\u064a\u0643 \u062a\u0648\u0643"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 178
    .end local v4    # "j":Lorg/json/JSONObject;
    :cond_2
    if-eqz v1, :cond_a

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    .line 179
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 180
    .local v4, "c":Ljava/net/HttpURLConnection;
    const-string v9, "POST"

    invoke-virtual {v4, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 181
    const/16 v9, 0x4e20

    invoke-virtual {v4, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 182
    const v9, 0xea60

    invoke-virtual {v4, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 183
    const/4 v9, 0x1

    invoke-virtual {v4, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 184
    const-string v9, "Accept"

    const-string v10, "application/json"

    invoke-virtual {v4, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    const-string v9, "Content-Type"

    invoke-virtual {v4, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    if-eqz v2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Api-Key "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Authorization"

    invoke-virtual {v4, v10, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    :cond_3
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 188
    .local v9, "body":Lorg/json/JSONObject;
    const-string v10, "url"

    invoke-virtual {v9, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    const-string v11, "videoQuality"

    const-string v12, "1080"

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11

    .line 191
    .local v11, "os":Ljava/io/OutputStream;
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/io/OutputStream;->write([B)V

    .line 192
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V

    .line 193
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 194
    .local v6, "st":I
    const/16 v12, 0x190

    if-ge v6, v12, :cond_4

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    goto :goto_0

    :cond_4
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v12

    .line 195
    .local v12, "in":Ljava/io/InputStream;
    :goto_0
    new-instance v13, Lorg/json/JSONObject;

    invoke-static {v12}, Lcom/mimax/ai/Api;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 196
    .local v13, "j":Lorg/json/JSONObject;
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 197
    const-string v14, "status"

    invoke-virtual {v13, v14, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 198
    .local v14, "status":Ljava/lang/String;
    const-string v15, "error"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_6

    .line 199
    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 200
    .local v7, "e":Lorg/json/JSONObject;
    new-instance v10, Ljava/lang/Exception;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0631\u0641\u0636 \u0627\u0644\u062e\u0627\u062f\u0645 \u0627\u0644\u0637\u0644\u0628: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v7, :cond_5

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_5
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v10

    .line 202
    .end local v7    # "e":Lorg/json/JSONObject;
    :cond_6
    const-string v0, "\u0645\u0644\u0641 \u062c\u0627\u0647\u0632"

    const-string v5, "filename"

    invoke-virtual {v13, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/mimax/ai/Api$Video;->title:Ljava/lang/String;

    .line 203
    const-string v0, "picker"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 204
    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 205
    .local v0, "p":Lorg/json/JSONArray;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v5, v8, :cond_7

    .line 206
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 207
    .local v8, "o":Lorg/json/JSONObject;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "type"

    move-object/from16 v17, v0

    .end local v0    # "p":Lorg/json/JSONArray;
    .local v17, "p":Lorg/json/JSONArray;
    const-string v0, "\u0645\u0644\u0641"

    invoke-virtual {v8, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-virtual {v8, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "media_"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v0, v15, v1}, Lcom/mimax/ai/Api;->add(Lcom/mimax/ai/Api$Video;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    .end local v8    # "o":Lorg/json/JSONObject;
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p1

    move-object/from16 v0, v17

    const/4 v7, 0x0

    goto :goto_1

    .end local v17    # "p":Lorg/json/JSONArray;
    .restart local v0    # "p":Lorg/json/JSONArray;
    :cond_7
    move-object/from16 v17, v0

    .line 209
    .end local v0    # "p":Lorg/json/JSONArray;
    .end local v5    # "i":I
    goto :goto_2

    .line 210
    :cond_8
    const/4 v0, 0x0

    invoke-virtual {v13, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "video.mp4"

    invoke-virtual {v13, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "\u062a\u0646\u0632\u064a\u0644"

    invoke-static {v3, v5, v0, v1}, Lcom/mimax/ai/Api;->add(Lcom/mimax/ai/Api$Video;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    :goto_2
    iget-object v0, v3, Lcom/mimax/ai/Api$Video;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 213
    return-object v3

    .line 212
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0644\u0645 \u064a\u0631\u062c\u0639 \u0627\u0644\u062e\u0627\u062f\u0645 \u0623\u064a \u0631\u0627\u0628\u0637"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 215
    .end local v4    # "c":Ljava/net/HttpURLConnection;
    .end local v6    # "st":I
    .end local v9    # "body":Lorg/json/JSONObject;
    .end local v11    # "os":Ljava/io/OutputStream;
    .end local v12    # "in":Ljava/io/InputStream;
    .end local v13    # "j":Lorg/json/JSONObject;
    .end local v14    # "status":Ljava/lang/String;
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0647\u0630\u0627 \u0627\u0644\u0645\u0648\u0642\u0639 (\u0645\u062b\u0644 \u064a\u0648\u062a\u064a\u0648\u0628) \u064a\u062d\u062a\u0627\u062c \u062e\u0627\u062f\u0645 \u062a\u0646\u0632\u064a\u0644. \u0623\u0636\u0641 \u0631\u0627\u0628\u0637 \u0627\u0644\u062e\u0627\u062f\u0645 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0646\u0632\u064a\u0644."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
