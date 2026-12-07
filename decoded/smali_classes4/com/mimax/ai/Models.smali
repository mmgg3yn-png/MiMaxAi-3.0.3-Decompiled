.class public final Lcom/mimax/ai/Models;
.super Ljava/lang/Object;
.source "Models.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/Models$M;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static best(Ljava/util/List;)Lcom/mimax/ai/Models$M;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimax/ai/Models$M;",
            ">;)",
            "Lcom/mimax/ai/Models$M;"
        }
    .end annotation

    .line 119
    .local p0, "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    const/4 v0, 0x0

    .line 120
    .local v0, "best":Lcom/mimax/ai/Models$M;
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/Models$M;

    .line 121
    .local v2, "m":Lcom/mimax/ai/Models$M;
    iget-boolean v3, v2, Lcom/mimax/ai/Models$M;->tools:Z

    if-nez v3, :cond_0

    goto :goto_0

    .line 122
    :cond_0
    if-eqz v0, :cond_1

    iget-wide v3, v2, Lcom/mimax/ai/Models$M;->ctx:J

    iget-wide v5, v0, Lcom/mimax/ai/Models$M;->ctx:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_2

    :cond_1
    move-object v0, v2

    .line 123
    .end local v2    # "m":Lcom/mimax/ai/Models$M;
    :cond_2
    goto :goto_0

    .line 124
    :cond_3
    if-nez v0, :cond_4

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/mimax/ai/Models$M;

    .line 125
    :cond_4
    return-object v0
.end method

