.class public final Lcom/mimax/ai/engine/MiniJson;
.super Ljava/lang/Object;
.source "MiniJson.java"


# instance fields
.field private i:I

.field private final s:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "s"    # Ljava/lang/String;

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    return-void
.end method

.method public static list(Ljava/lang/Object;)Ljava/util/List;
    .locals 1
    .param p0, "o"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 113
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static map(Ljava/lang/Object;)Ljava/util/Map;
    .locals 1
    .param p0, "o"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 111
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/util/Map;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static num(Ljava/lang/Object;J)J
    .locals 2
    .param p0, "o"    # Ljava/lang/Object;
    .param p1, "def"    # J

    .line 116
    instance-of v0, p0, Ljava/lang/Double;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    move-wide v0, p1

    :goto_0
    return-wide v0
.end method

.method public static parse(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .param p0, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    new-instance v0, Lcom/mimax/ai/engine/MiniJson;

    invoke-direct {v0, p0}, Lcom/mimax/ai/engine/MiniJson;-><init>(Ljava/lang/String;)V

    .line 18
    .local v0, "p":Lcom/mimax/ai/engine/MiniJson;
    invoke-virtual {v0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 19
    invoke-virtual {v0}, Lcom/mimax/ai/engine/MiniJson;->value()Ljava/lang/Object;

    move-result-object v1

    .line 20
    .local v1, "v":Ljava/lang/Object;
    invoke-virtual {v0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 21
    iget v2, v0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 22
    return-object v1

    .line 21
    :cond_0
    const-string v2, "\u0646\u0635 \u0632\u0627\u0626\u062f \u0628\u0639\u062f JSON"

    invoke-virtual {v0, v2}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v2

    throw v2
.end method

.method public static str(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .param p0, "o"    # Ljava/lang/Object;

    .line 114
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "k"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 115
    .local p0, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    if-nez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/engine/MiniJson;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method


# virtual methods
.method arr()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 68
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    .line 69
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 70
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x5d

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_0

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    return-object v0

    .line 72
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 73
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->value()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 75
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 76
    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 77
    .local v1, "c":C
    if-ne v1, v3, :cond_1

    return-object v0

    .line 78
    :cond_1
    const/16 v2, 0x2c

    if-ne v1, v2, :cond_2

    .line 79
    .end local v1    # "c":C
    goto :goto_0

    .line 78
    .restart local v1    # "c":C
    :cond_2
    const-string v2, "\',\' \u0623\u0648 \']\' \u0645\u062a\u0648\u0642\u0639\u0629"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v2

    throw v2

    .line 75
    .end local v1    # "c":C
    :cond_3
    const-string v1, "\u0646\u0647\u0627\u064a\u0629 \u0645\u0641\u0627\u062c\u0626\u0629"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v1

    throw v1
.end method

.method err(Ljava/lang/String;)Ljava/io/IOException;
    .locals 3
    .param p1, "m"    # Ljava/lang/String;

    .line 25
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSON \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0639\u0646\u062f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method obj()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 46
    .local v0, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    .line 47
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 48
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x7d

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_0

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    return-object v0

    .line 50
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 51
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_5

    .line 52
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->str()Ljava/lang/String;

    move-result-object v1

    .line 53
    .local v1, "k":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 54
    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v4, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_4

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v4, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x3a

    if-ne v2, v4, :cond_4

    .line 55
    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    .line 56
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 57
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->value()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->ws()V

    .line 59
    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v4, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 60
    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v4, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 61
    .local v2, "c":C
    if-ne v2, v3, :cond_1

    return-object v0

    .line 62
    :cond_1
    const/16 v4, 0x2c

    if-ne v2, v4, :cond_2

    .line 63
    .end local v1    # "k":Ljava/lang/String;
    .end local v2    # "c":C
    goto :goto_0

    .line 62
    .restart local v1    # "k":Ljava/lang/String;
    .restart local v2    # "c":C
    :cond_2
    const-string v3, "\',\' \u0623\u0648 \'}\' \u0645\u062a\u0648\u0642\u0639\u0629"

    invoke-virtual {p0, v3}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v3

    throw v3

    .line 59
    .end local v2    # "c":C
    :cond_3
    const-string v2, "\u0646\u0647\u0627\u064a\u0629 \u0645\u0641\u0627\u062c\u0626\u0629"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v2

    throw v2

    .line 54
    :cond_4
    const-string v2, "\':\' \u0645\u062a\u0648\u0642\u0639\u0629"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v2

    throw v2

    .line 51
    .end local v1    # "k":Ljava/lang/String;
    :cond_5
    const-string v1, "\u0645\u0641\u062a\u0627\u062d \u0645\u062a\u0648\u0642\u0639"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v1

    throw v1
.end method

.method str()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    .local v0, "b":Ljava/lang/StringBuilder;
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    .line 85
    :goto_0
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 86
    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 87
    .local v1, "c":C
    const/16 v2, 0x22

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 88
    :cond_0
    const/16 v2, 0x5c

    if-ne v1, v2, :cond_2

    .line 89
    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v3, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 90
    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 91
    .local v2, "e":C
    sparse-switch v2, :sswitch_data_0

    .line 102
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 98
    :sswitch_0
    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v3, v3, 0x4

    iget-object v4, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v3, v4, :cond_1

    .line 99
    :try_start_0
    iget-object v3, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v4, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget v5, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v5, v5, 0x4

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    .line 101
    goto :goto_1

    .line 99
    :catch_0
    move-exception v3

    .local v3, "x":Ljava/lang/NumberFormatException;
    const-string v4, "\\u \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    invoke-virtual {p0, v4}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v4

    throw v4

    .line 98
    .end local v3    # "x":Ljava/lang/NumberFormatException;
    :cond_1
    const-string v3, "\\u \u0646\u0627\u0642\u0635\u0629"

    invoke-virtual {p0, v3}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v3

    throw v3

    .line 93
    :sswitch_1
    const/16 v3, 0x9

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 94
    :sswitch_2
    const/16 v3, 0xd

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 92
    :sswitch_3
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 96
    :sswitch_4
    const/16 v3, 0xc

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 95
    :sswitch_5
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 104
    .end local v2    # "e":C
    :goto_1
    goto :goto_2

    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 105
    .end local v1    # "c":C
    :goto_2
    goto/16 :goto_0

    .line 106
    :cond_3
    const-string v1, "\u0646\u0635 \u063a\u064a\u0631 \u0645\u0646\u062a\u0647\u064d"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v1

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_5
        0x66 -> :sswitch_4
        0x6e -> :sswitch_3
        0x72 -> :sswitch_2
        0x74 -> :sswitch_1
        0x75 -> :sswitch_0
    .end sparse-switch
.end method

.method value()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iget v0, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_8

    .line 31
    iget-object v0, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 32
    .local v0, "c":C
    const/16 v1, 0x7b

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->obj()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 33
    :cond_0
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->arr()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 34
    :cond_1
    const/16 v1, 0x22

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/mimax/ai/engine/MiniJson;->str()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 35
    :cond_2
    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    const-string v2, "true"

    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    .line 36
    :cond_3
    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    const-string v2, "false"

    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_4

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x5

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    .line 37
    :cond_4
    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    const-string v2, "null"

    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_5

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    const/4 v1, 0x0

    return-object v1

    .line 38
    :cond_5
    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    .line 39
    .local v1, "st":I
    :goto_0
    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v3, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const-string v3, "+-0123456789.eE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_6

    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    goto :goto_0

    .line 40
    :cond_6
    iget v2, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    if-eq v1, v2, :cond_7

    .line 41
    :try_start_0
    iget-object v2, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v3, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/NumberFormatException;
    const-string v3, "\u0631\u0642\u0645 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-virtual {p0, v3}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v3

    throw v3

    .line 40
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_7
    const-string v2, "\u0642\u064a\u0645\u0629 \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639\u0629"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v2

    throw v2

    .line 30
    .end local v0    # "c":C
    .end local v1    # "st":I
    :cond_8
    const-string v0, "\u0646\u0647\u0627\u064a\u0629 \u0645\u0641\u0627\u062c\u0626\u0629"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/engine/MiniJson;->err(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method ws()V
    .locals 2

    .line 27
    nop

    :goto_0
    iget v0, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    iget-object v1, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/engine/MiniJson;->s:Ljava/lang/String;

    iget v1, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mimax/ai/engine/MiniJson;->i:I

    goto :goto_0

    :cond_0
    return-void
.end method
