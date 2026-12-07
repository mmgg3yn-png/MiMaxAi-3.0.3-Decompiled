.class public final Lcom/mimax/ai/FreeLlmRouter;
.super Ljava/lang/Object;
.source "FreeLlmRouter.java"

.method public static resolve(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    const-string v0, "freellmapi"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :original

    const-string v0, "freeModels"
    const-string v1, "[]"
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I
    move-result v2
    const/4 v3, 0x2
    if-lt v2, v3, :original

    const-string v3, "freellmapi_last"
    const-string v4, ""
    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const/4 v5, 0x0
    const/4 v6, -0x1

    :scan
    if-ge v5, v2, :choose
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
    const-string v0, "id"
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :next
    move v6, v5
    goto :choose

    :next
    add-int/lit8 v5, v5, 0x1
    goto :scan

    :choose
    if-ltz v6, :first
    add-int/lit8 v5, v6, 0x1
    rem-int/2addr v5, v2
    goto :selected

    :first
    const/4 v5, 0x0

    :selected
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
    const-string v0, "id"
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v3, v0}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0

    :original
    return-object p0
.end method

.method public static chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    .locals 12
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-wide/from16 v3, p3
    move/from16 v5, p5
    move-object/from16 v6, p6
    move-object/from16 v7, p7

    const-string v8, "freellmapi"
    const/4 v9, 0x0
    invoke-static {v8, v9}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v8
    if-eqz v8, :direct

    const-string v8, "freeModels"
    const-string v9, "[]"
    invoke-static {v8, v9}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    new-instance v9, Lorg/json/JSONArray;
    invoke-direct {v9, v8}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I
    move-result v10
    const/4 v11, 0x2
    if-lt v10, v11, :direct
    const/4 v8, 0x0

    :retry
    if-ge v8, v10, :failed
    invoke-static {v1}, Lcom/mimax/ai/FreeLlmRouter;->resolve(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :try_start_router
    invoke-static/range {v0 .. v7}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    move-result-object v9
    return-object v9
    :try_end_router
    .catch Ljava/lang/Exception; {:try_start_router .. :try_end_router} :catch_router

    :catch_router
    move-exception v11
    if-eqz v7, :continue_router
    const/4 v9, 0x0
    aget-boolean v9, v7, v9
    if-eqz v9, :continue_router
    throw v11

    :continue_router
    add-int/lit8 v8, v8, 0x1
    goto :retry

    :failed
    throw v11

    :direct
    invoke-static/range {v0 .. v7}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    move-result-object v9
    return-object v9
.end method
