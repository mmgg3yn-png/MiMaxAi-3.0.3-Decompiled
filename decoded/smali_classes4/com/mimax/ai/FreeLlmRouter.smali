.class public final Lcom/mimax/ai/FreeLlmRouter;
.super Ljava/lang/Object;
.source "FreeLlmRouter.java"

.method public static endpoint()Ljava/lang/String;
    .locals 3
    const-string v0, "freellmapi"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :openrouter
    const-string v0, "freeApiUrl"
    const-string v1, ""
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :return_url
    new-instance v1, Ljava/lang/IllegalStateException;
    const-string v2, "FreeLLMAPI gateway URL is missing. Configure it in AI settings."
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
    :return_url
    return-object v0
    :openrouter
    const-string v0, "https://openrouter.ai/api/v1/chat/completions"
    return-object v0
.end method

.method public static resolve(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    const-string v0, "freellmapi"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :keep_original
    const-string v0, "freeApiModel"
    const-string v1, "auto"
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :resolved
    const-string v0, "auto"
    :resolved
    return-object v0
    :keep_original
    return-object p0
.end method

.method public static chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    .locals 8
    const-string v0, "freellmapi"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :direct
    invoke-static {}, Lcom/mimax/ai/Store;->hasCustomKey()Z
    move-result v0
    if-eqz v0, :missing_key
    const-string v0, "freeApiModel"
    const-string v1, "auto"
    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :prepare
    const-string v1, "auto"
    :prepare
    move-object v0, p0
    move-object v2, p2
    move-wide v3, p3
    move v5, p5
    move-object v6, p6
    move-object v7, p7
    move-object/from16 v0, p0
    move-object v2, p2
    move-wide/from16 v3, p3
    move/from16 v5, p5
    move-object/from16 v6, p6
    move-object/from16 v7, p7
    invoke-static/range {v0 .. v7}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :missing_key
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Enter your FreeLLMAPI unified token in the API key field."
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
    :direct
    invoke-static/range {p0 .. p7}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
