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
