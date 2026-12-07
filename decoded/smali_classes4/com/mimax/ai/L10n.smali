.class final Lcom/mimax/ai/L10n;
.super Ljava/lang/Object;
.source "L10n.java"


# static fields
.field private static final PACK_ID:Ljava/lang/String; = "language_ar_en"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clearCache()V
    .locals 0

    .line 48
    return-void
.end method

.method static packInstalled(Landroid/content/Context;)Z
    .locals 9
    .param p0, "context"    # Landroid/content/Context;

    .line 21
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 22
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "extensions"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "language_ar_en"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "manifest.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    .local v1, "manifest":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long v2, v2, v5

    if-lez v2, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v5, 0x20000

    cmp-long v2, v2, v5

    if-lez v2, :cond_1

    goto :goto_3

    .line 29
    :cond_1
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .local v2, "input":Ljava/io/FileInputStream;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    long-to-int v3, v5

    new-array v3, v3, [B

    .line 31
    .local v3, "bytes":[B
    const/4 v5, 0x0

    .line 32
    .local v5, "offset":I
    :goto_0
    array-length v6, v3

    if-ge v5, v6, :cond_3

    .line 33
    array-length v6, v3

    sub-int/2addr v6, v5

    invoke-virtual {v2, v3, v5, v6}, Ljava/io/FileInputStream;->read([BII)I

    move-result v6

    .line 34
    .local v6, "count":I
    if-gez v6, :cond_2

    goto :goto_1

    .line 35
    :cond_2
    add-int/2addr v5, v6

    .line 36
    .end local v6    # "count":I
    goto :goto_0

    .line 37
    :cond_3
    :goto_1
    array-length v6, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v5, v6, :cond_4

    .line 40
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 37
    return v0

    .line 38
    :cond_4
    :try_start_3
    new-instance v6, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v3, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 39
    .local v6, "json":Lorg/json/JSONObject;
    const-string v7, "id"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 40
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 39
    return v4

    .line 29
    .end local v3    # "bytes":[B
    .end local v5    # "offset":I
    .end local v6    # "json":Lorg/json/JSONObject;
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v4

    :try_start_6
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "manifest":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    :goto_2
    throw v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 40
    .end local v2    # "input":Ljava/io/FileInputStream;
    .restart local v1    # "manifest":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    :catch_0
    move-exception v2

    .line 41
    .local v2, "ignored":Ljava/lang/Exception;
    return v0

    .line 27
    .end local v2    # "ignored":Ljava/lang/Exception;
    :cond_5
    :goto_3
    return v0
.end method