.method public static ctxStr(J)Ljava/lang/String;
    .locals 5
    .param p0, "n"    # J

    .line 67
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 68
    :cond_0
    const-wide/32 v0, 0xf4240

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v1, p0

    const-wide v3, 0x412e848000000000L    # 1000000.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1fM"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 69
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x3e8

    div-long v1, p0, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "K"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static features(Lcom/mimax/ai/Models$M;)Ljava/lang/String;
    .locals 5
    .param p0, "m"    # Lcom/mimax/ai/Models$M;

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0646\u0635\u0648\u0635"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .local v0, "s":Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/mimax/ai/Models$M;->image:Z

    if-eqz v1, :cond_0

    const-string v1, " \u2022 \u064a\u0641\u0647\u0645 \u0627\u0644\u0635\u0648\u0631"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    :cond_0
    iget-boolean v1, p0, Lcom/mimax/ai/Models$M;->audio:Z

    if-eqz v1, :cond_1

    const-string v1, " \u2022 \u064a\u0641\u0647\u0645 \u0627\u0644\u0635\u0648\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    :cond_1
    iget-boolean v1, p0, Lcom/mimax/ai/Models$M;->video:Z

    if-eqz v1, :cond_2

    const-string v1, " \u2022 \u064a\u0641\u0647\u0645 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    :cond_2
    iget-boolean v1, p0, Lcom/mimax/ai/Models$M;->file:Z

    if-eqz v1, :cond_3

    const-string v1, " \u2022 \u064a\u0642\u0631\u0623 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    :cond_3
    iget-boolean v1, p0, Lcom/mimax/ai/Models$M;->tools:Z

    if-eqz v1, :cond_4

    const-string v1, " \u2022 \u064a\u062f\u0639\u0645 \u0627\u0644\u0623\u062f\u0648\u0627\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    :cond_4
    iget-boolean v1, p0, Lcom/mimax/ai/Models$M;->reasoning:Z

    if-eqz v1, :cond_5

    const-string v1, " \u2022 \u0627\u0633\u062a\u062f\u0644\u0627\u0644"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    :cond_5
    iget-wide v1, p0, Lcom/mimax/ai/Models$M;->ctx:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_6

    const-string v1, " \u2022 \u0633\u064a\u0627\u0642 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/mimax/ai/Models$M;->ctx:J

    invoke-static {v2, v3}, Lcom/mimax/ai/Models;->ctxStr(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static has(Lorg/json/JSONArray;Ljava/lang/String;)Z
    .locals 3
    .param p0, "a"    # Lorg/json/JSONArray;
    .param p1, "v"    # Ljava/lang/String;

    .line 21
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 22
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 23
    .end local v1    # "i":I
    :cond_2
    return v0
.end method

.method static synthetic lambda$parseFree$0(Lcom/mimax/ai/Models$M;Lcom/mimax/ai/Models$M;)I
    .locals 6
    .param p0, "a"    # Lcom/mimax/ai/Models$M;
    .param p1, "b"    # Lcom/mimax/ai/Models$M;

    .line 58
    iget-boolean v0, p0, Lcom/mimax/ai/Models$M;->tools:Z

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-boolean v3, p0, Lcom/mimax/ai/Models$M;->image:Z

    const/4 v4, 0x2

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    add-int/2addr v0, v3

    iget-boolean v3, p0, Lcom/mimax/ai/Models$M;->reasoning:Z

    add-int/2addr v0, v3

    .line 59
    .local v0, "sa":I
    iget-boolean v3, p1, Lcom/mimax/ai/Models$M;->tools:Z

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    iget-boolean v3, p1, Lcom/mimax/ai/Models$M;->image:Z

    if-eqz v3, :cond_3

    move v2, v4

    :cond_3
    add-int/2addr v1, v2

    iget-boolean v2, p1, Lcom/mimax/ai/Models$M;->reasoning:Z

    add-int/2addr v1, v2

    .line 60
    .local v1, "sb":I
    if-eq v0, v1, :cond_4

    sub-int v2, v1, v0

    return v2

    .line 61
    :cond_4
    iget-wide v2, p1, Lcom/mimax/ai/Models$M;->ctx:J

    iget-wide v4, p0, Lcom/mimax/ai/Models$M;->ctx:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Long;->compare(JJ)I

    move-result v2

    return v2
.end method

.method public static load()Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimax/ai/Models$M;",
            ">;"
        }
    .end annotation

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 103
    .local v0, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/Models$M;>;"
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    const-string v2, "freeModels"

    const-string v3, "[]"

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 104
    .local v1, "a":Lorg/json/JSONArray;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 105
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 106
    .local v3, "o":Lorg/json/JSONObject;
    new-instance v4, Lcom/mimax/ai/Models$M;

    invoke-direct {v4}, Lcom/mimax/ai/Models$M;-><init>()V

    .line 107
    .local v4, "m":Lcom/mimax/ai/Models$M;
    const-string v5, "id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    const-string v5, "n"

    iget-object v6, v4, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    const-string v5, "d"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/Models$M;->desc:Ljava/lang/String;

    const-string v5, "c"

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/mimax/ai/Models$M;->ctx:J

    .line 108
    const-string v5, "f"

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 109
    .local v5, "f":I
    and-int/lit8 v7, v5, 0x1

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    move v7, v8

    goto :goto_1

    :cond_0
    move v7, v6

    :goto_1
    iput-boolean v7, v4, Lcom/mimax/ai/Models$M;->image:Z

    and-int/lit8 v7, v5, 0x2

    if-eqz v7, :cond_1

    move v7, v8

    goto :goto_2

    :cond_1
    move v7, v6

    :goto_2
    iput-boolean v7, v4, Lcom/mimax/ai/Models$M;->audio:Z

    and-int/lit8 v7, v5, 0x4

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_3

    :cond_2
    move v7, v6

    :goto_3
    iput-boolean v7, v4, Lcom/mimax/ai/Models$M;->video:Z

    and-int/lit8 v7, v5, 0x8

    if-eqz v7, :cond_3

    move v7, v8

    goto :goto_4

    :cond_3
    move v7, v6

    :goto_4
    iput-boolean v7, v4, Lcom/mimax/ai/Models$M;->file:Z

    .line 110
    and-int/lit8 v7, v5, 0x10

    if-eqz v7, :cond_4

    move v7, v8

    goto :goto_5

    :cond_4
    move v7, v6

    :goto_5
    iput-boolean v7, v4, Lcom/mimax/ai/Models$M;->tools:Z

    and-int/lit8 v7, v5, 0x20

    if-eqz v7, :cond_5

    move v6, v8

    :cond_5
    iput-boolean v6, v4, Lcom/mimax/ai/Models$M;->reasoning:Z

    .line 111
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    nop

    .end local v3    # "o":Lorg/json/JSONObject;
    .end local v4    # "m":Lcom/mimax/ai/Models$M;
    .end local v5    # "f":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .end local v1    # "a":Lorg/json/JSONArray;
    .end local v2    # "i":I
    :cond_6
    goto :goto_6

    .line 113
    :catch_0
    move-exception v1

    :goto_6
    nop

    .line 114
    return-object v0
.end method

