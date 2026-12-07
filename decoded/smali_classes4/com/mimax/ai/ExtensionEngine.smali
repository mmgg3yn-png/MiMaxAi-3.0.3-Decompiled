.class public final Lcom/mimax/ai/ExtensionEngine;
.super Ljava/lang/Object;
.source "ExtensionEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/ExtensionEngine$Item;
    }
.end annotation


# static fields
.field public static final API_VERSION:I = 0x1

.field private static final MAX_FILES:I = 0x12c

.field private static final MAX_TOTAL:J = 0x1400000L


# instance fields
.field private final app:Landroid/content/Context;

.field private final root:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "c"    # Landroid/content/Context;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    .line 45
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "extensions"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    .line 46
    iget-object v0, p0, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 47
    :cond_0
    return-void
.end method

.method private applyTheme(Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 13
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    const-string v2, "resources/theme.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 155
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    const-string v3, "theme.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v1

    .line 156
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 157
    :cond_1
    invoke-static {v0}, Lcom/mimax/ai/ExtensionEngine;->readJson(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v1

    .line 158
    .local v1, "colors":Lorg/json/JSONObject;
    const/16 v2, 0xc

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "base"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "surface"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const/4 v3, 0x2

    const-string v6, "surface2"

    aput-object v6, v2, v3

    const/4 v3, 0x3

    const-string v6, "line"

    aput-object v6, v2, v3

    const/4 v3, 0x4

    const-string v6, "tx"

    aput-object v6, v2, v3

    const/4 v3, 0x5

    const-string v6, "mut"

    aput-object v6, v2, v3

    const/4 v3, 0x6

    const-string v6, "ac"

    aput-object v6, v2, v3

    const-string v3, "er"

    const/4 v6, 0x7

    aput-object v3, v2, v6

    const/16 v3, 0x8

    const-string v7, "b0"

    aput-object v7, v2, v3

    const/16 v3, 0x9

    const-string v7, "b1"

    aput-object v7, v2, v3

    const/16 v3, 0xa

    const-string v7, "b2"

    aput-object v7, v2, v3

    const/16 v3, 0xb

    const-string v7, "b3"

    aput-object v7, v2, v3

    .line 159
    .local v2, "keys":[Ljava/lang/String;
    array-length v3, v2

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v7, v2, v4

    .local v7, "k":Ljava/lang/String;
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 160
    const-string v8, ""

    invoke-virtual {v1, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 161
    .local v8, "v":Ljava/lang/String;
    const-string v9, "#[0-9a-fA-F]{6,8}"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 162
    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9

    .line 163
    .local v9, "parsed":J
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-ne v11, v6, :cond_2

    const-wide v11, 0xff000000L

    or-long/2addr v11, v9

    long-to-int v11, v11

    goto :goto_1

    :cond_2
    long-to-int v11, v9

    .line 164
    .local v11, "color":I
    :goto_1
    invoke-static {v7, v11}, Lcom/mimax/ai/Store;->setCc(Ljava/lang/String;I)V

    .line 159
    .end local v7    # "k":Ljava/lang/String;
    .end local v8    # "v":Ljava/lang/String;
    .end local v9    # "parsed":J
    .end local v11    # "color":I
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 167
    :cond_4
    const-string v3, "ccOn"

    invoke-static {v3, v5}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 168
    return-void
.end method

.method private static deleteTree(Ljava/io/File;)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;

    .line 212
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 213
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 214
    .local v0, "children":[Ljava/io/File;
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .local v3, "c":Ljava/io/File;
    invoke-static {v3}, Lcom/mimax/ai/ExtensionEngine;->deleteTree(Ljava/io/File;)V

    .end local v3    # "c":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 215
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 216
    :goto_1
    return-void

    .line 212
    .end local v0    # "children":[Ljava/io/File;
    :cond_2
    :goto_2
    return-void
.end method

.method private hasEnabledTheme()Z
    .locals 5

    .line 171
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionEngine;->list()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/ExtensionEngine$Item;

    .local v1, "i":Lcom/mimax/ai/ExtensionEngine$Item;
    iget-boolean v2, v1, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "theme"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    return v0

    .line 172
    .end local v1    # "i":Lcom/mimax/ai/ExtensionEngine$Item;
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static readJson(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 203
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x40000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    .line 204
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [B

    .line 205
    .local v0, "b":[B
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 206
    .local v1, "in":Ljava/io/FileInputStream;
    const/4 v2, 0x0

    .local v2, "p":I
    :goto_0
    :try_start_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .line 207
    .end local v2    # "p":I
    .end local v4    # "n":I
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 208
    .end local v1    # "in":Ljava/io/FileInputStream;
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 205
    .restart local v1    # "in":Ljava/io/FileInputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2

    .line 203
    .end local v0    # "b":[B
    .end local v1    # "in":Ljava/io/FileInputStream;
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0645\u0644\u0641 JSON \u0643\u0628\u064a\u0631 \u062c\u062f\u0627\u064b"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "manifest.json \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private resetTheme(Landroid/content/SharedPreferences;)V
    .locals 9
    .param p1, "prefs"    # Landroid/content/SharedPreferences;

    .line 188
    const-string v0, "snapshot_valid"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lcom/mimax/ai/Store;->clearCc()V

    return-void

    .line 189
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->clearCc()V

    .line 190
    const/16 v2, 0x11

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "base"

    aput-object v3, v2, v1

    const-string v3, "surface"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    const-string v4, "surface2"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "line"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "tx"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "mut"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "ac"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "er"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "b0"

    aput-object v4, v2, v3

    const/16 v3, 0x9

    const-string v4, "b1"

    aput-object v4, v2, v3

    const/16 v3, 0xa

    const-string v4, "b2"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "b3"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "bubU"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    const-string v4, "bubA"

    aput-object v4, v2, v3

    const/16 v3, 0xe

    const-string v4, "top"

    aput-object v4, v2, v3

    const/16 v3, 0xf

    const-string v4, "nav"

    aput-object v4, v2, v3

    const/16 v3, 0x10

    const-string v4, "glass"

    aput-object v4, v2, v3

    .line 191
    .local v2, "keys":[Ljava/lang/String;
    array-length v3, v2

    move v4, v1

    :goto_0
    const-string v5, "snapshot_cc_"

    if-ge v4, v3, :cond_2

    aget-object v6, v2, v4

    .line 192
    .local v6, "k":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "__NULL__"

    invoke-interface {p1, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 193
    .local v5, "value":Ljava/lang/String;
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "cc_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v5}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    .end local v5    # "value":Ljava/lang/String;
    .end local v6    # "k":Ljava/lang/String;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 195
    :cond_2
    const-string v3, "ccOn"

    const-string v4, "snapshot_ccOn"

    invoke-interface {p1, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-static {v3, v6}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 196
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 197
    .local v0, "edit":Landroid/content/SharedPreferences$Editor;
    array-length v3, v2

    :goto_1
    if-ge v1, v3, :cond_3

    aget-object v4, v2, v1

    .local v4, "k":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .end local v4    # "k":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 198
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 199
    return-void
.end method

.method private saveThemeSnapshot(Landroid/content/SharedPreferences;)V
    .locals 10
    .param p1, "prefs"    # Landroid/content/SharedPreferences;

    .line 176
    const-string v0, "snapshot_valid"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 177
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 178
    .local v2, "edit":Landroid/content/SharedPreferences$Editor;
    const-string v3, "ccOn"

    invoke-static {v3, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "snapshot_ccOn"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 179
    const/16 v3, 0x11

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "base"

    aput-object v4, v3, v1

    const-string v4, "surface"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    const-string v6, "surface2"

    aput-object v6, v3, v4

    const/4 v4, 0x3

    const-string v6, "line"

    aput-object v6, v3, v4

    const/4 v4, 0x4

    const-string v6, "tx"

    aput-object v6, v3, v4

    const/4 v4, 0x5

    const-string v6, "mut"

    aput-object v6, v3, v4

    const/4 v4, 0x6

    const-string v6, "ac"

    aput-object v6, v3, v4

    const/4 v4, 0x7

    const-string v6, "er"

    aput-object v6, v3, v4

    const/16 v4, 0x8

    const-string v6, "b0"

    aput-object v6, v3, v4

    const/16 v4, 0x9

    const-string v6, "b1"

    aput-object v6, v3, v4

    const/16 v4, 0xa

    const-string v6, "b2"

    aput-object v6, v3, v4

    const/16 v4, 0xb

    const-string v6, "b3"

    aput-object v6, v3, v4

    const/16 v4, 0xc

    const-string v6, "bubU"

    aput-object v6, v3, v4

    const/16 v4, 0xd

    const-string v6, "bubA"

    aput-object v6, v3, v4

    const/16 v4, 0xe

    const-string v6, "top"

    aput-object v6, v3, v4

    const/16 v4, 0xf

    const-string v6, "nav"

    aput-object v6, v3, v4

    const/16 v4, 0x10

    const-string v6, "glass"

    aput-object v6, v3, v4

    .line 180
    .local v3, "keys":[Ljava/lang/String;
    array-length v4, v3

    :goto_0
    if-ge v1, v4, :cond_2

    aget-object v6, v3, v1

    .line 181
    .local v6, "k":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "cc_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v8}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 182
    .local v7, "value":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "snapshot_cc_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    if-nez v7, :cond_1

    const-string v9, "__NULL__"

    goto :goto_1

    :cond_1
    move-object v9, v7

    :goto_1
    invoke-interface {v2, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 180
    .end local v6    # "k":Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 184
    :cond_2
    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 185
    return-void
.end method


# virtual methods
.method public applyEnabledThemes()V
    .locals 6

    .line 149
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionEngine;->list()Ljava/util/List;

    move-result-object v0

    .line 150
    .local v0, "all":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/ExtensionEngine$Item;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/ExtensionEngine$Item;

    .local v2, "i":Lcom/mimax/ai/ExtensionEngine$Item;
    iget-boolean v3, v2, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v4, "type"

    const-string v5, "theme"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    :try_start_0
    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionEngine;->applyTheme(Lcom/mimax/ai/ExtensionEngine$Item;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    goto :goto_0

    .line 151
    .end local v2    # "i":Lcom/mimax/ai/ExtensionEngine$Item;
    :cond_1
    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 141
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ExtensionEngine;->find(Ljava/lang/String;)Lcom/mimax/ai/ExtensionEngine$Item;

    move-result-object v0

    .local v0, "item":Lcom/mimax/ai/ExtensionEngine$Item;
    if-nez v0, :cond_0

    return-void

    .line 142
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    const-string v2, "mm_extensions"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 143
    .local v1, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enabled_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    iget-object v2, v0, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    invoke-static {v2}, Lcom/mimax/ai/ExtensionEngine;->deleteTree(Ljava/io/File;)V

    .line 145
    iget-object v2, v0, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "theme"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionEngine;->hasEnabledTheme()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionEngine;->resetTheme(Landroid/content/SharedPreferences;)V

    .line 146
    :cond_1
    return-void
.end method

.method public find(Ljava/lang/String;)Lcom/mimax/ai/ExtensionEngine$Item;
    .locals 3
    .param p1, "id"    # Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionEngine;->list()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/ExtensionEngine$Item;

    .local v1, "i":Lcom/mimax/ai/ExtensionEngine$Item;
    iget-object v2, v1, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .end local v1    # "i":Lcom/mimax/ai/ExtensionEngine$Item;
    :cond_0
    goto :goto_0

    .line 124
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRoot()Ljava/io/File;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    return-object v0
.end method

.method public install(Landroid/net/Uri;)Lcom/mimax/ai/ExtensionEngine$Item;
    .locals 20
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    move-object/from16 v1, p0

    const-string v0, "theme"

    const-string v2, "apiVersion"

    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ".install_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 72
    .local v3, "stage":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_15

    .line 73
    const-wide/16 v4, 0x0

    .local v4, "total":J
    const/4 v6, 0x0

    .line 74
    .local v6, "count":I
    :try_start_0
    iget-object v7, v1, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object/from16 v8, p1

    :try_start_1
    invoke-virtual {v7, v8}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 75
    .local v7, "raw":Ljava/io/InputStream;
    :try_start_2
    new-instance v9, Ljava/util/zip/ZipInputStream;

    invoke-direct {v9, v7}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    .line 76
    .local v9, "zip":Ljava/util/zip/ZipInputStream;
    if-eqz v7, :cond_13

    .line 78
    const/16 v10, 0x2000

    :try_start_3
    new-array v10, v10, [B
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 79
    .local v10, "buf":[B
    :goto_0
    :try_start_4
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v11

    move-object v12, v11

    .local v12, "e":Ljava/util/zip/ZipEntry;
    if-eqz v11, :cond_7

    .line 80
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0x5c

    const/16 v15, 0x2f

    invoke-virtual {v11, v14, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v11

    .line 82
    .local v11, "name":Ljava/lang/String;
    const-string v14, "/"

    invoke-virtual {v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_6

    const-string v14, "../"

    invoke-virtual {v11, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_6

    const-string v14, ".."

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_6

    const/16 v14, 0x3a

    invoke-virtual {v11, v14}, Ljava/lang/String;->indexOf(I)I

    move-result v14

    if-gez v14, :cond_6

    .line 84
    add-int/lit8 v6, v6, 0x1

    const/16 v14, 0x12c

    if-gt v6, v14, :cond_5

    .line 85
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v3, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 86
    .local v14, "out":Ljava/io/File;
    invoke-virtual {v14}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v15

    .line 87
    .local v15, "canonical":Ljava/lang/String;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    move-wide/from16 v16, v4

    .end local v4    # "total":J
    .local v16, "total":J
    :try_start_5
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 89
    invoke-virtual {v14}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    .local v4, "parent":Ljava/io/File;
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 90
    :cond_1
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 91
    .local v5, "fos":Ljava/io/FileOutputStream;
    :goto_1
    :try_start_6
    invoke-virtual {v9, v10}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move/from16 v18, v13

    move-object/from16 v19, v4

    .end local v4    # "parent":Ljava/io/File;
    .local v18, "n":I
    .local v19, "parent":Ljava/io/File;
    const/4 v4, -0x1

    if-eq v13, v4, :cond_3

    .line 92
    move-object v13, v12

    move/from16 v4, v18

    move-object/from16 v18, v11

    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .local v4, "n":I
    .local v13, "e":Ljava/util/zip/ZipEntry;
    .local v18, "name":Ljava/lang/String;
    int-to-long v11, v4

    add-long v16, v16, v11

    const-wide/32 v11, 0x1400000

    cmp-long v11, v16, v11

    if-gtz v11, :cond_2

    .line 93
    const/4 v11, 0x0

    :try_start_7
    invoke-virtual {v5, v10, v11, v4}, Ljava/io/FileOutputStream;->write([BII)V

    move-object v12, v13

    move-object/from16 v11, v18

    move-object/from16 v4, v19

    goto :goto_1

    .line 90
    .end local v4    # "n":I
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_2

    .line 92
    .restart local v4    # "n":I
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u062d\u062c\u0645 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u064a\u062a\u062c\u0627\u0648\u0632 20 \u0645\u064a\u063a\u0627\u0628\u0627\u064a\u062a"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "buf":[B
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v14    # "out":Ljava/io/File;
    .end local v15    # "canonical":Ljava/lang/String;
    .end local v16    # "total":J
    .end local v18    # "name":Ljava/lang/String;
    .end local v19    # "parent":Ljava/io/File;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 91
    .end local v4    # "n":I
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v5    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "buf":[B
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v14    # "out":Ljava/io/File;
    .restart local v15    # "canonical":Ljava/lang/String;
    .restart local v16    # "total":J
    .local v18, "n":I
    .restart local v19    # "parent":Ljava/io/File;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_3
    move-object v13, v12

    move/from16 v4, v18

    move-object/from16 v18, v11

    .line 95
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .local v18, "name":Ljava/lang/String;
    :try_start_8
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 96
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 97
    .end local v14    # "out":Ljava/io/File;
    .end local v15    # "canonical":Ljava/lang/String;
    .end local v18    # "name":Ljava/lang/String;
    .end local v19    # "parent":Ljava/io/File;
    move-wide/from16 v4, v16

    goto/16 :goto_0

    .line 90
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .local v4, "parent":Ljava/io/File;
    .restart local v5    # "fos":Ljava/io/FileOutputStream;
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v14    # "out":Ljava/io/File;
    .restart local v15    # "canonical":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v19, v4

    move-object/from16 v18, v11

    move-object v13, v12

    move-object v2, v0

    .end local v4    # "parent":Ljava/io/File;
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v18    # "name":Ljava/lang/String;
    .restart local v19    # "parent":Ljava/io/File;
    :goto_2
    :try_start_9
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v4, v0

    :try_start_a
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_3
    throw v2

    .line 88
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v18    # "name":Ljava/lang/String;
    .end local v19    # "parent":Ljava/io/File;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_4
    move-object/from16 v18, v11

    move-object v13, v12

    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v18    # "name":Ljava/lang/String;
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0645\u0633\u0627\u0631 \u0645\u0644\u0641 \u063a\u064a\u0631 \u0622\u0645\u0646"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 84
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v14    # "out":Ljava/io/File;
    .end local v15    # "canonical":Ljava/lang/String;
    .end local v18    # "name":Ljava/lang/String;
    .restart local v3    # "stage":Ljava/io/File;
    .local v4, "total":J
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_5
    move-wide/from16 v16, v4

    move-object/from16 v18, v11

    move-object v13, v12

    .end local v4    # "total":J
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "total":J
    .restart local v18    # "name":Ljava/lang/String;
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0639\u062f\u062f \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 82
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v18    # "name":Ljava/lang/String;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_6
    move-wide/from16 v16, v4

    move-object/from16 v18, v11

    move-object v13, v12

    .line 83
    .end local v4    # "total":J
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "total":J
    .restart local v18    # "name":Ljava/lang/String;
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0645\u0633\u0627\u0631 \u063a\u064a\u0631 \u0622\u0645\u0646 \u062f\u0627\u062e\u0644 \u0627\u0644\u062d\u0632\u0645\u0629"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 98
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .end local v18    # "name":Ljava/lang/String;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_7
    move-wide/from16 v16, v4

    move-object v13, v12

    .end local v4    # "total":J
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v16    # "total":J
    new-instance v4, Ljava/io/File;

    const-string v5, "manifest.json"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/mimax/ai/ExtensionEngine;->readJson(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v4

    .line 99
    .local v4, "m":Lorg/json/JSONObject;
    const-string v5, "id"

    const-string v11, ""

    invoke-virtual {v4, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 100
    .local v5, "id":Ljava/lang/String;
    const-string v11, "[a-zA-Z0-9._-]{3,64}"

    invoke-virtual {v5, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_12

    .line 101
    const/4 v11, 0x0

    invoke-virtual {v4, v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    const/4 v14, 0x1

    if-gt v12, v14, :cond_11

    .line 102
    invoke-virtual {v4, v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lt v2, v14, :cond_10

    .line 103
    const-string v2, "type"

    invoke-virtual {v4, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 104
    .local v2, "type":Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    const-string v11, "ui"

    if-nez v0, :cond_9

    :try_start_b
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_4

    :cond_8
    new-instance v0, Ljava/lang/Exception;

    const-string v11, "\u0646\u0648\u0639 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-direct {v0, v11}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 105
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_9
    :goto_4
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 106
    new-instance v0, Ljava/io/File;

    const-string v11, "app/screen.json"

    invoke-direct {v0, v3, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    .local v0, "screen":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v11

    const-wide/32 v14, 0x40000

    cmp-long v11, v11, v14

    if-gtz v11, :cond_b

    .line 108
    invoke-static {v0}, Lcom/mimax/ai/ExtensionEngine;->readJson(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v11

    .line 109
    .local v11, "spec":Lorg/json/JSONObject;
    const-string v12, "components"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 110
    .local v12, "components":Lorg/json/JSONArray;
    if-eqz v12, :cond_a

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/16 v15, 0x28

    if-gt v14, v15, :cond_a

    goto :goto_5

    :cond_a
    new-instance v14, Ljava/lang/Exception;

    const-string v15, "\u0645\u0643\u0648\u0646\u0627\u062a \u0634\u0627\u0634\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    invoke-direct {v14, v15}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v14

    .line 107
    .end local v11    # "spec":Lorg/json/JSONObject;
    .end local v12    # "components":Lorg/json/JSONArray;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_b
    new-instance v11, Ljava/lang/Exception;

    const-string v12, "\u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0648\u0627\u062c\u0647\u0629 \u062a\u062d\u062a\u0627\u062c app/screen.json \u0635\u0627\u0644\u062d\u0627\u064b"

    invoke-direct {v11, v12}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v11

    .line 112
    .end local v0    # "screen":Ljava/io/File;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_c
    :goto_5
    new-instance v0, Ljava/io/File;

    iget-object v11, v1, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    invoke-direct {v0, v11, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    .local v0, "target":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_f

    .line 114
    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_e

    .line 115
    iget-object v11, v1, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    const-string v12, "mm_extensions"

    const/4 v14, 0x0

    invoke-virtual {v11, v12, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "enabled_"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    invoke-interface {v11, v12, v14}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 116
    invoke-virtual {v1, v5}, Lcom/mimax/ai/ExtensionEngine;->find(Ljava/lang/String;)Lcom/mimax/ai/ExtensionEngine$Item;

    move-result-object v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 117
    :try_start_c
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    if-eqz v7, :cond_d

    :try_start_d
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0

    goto :goto_6

    .end local v0    # "target":Ljava/io/File;
    .end local v2    # "type":Ljava/lang/String;
    .end local v4    # "m":Lorg/json/JSONObject;
    .end local v5    # "id":Ljava/lang/String;
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "buf":[B
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    :catch_0
    move-exception v0

    move-wide/from16 v4, v16

    goto/16 :goto_b

    .line 116
    .restart local v0    # "target":Ljava/io/File;
    .restart local v2    # "type":Ljava/lang/String;
    .restart local v4    # "m":Lorg/json/JSONObject;
    .restart local v5    # "id":Ljava/lang/String;
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "buf":[B
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    :cond_d
    :goto_6
    return-object v11

    .line 74
    .end local v0    # "target":Ljava/io/File;
    .end local v2    # "type":Ljava/lang/String;
    .end local v4    # "m":Lorg/json/JSONObject;
    .end local v5    # "id":Ljava/lang/String;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v10    # "buf":[B
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    :catchall_3
    move-exception v0

    move-object v2, v0

    move-wide/from16 v4, v16

    goto :goto_9

    .line 114
    .restart local v0    # "target":Ljava/io/File;
    .restart local v2    # "type":Ljava/lang/String;
    .restart local v4    # "m":Lorg/json/JSONObject;
    .restart local v5    # "id":Ljava/lang/String;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v10    # "buf":[B
    .restart local v13    # "e":Ljava/util/zip/ZipEntry;
    :cond_e
    :try_start_e
    new-instance v11, Ljava/lang/Exception;

    const-string v12, "\u062a\u0639\u0630\u0631 \u0627\u0639\u062a\u0645\u0627\u062f \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {v11, v12}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v11

    .line 113
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_f
    new-instance v11, Ljava/lang/Exception;

    const-string v12, "\u0647\u0630\u0647 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0645\u062b\u0628\u062a\u0629 \u0628\u0627\u0644\u0641\u0639\u0644. \u0627\u062d\u0630\u0641 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629 \u0623\u0648 \u0627\u0633\u062a\u062e\u062f\u0645 \u0645\u0639\u0631\u0651\u0641\u0627\u064b \u0645\u062e\u062a\u0644\u0641\u0627\u064b."

    invoke-direct {v11, v12}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v11

    .line 102
    .end local v0    # "target":Ljava/io/File;
    .end local v2    # "type":Ljava/lang/String;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_10
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "apiVersion \u0645\u0641\u0642\u0648\u062f \u0623\u0648 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 101
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_11
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062a\u062d\u062a\u0627\u062c \u0625\u0635\u062f\u0627\u0631 API \u0623\u062d\u062f\u062b"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 100
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_12
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0645\u0639\u0631\u0651\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v16    # "total":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 74
    .end local v4    # "m":Lorg/json/JSONObject;
    .end local v5    # "id":Ljava/lang/String;
    .end local v10    # "buf":[B
    .end local v13    # "e":Ljava/util/zip/ZipEntry;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v16    # "total":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_4
    move-exception v0

    move-object v2, v0

    move-wide/from16 v4, v16

    goto :goto_7

    .end local v16    # "total":J
    .local v4, "total":J
    :catchall_5
    move-exception v0

    move-wide/from16 v16, v4

    move-object v2, v0

    .end local v4    # "total":J
    .restart local v16    # "total":J
    goto :goto_7

    .end local v16    # "total":J
    .restart local v4    # "total":J
    :catchall_6
    move-exception v0

    move-object v2, v0

    goto :goto_7

    .line 76
    :cond_13
    :try_start_f
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0645\u0644\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 74
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :goto_7
    :try_start_10
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception v0

    move-object v10, v0

    :try_start_11
    invoke-virtual {v2, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local v7    # "raw":Ljava/io/InputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_8
    throw v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .end local v9    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local v7    # "raw":Ljava/io/InputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_8
    move-exception v0

    move-object v2, v0

    :goto_9
    if-eqz v7, :cond_14

    :try_start_12
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    goto :goto_a

    :catchall_9
    move-exception v0

    move-object v9, v0

    :try_start_13
    invoke-virtual {v2, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "stage":Ljava/io/File;
    .end local v4    # "total":J
    .end local v6    # "count":I
    .end local p1    # "uri":Landroid/net/Uri;
    :cond_14
    :goto_a
    throw v2
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_1

    .line 117
    .end local v7    # "raw":Ljava/io/InputStream;
    .restart local v3    # "stage":Ljava/io/File;
    .restart local v4    # "total":J
    .restart local v6    # "count":I
    .restart local p1    # "uri":Landroid/net/Uri;
    :catch_1
    move-exception v0

    goto :goto_b

    :catch_2
    move-exception v0

    move-object/from16 v8, p1

    .line 118
    .local v0, "ex":Ljava/lang/Exception;
    :goto_b
    invoke-static {v3}, Lcom/mimax/ai/ExtensionEngine;->deleteTree(Ljava/io/File;)V

    throw v0

    .line 72
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v4    # "total":J
    .end local v6    # "count":I
    :cond_15
    move-object/from16 v8, p1

    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0627\u0644\u062a\u062b\u0628\u064a\u062a"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public list()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimax/ai/ExtensionEngine$Item;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    .local v0, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/ExtensionEngine$Item;>;"
    iget-object v1, p0, Lcom/mimax/ai/ExtensionEngine;->root:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 54
    .local v1, "dirs":[Ljava/io/File;
    if-nez v1, :cond_0

    return-object v0

    .line 55
    :cond_0
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    .line 56
    .local v5, "d":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 57
    :cond_1
    new-instance v6, Ljava/io/File;

    const-string v7, "manifest.json"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    .local v6, "mf":Ljava/io/File;
    :try_start_0
    invoke-static {v6}, Lcom/mimax/ai/ExtensionEngine;->readJson(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v7

    .line 60
    .local v7, "m":Lorg/json/JSONObject;
    const-string v8, "apiVersion"

    invoke-virtual {v7, v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    const/4 v9, 0x1

    if-le v8, v9, :cond_2

    goto :goto_1

    .line 61
    :cond_2
    new-instance v8, Lcom/mimax/ai/ExtensionEngine$Item;

    iget-object v9, p0, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    const-string v10, "mm_extensions"

    invoke-virtual {v9, v10, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "enabled_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "id"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    invoke-direct {v8, v5, v7, v9}, Lcom/mimax/ai/ExtensionEngine$Item;-><init>(Ljava/io/File;Lorg/json/JSONObject;Z)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    nop

    .end local v7    # "m":Lorg/json/JSONObject;
    goto :goto_1

    :catch_0
    move-exception v7

    .line 55
    .end local v5    # "d":Ljava/io/File;
    .end local v6    # "mf":Ljava/io/File;
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 64
    :cond_3
    new-instance v2, Lcom/mimax/ai/ExtensionEngine$1;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ExtensionEngine$1;-><init>(Lcom/mimax/ai/ExtensionEngine;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 67
    return-object v0
.end method

.method public setEnabled(Ljava/lang/String;Z)V
    .locals 11
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ExtensionEngine;->find(Ljava/lang/String;)Lcom/mimax/ai/ExtensionEngine$Item;

    move-result-object v0

    .local v0, "item":Lcom/mimax/ai/ExtensionEngine$Item;
    if-eqz v0, :cond_4

    .line 129
    iget-object v1, p0, Lcom/mimax/ai/ExtensionEngine;->app:Landroid/content/Context;

    const-string v2, "mm_extensions"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 130
    .local v1, "prefs":Landroid/content/SharedPreferences;
    const-string v2, "enabled_"

    const-string v4, "type"

    const-string v5, "theme"

    if-eqz p2, :cond_1

    iget-object v6, v0, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 131
    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionEngine;->saveThemeSnapshot(Landroid/content/SharedPreferences;)V

    .line 132
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionEngine;->list()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mimax/ai/ExtensionEngine$Item;

    .local v7, "other":Lcom/mimax/ai/ExtensionEngine$Item;
    iget-object v8, v7, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    iget-object v8, v7, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 133
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v7, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 132
    .end local v7    # "other":Lcom/mimax/ai/ExtensionEngine$Item;
    :cond_0
    goto :goto_0

    .line 135
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 136
    if-eqz p2, :cond_2

    iget-object v2, v0, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionEngine;->applyTheme(Lcom/mimax/ai/ExtensionEngine$Item;)V

    goto :goto_1

    .line 137
    :cond_2
    if-nez p2, :cond_3

    iget-object v2, v0, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionEngine;->hasEnabledTheme()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionEngine;->resetTheme(Landroid/content/SharedPreferences;)V

    .line 138
    :cond_3
    :goto_1
    return-void

    .line 128
    .end local v1    # "prefs":Landroid/content/SharedPreferences;
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f\u0629"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method
