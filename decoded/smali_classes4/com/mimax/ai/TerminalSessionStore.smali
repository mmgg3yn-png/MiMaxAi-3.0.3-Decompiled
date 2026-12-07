.class public final Lcom/mimax/ai/TerminalSessionStore;
.super Ljava/lang/Object;
.source "TerminalSessionStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/TerminalSessionStore$Record;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "sessions"

.field private static final PREFS:Ljava/lang/String; = "mimax_terminal_sessions_v1"


# instance fields
.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, "mimax_terminal_sessions_v1"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/TerminalSessionStore;->prefs:Landroid/content/SharedPreferences;

    .line 33
    return-void
.end method

.method public static create(Ljava/lang/String;Ljava/io/File;)Lcom/mimax/ai/TerminalSessionStore$Record;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "workspace"    # Ljava/io/File;

    .line 89
    new-instance v0, Lcom/mimax/ai/TerminalSessionStore$Record;

    invoke-direct {v0}, Lcom/mimax/ai/TerminalSessionStore$Record;-><init>()V

    .line 90
    .local v0, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->id:Ljava/lang/String;

    .line 91
    iput-object p0, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->name:Ljava/lang/String;

    .line 92
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 93
    iget-object v1, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    const-string v2, "\u062c\u0644\u0633\u0629 \u062c\u062f\u064a\u062f\u0629 \u2014 \u062a\u0645 \u062d\u0641\u0638 \u0628\u064a\u0627\u0646\u0627\u062a\u0647\u0627 \u0645\u062d\u0644\u064a\u0627\u064b."

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    return-object v0
.end method


# virtual methods
.method public declared-synchronized load()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimax/ai/TerminalSessionStore$Record;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 36
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/TerminalSessionStore$Record;>;"
    :try_start_1
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/mimax/ai/TerminalSessionStore;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "sessions"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 39
    .local v1, "all":Lorg/json/JSONArray;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 40
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 41
    .local v3, "o":Lorg/json/JSONObject;
    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 42
    :cond_0
    new-instance v4, Lcom/mimax/ai/TerminalSessionStore$Record;

    invoke-direct {v4}, Lcom/mimax/ai/TerminalSessionStore$Record;-><init>()V

    .line 43
    .local v4, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    const-string v5, "id"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->id:Ljava/lang/String;

    .line 44
    const-string v5, "name"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062c\u0644\u0633\u0629 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v7, v2, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->name:Ljava/lang/String;

    .line 45
    const-string v5, "cwd"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 46
    const-string v5, "history"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 47
    .local v5, "h":Lorg/json/JSONArray;
    if-eqz v5, :cond_1

    const/4 v6, 0x0

    .local v6, "j":I
    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_1

    iget-object v7, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 48
    .end local v6    # "j":I
    .end local p0    # "this":Lcom/mimax/ai/TerminalSessionStore;
    :cond_1
    const-string v6, "transcript"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 49
    .local v6, "t":Lorg/json/JSONArray;
    if-eqz v6, :cond_2

    const/4 v7, 0x0

    .local v7, "j":I
    :goto_2
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    iget-object v8, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 50
    .end local v7    # "j":I
    :cond_2
    const-string v7, "env"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 51
    .local v7, "e":Lorg/json/JSONObject;
    if-eqz v7, :cond_3

    .line 52
    invoke-virtual {v7}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    .line 53
    .local v8, "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 54
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 55
    .local v9, "k":Ljava/lang/String;
    iget-object v10, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    const-string v11, ""

    invoke-virtual {v7, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    nop

    .end local v9    # "k":Ljava/lang/String;
    goto :goto_3

    .line 58
    .end local v8    # "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_3
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    .end local v3    # "o":Lorg/json/JSONObject;
    .end local v4    # "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    .end local v5    # "h":Lorg/json/JSONArray;
    .end local v6    # "t":Lorg/json/JSONArray;
    .end local v7    # "e":Lorg/json/JSONObject;
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .end local v1    # "all":Lorg/json/JSONArray;
    .end local v2    # "i":I
    :cond_4
    goto :goto_5

    .line 60
    :catch_0
    move-exception v1

    :goto_5
    nop

    .line 61
    monitor-exit p0

    return-object v0

    .line 35
    .end local v0    # "result":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/TerminalSessionStore$Record;>;"
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized save(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimax/ai/TerminalSessionStore$Record;",
            ">;)V"
        }
    .end annotation

    .local p1, "records":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/TerminalSessionStore$Record;>;"
    monitor-enter p0

    .line 65
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    .local v0, "all":Lorg/json/JSONArray;
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/TerminalSessionStore$Record;

    .line 68
    .local v2, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 69
    .local v3, "o":Lorg/json/JSONObject;
    const-string v4, "id"

    iget-object v5, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    const-string v4, "name"

    iget-object v5, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    const-string v4, "cwd"

    iget-object v5, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 73
    .local v4, "h":Lorg/json/JSONArray;
    iget-object v5, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .local v6, "s":Ljava/lang/String;
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 74
    .end local v6    # "s":Ljava/lang/String;
    .end local p0    # "this":Lcom/mimax/ai/TerminalSessionStore;
    :cond_0
    const-string v5, "history"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 75
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 76
    .local v5, "t":Lorg/json/JSONArray;
    iget-object v6, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit16 v6, v6, -0x1f4

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 77
    .local v6, "start":I
    move v7, v6

    .local v7, "i":I
    :goto_2
    iget-object v8, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_1

    iget-object v8, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 78
    .end local v7    # "i":I
    :cond_1
    const-string v7, "transcript"

    invoke-virtual {v3, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 80
    .local v7, "e":Lorg/json/JSONObject;
    iget-object v8, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    .line 81
    .end local v9    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_2
    const-string v8, "env"

    invoke-virtual {v3, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 82
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 83
    nop

    .end local v2    # "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    .end local v3    # "o":Lorg/json/JSONObject;
    .end local v4    # "h":Lorg/json/JSONArray;
    .end local v5    # "t":Lorg/json/JSONArray;
    .end local v6    # "start":I
    .end local v7    # "e":Lorg/json/JSONObject;
    goto/16 :goto_0

    .line 84
    :cond_3
    iget-object v1, p0, Lcom/mimax/ai/TerminalSessionStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "sessions"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    .line 85
    :catch_0
    move-exception v1

    :goto_4
    nop

    .line 86
    monitor-exit p0

    return-void

    .line 64
    .end local v0    # "all":Lorg/json/JSONArray;
    .end local p1    # "records":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/TerminalSessionStore$Record;>;"
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