.method public static parseFree(Lorg/json/JSONArray;)Ljava/util/ArrayList;
    .locals 18
    .param p0, "d"    # Lorg/json/JSONArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/mimax/ai/Models$M;",
            ">;"
        }
    .end annotation

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 29
    .local v0, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/Models$M;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_c

    .line 30
    move-object/from16 v2, p0

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 31
    .local v3, "o":Lorg/json/JSONObject;
    if-nez v3, :cond_0

    goto/16 :goto_6

    .line 32
    :cond_0
    const-string v4, "pricing"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 33
    .local v4, "pr":Lorg/json/JSONObject;
    if-nez v4, :cond_1

    goto/16 :goto_6

    .line 34
    :cond_1
    const-string v5, "prompt"

    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .local v8, "pp":D
    const-string v5, "completion"

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    .line 35
    .local v5, "pc":D
    const-wide/16 v10, 0x0

    cmpl-double v7, v8, v10

    if-nez v7, :cond_b

    cmpl-double v7, v5, v10

    if-eqz v7, :cond_2

    goto/16 :goto_6

    .line 36
    :cond_2
    const-string v7, "architecture"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 37
    .local v7, "ar":Lorg/json/JSONObject;
    const/4 v10, 0x0

    if-eqz v7, :cond_3

    const-string v11, "input_modalities"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    goto :goto_1

    :cond_3
    move-object v11, v10

    .line 38
    .local v11, "in":Lorg/json/JSONArray;
    :goto_1
    if-eqz v7, :cond_4

    const-string v10, "output_modalities"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 39
    .local v10, "outm":Lorg/json/JSONArray;
    :cond_4
    if-eqz v10, :cond_5

    const-string v12, "text"

    invoke-static {v10, v12}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    goto/16 :goto_6

    .line 40
    :cond_5
    const-string v12, "supported_parameters"

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 41
    .local v12, "sp":Lorg/json/JSONArray;
    new-instance v13, Lcom/mimax/ai/Models$M;

    invoke-direct {v13}, Lcom/mimax/ai/Models$M;-><init>()V

    .line 42
    .local v13, "m":Lcom/mimax/ai/Models$M;
    const-string v14, "id"

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    .line 43
    iget-object v14, v13, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_6

    goto/16 :goto_6

    .line 44
    :cond_6
    const-string v14, "name"

    iget-object v15, v13, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-virtual {v3, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    .line 45
    const-string v14, "description"

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v15

    const-string v2, ""

    if-eqz v15, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v3, v14, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 46
    .local v2, "ds":Ljava/lang/String;
    :goto_2
    const/16 v14, 0xa

    const/16 v15, 0x20

    invoke-virtual {v2, v14, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 47
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v14

    const/16 v15, 0xbe

    if-le v14, v15, :cond_8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v4

    const/4 v4, 0x0

    .end local v4    # "pr":Lorg/json/JSONObject;
    .local v17, "pr":Lorg/json/JSONObject;
    invoke-virtual {v2, v4, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "\u2026"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_3

    .end local v17    # "pr":Lorg/json/JSONObject;
    .restart local v4    # "pr":Lorg/json/JSONObject;
    :cond_8
    move-object/from16 v17, v4

    const/4 v4, 0x0

    .end local v4    # "pr":Lorg/json/JSONObject;
    .restart local v17    # "pr":Lorg/json/JSONObject;
    move-object v14, v2

    :goto_3
    iput-object v14, v13, Lcom/mimax/ai/Models$M;->desc:Ljava/lang/String;

    .line 48
    const-string v14, "context_length"

    move-wide v15, v5

    .end local v5    # "pc":D
    .local v15, "pc":D
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v14, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v13, Lcom/mimax/ai/Models$M;->ctx:J

    .line 49
    const-string v4, "image"

    invoke-static {v11, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v13, Lcom/mimax/ai/Models$M;->image:Z

    .line 50
    const-string v4, "audio"

    invoke-static {v11, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v13, Lcom/mimax/ai/Models$M;->audio:Z

    .line 51
    const-string v4, "video"

    invoke-static {v11, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v13, Lcom/mimax/ai/Models$M;->video:Z

    .line 52
    const-string v4, "file"

    invoke-static {v11, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v13, Lcom/mimax/ai/Models$M;->file:Z

    .line 53
    const-string v4, "tools"

    invoke-static {v12, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v13, Lcom/mimax/ai/Models$M;->tools:Z

    .line 54
    const-string v4, "reasoning"

    invoke-static {v12, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    const-string v4, "include_reasoning"

    invoke-static {v12, v4}, Lcom/mimax/ai/Models;->has(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_4

    :cond_9
    const/4 v4, 0x0

    goto :goto_5

    :cond_a
    :goto_4
    const/4 v4, 0x1

    :goto_5
    iput-boolean v4, v13, Lcom/mimax/ai/Models$M;->reasoning:Z

    .line 55
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 35
    .end local v2    # "ds":Ljava/lang/String;
    .end local v7    # "ar":Lorg/json/JSONObject;
    .end local v10    # "outm":Lorg/json/JSONArray;
    .end local v11    # "in":Lorg/json/JSONArray;
    .end local v12    # "sp":Lorg/json/JSONArray;
    .end local v13    # "m":Lcom/mimax/ai/Models$M;
    .end local v15    # "pc":D
    .end local v17    # "pr":Lorg/json/JSONObject;
    .restart local v4    # "pr":Lorg/json/JSONObject;
    .restart local v5    # "pc":D
    :cond_b
    move-object/from16 v17, v4

    move-wide v15, v5

    .line 29
    .end local v3    # "o":Lorg/json/JSONObject;
    .end local v4    # "pr":Lorg/json/JSONObject;
    .end local v5    # "pc":D
    .end local v8    # "pp":D
    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 57
    .end local v1    # "i":I
    :cond_c
    new-instance v1, Lcom/mimax/ai/Models$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/mimax/ai/Models$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 63
    return-object v0
.end method

.method public static resolve(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "pref"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 130
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 131
    :cond_0
    const-string v0, ""

    const-string v1, "autoModel"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 132
    .local v0, "auto":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    .line 133
    :cond_1
    invoke-static {}, Lcom/mimax/ai/Models;->load()Ljava/util/ArrayList;

    move-result-object v2

    .line 134
    .local v2, "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 135
    invoke-static {}, Lcom/mimax/ai/Api;->models()Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/mimax/ai/Models;->parseFree(Lorg/json/JSONArray;)Ljava/util/ArrayList;

    move-result-object v2

    .line 136
    invoke-static {v2}, Lcom/mimax/ai/Models;->save(Ljava/util/List;)V

    .line 138
    :cond_2
    invoke-static {v2}, Lcom/mimax/ai/Models;->best(Ljava/util/List;)Lcom/mimax/ai/Models$M;

    move-result-object v3

    .line 139
    .local v3, "b":Lcom/mimax/ai/Models$M;
    if-eqz v3, :cond_3

    .line 140
    iget-object v4, v3, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object v1, v3, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    return-object v1

    .line 139
    :cond_3
    new-instance v1, Ljava/lang/Exception;

    const-string v4, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0646\u0645\u0648\u0630\u062c \u0645\u062c\u0627\u0646\u064a. \u0627\u062e\u062a\u0631\u062a\u0647 \u064a\u062f\u0648\u064a\u0627\u064b \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u062c\u0627\u0646\u064a\u0629."

    invoke-direct {v1, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static save(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimax/ai/Models$M;",
            ">;)V"
        }
    .end annotation

    .line 87
    .local p0, "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 88
    .local v0, "a":Lorg/json/JSONArray;
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/Models$M;

    .line 89
    .local v2, "m":Lcom/mimax/ai/Models$M;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 90
    .local v3, "o":Lorg/json/JSONObject;
    const-string v4, "id"

    iget-object v5, v2, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "n"

    iget-object v5, v2, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "d"

    iget-object v5, v2, Lcom/mimax/ai/Models$M;->desc:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "c"

    iget-wide v5, v2, Lcom/mimax/ai/Models$M;->ctx:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 91
    iget-boolean v4, v2, Lcom/mimax/ai/Models$M;->image:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    move v4, v5

    :goto_1
    iget-boolean v6, v2, Lcom/mimax/ai/Models$M;->audio:Z

    if-eqz v6, :cond_1

    const/4 v6, 0x2

    goto :goto_2

    :cond_1
    move v6, v5

    :goto_2
    or-int/2addr v4, v6

    iget-boolean v6, v2, Lcom/mimax/ai/Models$M;->video:Z

    if-eqz v6, :cond_2

    const/4 v6, 0x4

    goto :goto_3

    :cond_2
    move v6, v5

    :goto_3
    or-int/2addr v4, v6

    iget-boolean v6, v2, Lcom/mimax/ai/Models$M;->file:Z

    if-eqz v6, :cond_3

    const/16 v6, 0x8

    goto :goto_4

    :cond_3
    move v6, v5

    :goto_4
    or-int/2addr v4, v6

    iget-boolean v6, v2, Lcom/mimax/ai/Models$M;->tools:Z

    if-eqz v6, :cond_4

    const/16 v6, 0x10

    goto :goto_5

    :cond_4
    move v6, v5

    :goto_5
    or-int/2addr v4, v6

    iget-boolean v6, v2, Lcom/mimax/ai/Models$M;->reasoning:Z

    if-eqz v6, :cond_5

    const/16 v5, 0x20

    :cond_5
    or-int/2addr v4, v5

    .line 92
    .local v4, "f":I
    const-string v5, "f"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 93
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 94
    nop

    .end local v2    # "m":Lcom/mimax/ai/Models$M;
    .end local v3    # "o":Lorg/json/JSONObject;
    .end local v4    # "f":I
    goto :goto_0

    .line 95
    :cond_6
    const-string v1, "freeModels"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v1, "freeModelsTs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "a":Lorg/json/JSONArray;
    goto :goto_6

    .line 97
    :catch_0
    move-exception v0

    :goto_6
    nop

    .line 98
    return-void
.end method
