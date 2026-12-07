.class public final Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;
.super Ljava/lang/Object;
.source "ExtensionScriptRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/ExtensionScriptRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PluginApi"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final data:Ljava/io/File;

.field private final id:Ljava/lang/String;

.field private final selected:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V
    .locals 4
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "extensionId"    # Ljava/lang/String;
    .param p3, "selectedFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->id:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    .line 91
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->id:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "data"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->data:Ljava/io/File;

    .line 92
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->data:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->data:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Cannot create extension data directory"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_1
    :goto_0
    return-void
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .param p0, "from"    # Ljava/io/File;
    .param p1, "to"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 372
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 373
    .local v0, "in":Ljava/io/FileInputStream;
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 375
    .local v1, "out":Ljava/io/FileOutputStream;
    const/16 v2, 0x2000

    :try_start_0
    new-array v2, v2, [B

    .line 377
    .local v2, "b":[B
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 378
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 379
    .end local v2    # "b":[B
    .end local v4    # "n":I
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 380
    return-void

    .line 379
    :catchall_0
    move-exception v2

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v2
.end method

.method private currentColors()[I
    .locals 3

    .line 363
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 364
    .local v0, "t":Lcom/mimax/ai/Theme;
    iget v1, v0, Lcom/mimax/ai/Theme;->surface:I

    iget v2, v0, Lcom/mimax/ai/Theme;->tx:I

    filled-new-array {v1, v2}, [I

    move-result-object v1

    return-object v1
.end method

.method private dataFile(Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 354
    if-eqz p1, :cond_1

    const-string v0, "[A-Za-z0-9._-]{1,80}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 356
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->data:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 357
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->data:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 359
    return-object v0

    .line 358
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Invalid data path"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 355
    .end local v0    # "f":Ljava/io/File;
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Invalid data filename"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 368
    int-to-float v0, p1

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private static limit(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "max"    # I

    .line 383
    if-nez p0, :cond_0

    const-string v0, ""

    return-object v0

    .line 384
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method private require(Ljava/lang/String;)V
    .locals 3
    .param p1, "permission"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 349
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->id:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mimax/ai/ExtensionState;->permissionGranted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 351
    return-void

    .line 350
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Permission required: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (enable it in Extension Manager)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private runUiAction(Ljava/lang/String;)V
    .locals 3
    .param p1, "action"    # Ljava/lang/String;

    .line 248
    if-nez p1, :cond_0

    return-void

    .line 249
    :cond_0
    const-string v0, "toast:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 250
    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 251
    :cond_1
    const-string v0, "tool:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 252
    const/4 v0, 0x5

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->openTool(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 253
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "\u062a\u0639\u0630\u0631 \u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0625\u062c\u0631\u0627\u0621"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->showMessage(Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_0

    .line 254
    :cond_2
    const-string v0, "message:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 255
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->showMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 257
    :cond_3
    const-string v0, "\u0625\u062c\u0631\u0627\u0621 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->toast(Ljava/lang/String;)V

    .line 259
    :goto_0
    return-void
.end method


# virtual methods
.method public applyTheme(Ljava/lang/String;)V
    .locals 14
    .param p1, "json"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 138
    const-string v0, "theme_control"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 139
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1000

    if-gt v0, v1, :cond_5

    .line 140
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 141
    .local v0, "colors":Lorg/json/JSONObject;
    const/16 v1, 0xc

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "base"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "surface"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "surface2"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "line"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "tx"

    aput-object v5, v1, v2

    const/4 v2, 0x5

    const-string v5, "mut"

    aput-object v5, v1, v2

    const/4 v2, 0x6

    const-string v5, "ac"

    aput-object v5, v1, v2

    const-string v2, "er"

    const/4 v5, 0x7

    aput-object v2, v1, v5

    const-string v2, "b0"

    const/16 v6, 0x8

    aput-object v2, v1, v6

    const/16 v2, 0x9

    const-string v7, "b1"

    aput-object v7, v1, v2

    const/16 v2, 0xa

    const-string v7, "b2"

    aput-object v7, v1, v2

    const/16 v2, 0xb

    const-string v7, "b3"

    aput-object v7, v1, v2

    .line 142
    .local v1, "keys":[Ljava/lang/String;
    const/4 v2, 0x0

    .line 143
    .local v2, "applied":I
    array-length v7, v1

    :goto_0
    if-ge v3, v7, :cond_3

    aget-object v8, v1, v3

    .line 144
    .local v8, "key":Ljava/lang/String;
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_0

    goto :goto_2

    .line 145
    :cond_0
    const-string v9, ""

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 146
    .local v9, "value":Ljava/lang/String;
    const-string v10, "#[0-9A-Fa-f]{6}([0-9A-Fa-f]{2})?"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 148
    invoke-virtual {v9, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x10

    invoke-static {v10, v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v10

    .line 149
    .local v10, "parsed":J
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v12, v5, :cond_1

    const-wide v12, 0xff000000L

    or-long/2addr v12, v10

    long-to-int v12, v12

    goto :goto_1

    :cond_1
    long-to-int v12, v10

    .line 150
    .local v12, "color":I
    :goto_1
    invoke-static {v8, v12}, Lcom/mimax/ai/Store;->setCc(Ljava/lang/String;I)V

    .line 151
    add-int/lit8 v2, v2, 0x1

    .line 143
    .end local v8    # "key":Ljava/lang/String;
    .end local v9    # "value":Ljava/lang/String;
    .end local v10    # "parsed":J
    .end local v12    # "color":I
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 147
    .restart local v8    # "key":Ljava/lang/String;
    .restart local v9    # "value":Ljava/lang/String;
    :cond_2
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid color for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 153
    .end local v8    # "key":Ljava/lang/String;
    .end local v9    # "value":Ljava/lang/String;
    :cond_3
    if-lt v2, v6, :cond_4

    .line 154
    const-string v3, "ccOn"

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 155
    iget-object v3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v4, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 158
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Applied custom theme ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " colors)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->log(Ljava/lang/String;)V

    .line 159
    return-void

    .line 153
    :cond_4
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "Theme must include the 8 core colors"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 139
    .end local v0    # "colors":Lorg/json/JSONObject;
    .end local v1    # "keys":[Ljava/lang/String;
    .end local v2    # "applied":I
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Invalid theme data"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getApiVersion()Ljava/lang/String;
    .locals 1

    .line 95
    const-string v0, "2.0"

    return-object v0
.end method

.method public getAppInfo()Ljava/lang/String;
    .locals 3

    .line 101
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 103
    .local v0, "o":Lorg/json/JSONObject;
    :try_start_0
    const-string v1, "name"

    const-string v2, "Mi_Max Ai"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 104
    const-string v1, "version"

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->getAppVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 105
    const-string v1, "androidSdk"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 106
    const-string v1, "api"

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->getApiVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 107
    const-string v1, "extensionId"

    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 108
    :catch_0
    move-exception v1

    :goto_0
    nop

    .line 109
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getAppSetting(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    const-string v0, "app_settings"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 171
    const-string v0, "model"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 172
    :cond_0
    const-string v0, "audioModel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/mimax/ai/Store;->audioModel()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 173
    :cond_1
    const-string v0, "temp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/mimax/ai/Store;->temp()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 174
    :cond_2
    const-string v0, "prompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/mimax/ai/Store;->prompt()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 175
    :cond_3
    const-string v0, "style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/mimax/ai/Store;->style()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 176
    :cond_4
    const-string v0, "theme"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 177
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setting is not exposed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAppVersion()Ljava/lang/String;
    .locals 1

    .line 96
    const-string v0, "3.0.3"

    return-object v0
.end method

.method public getSelectedFileName()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public hasSelectedFile()Z
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$applyTheme$0$com-mimax-ai-ExtensionScriptRuntime$PluginApi()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    .line 157
    :cond_0
    return-void
.end method

.method synthetic lambda$openTool$4$com-mimax-ai-ExtensionScriptRuntime$PluginApi(Ljava/lang/String;)V
    .locals 4
    .param p1, "tool"    # Ljava/lang/String;

    .line 268
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 269
    :cond_0
    const/4 v0, 0x0

    .line 270
    .local v0, "target":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v1, "logo_bin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_1
    const-string v1, "pc_bridge"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_2
    const-string v1, "browser"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_3
    const-string v1, "agent"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_4
    const-string v1, "home"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_5
    const-string v1, "terminal"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_6
    const-string v1, "backup"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x7

    goto :goto_1

    :sswitch_7
    const-string v1, "capabilities"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_8
    const-string v1, "extensions"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    goto :goto_2

    .line 279
    :pswitch_0
    const-class v0, Lcom/mimax/ai/RemotePcActivity;

    goto :goto_2

    .line 278
    :pswitch_1
    const-class v0, Lcom/mimax/ai/BackupActivity;

    goto :goto_2

    .line 277
    :pswitch_2
    const-class v0, Lcom/mimax/ai/CapabilityActivity;

    goto :goto_2

    .line 276
    :pswitch_3
    const-class v0, Lcom/mimax/ai/AgentActivity;

    goto :goto_2

    .line 275
    :pswitch_4
    const-class v0, Lcom/mimax/ai/BrowserActivity;

    goto :goto_2

    .line 274
    :pswitch_5
    const-class v0, Lcom/mimax/ai/TerminalActivity;

    goto :goto_2

    .line 273
    :pswitch_6
    const-class v0, Lcom/mimax/ai/LogoBinExtractorActivity;

    goto :goto_2

    .line 272
    :pswitch_7
    const-class v0, Lcom/mimax/ai/ExtensionManagerActivity;

    goto :goto_2

    .line 271
    :pswitch_8
    const-class v0, Lcom/mimax/ai/MainActivity;

    .line 281
    :goto_2
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 282
    :cond_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6bd993ec -> :sswitch_8
        -0x58aaf04a -> :sswitch_7
        -0x533f8a3e -> :sswitch_6
        -0x46686d84 -> :sswitch_5
        0x30f4df -> :sswitch_4
        0x5874305 -> :sswitch_3
        0x8ff2b28 -> :sswitch_2
        0x59278b55 -> :sswitch_1
        0x78dea473 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic lambda$resetTheme$1$com-mimax-ai-ExtensionScriptRuntime$PluginApi()V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showMessage$6$com-mimax-ai-ExtensionScriptRuntime$PluginApi(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "m"    # Ljava/lang/String;

    .line 339
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 340
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 341
    :cond_0
    return-void
.end method

.method synthetic lambda$showUi$2$com-mimax-ai-ExtensionScriptRuntime$PluginApi(Ljava/lang/String;Landroid/view/View;)V
    .locals 0
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 231
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->runUiAction(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showUi$3$com-mimax-ai-ExtensionScriptRuntime$PluginApi(Lorg/json/JSONArray;Lorg/json/JSONObject;)V
    .locals 16
    .param p1, "items"    # Lorg/json/JSONArray;
    .param p2, "spec"    # Lorg/json/JSONObject;

    .line 212
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 213
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->currentColors()[I

    move-result-object v1

    .line 214
    .local v1, "colors":[I
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    .local v2, "body":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    const/16 v4, 0x12

    invoke-direct {v0, v4}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-direct {v0, v6}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v4

    invoke-direct {v0, v6}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 217
    const/4 v4, 0x0

    aget v5, v1, v4

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 218
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v6, v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 219
    .local v5, "scroll":Landroid/widget/ScrollView;
    invoke-virtual {v5, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 220
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 221
    move-object/from16 v7, p1

    invoke-virtual {v7, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 222
    .local v8, "item":Lorg/json/JSONObject;
    if-nez v8, :cond_1

    goto :goto_1

    .line 223
    :cond_1
    const-string v9, "type"

    const-string v10, "text"

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 224
    .local v9, "type":Ljava/lang/String;
    const-string v11, ""

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v12, 0x4b0

    invoke-static {v10, v12}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    .line 225
    .local v10, "label":Ljava/lang/String;
    const-string v12, "button"

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 226
    new-instance v12, Landroid/widget/Button;

    iget-object v13, v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v12, v13}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 227
    .local v12, "button":Landroid/widget/Button;
    invoke-virtual {v12, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 228
    invoke-virtual {v12, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 229
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x30

    invoke-direct {v0, v14}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v14

    const/4 v15, -0x1

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    const-string v13, "action"

    invoke-virtual {v8, v13, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 231
    .local v11, "action":Ljava/lang/String;
    new-instance v13, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda2;

    invoke-direct {v13, v0, v11}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    .end local v11    # "action":Ljava/lang/String;
    .end local v12    # "button":Landroid/widget/Button;
    goto :goto_1

    .line 233
    :cond_2
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 234
    .local v11, "text":Landroid/widget/TextView;
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    aget v12, v1, v3

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 237
    const/4 v12, 0x4

    invoke-direct {v0, v12}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v13

    const/16 v14, 0x8

    invoke-direct {v0, v14}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v15

    invoke-direct {v0, v12}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v12

    invoke-direct {v0, v14}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dp(I)I

    move-result v14

    invoke-virtual {v11, v13, v15, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 238
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    .end local v8    # "item":Lorg/json/JSONObject;
    .end local v9    # "type":Ljava/lang/String;
    .end local v10    # "label":Ljava/lang/String;
    .end local v11    # "text":Landroid/widget/TextView;
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_3
    move-object/from16 v7, p1

    .line 241
    .end local v6    # "i":I
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 242
    const-string v4, "title"

    const-string v6, "\u0625\u0636\u0627\u0641\u0629 Mi_Max"

    move-object/from16 v8, p2

    invoke-virtual {v8, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x50

    invoke-static {v4, v6}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 243
    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 244
    return-void
.end method

.method synthetic lambda$toast$5$com-mimax-ai-ExtensionScriptRuntime$PluginApi(Ljava/lang/String;)V
    .locals 2
    .param p1, "safe"    # Ljava/lang/String;

    .line 333
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public listExtensions()Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 286
    const-string v0, "version"

    const-string v1, "name"

    const-string v2, "id"

    const-string v3, "manage_extensions"

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 287
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 288
    .local v3, "out":Lorg/json/JSONArray;
    iget-object v4, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 289
    .local v4, "dirs":[Ljava/io/File;
    if-eqz v4, :cond_3

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 290
    .local v7, "dir":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    .line 291
    :cond_0
    new-instance v8, Ljava/io/File;

    const-string v9, "manifest.json"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 292
    .local v8, "mf":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/32 v11, 0x20000

    cmp-long v9, v9, v11

    if-lez v9, :cond_1

    goto :goto_1

    .line 294
    :cond_1
    :try_start_0
    new-instance v9, Lorg/json/JSONObject;

    new-instance v10, Ljava/lang/String;

    const/high16 v11, 0x20000

    invoke-static {v8, v11}, Lcom/mimax/ai/ExtensionScriptRuntime;->access$000(Ljava/io/File;I)[B

    move-result-object v11

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v11, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v9, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 295
    .local v9, "m":Lorg/json/JSONObject;
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 296
    .local v10, "item":Lorg/json/JSONObject;
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 297
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 298
    const-string v11, ""

    invoke-virtual {v9, v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 299
    const-string v11, "enabled"

    iget-object v12, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lcom/mimax/ai/ExtensionState;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v12

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 300
    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 301
    nop

    .end local v9    # "m":Lorg/json/JSONObject;
    .end local v10    # "item":Lorg/json/JSONObject;
    goto :goto_1

    :catch_0
    move-exception v9

    .line 289
    .end local v7    # "dir":Ljava/io/File;
    .end local v8    # "mf":Ljava/io/File;
    :cond_2
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 303
    :cond_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public log(Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;

    .line 345
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->id:Ljava/lang/String;

    const/16 v2, 0x3e8

    invoke-static {p1, v2}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    return-void
.end method

.method public openTool(Ljava/lang/String;)V
    .locals 6
    .param p1, "tool"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 262
    const-string v0, "app_navigation"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 263
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "home"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "extensions"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, "logo_bin"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "terminal"

    aput-object v3, v0, v1

    const/4 v1, 0x4

    const-string v3, "browser"

    aput-object v3, v0, v1

    const/4 v1, 0x5

    const-string v3, "agent"

    aput-object v3, v0, v1

    const/4 v1, 0x6

    const-string v3, "capabilities"

    aput-object v3, v0, v1

    const/4 v1, 0x7

    const-string v3, "backup"

    aput-object v3, v0, v1

    const/16 v1, 0x8

    const-string v3, "pc_bridge"

    aput-object v3, v0, v1

    .line 264
    .local v0, "allowed":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 265
    .local v1, "ok":Z
    array-length v3, v0

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v4, v0, v2

    .local v4, "name":Ljava/lang/String;
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v1, 0x1

    .end local v4    # "name":Ljava/lang/String;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 266
    :cond_1
    if-eqz v1, :cond_2

    .line 267
    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 283
    return-void

    .line 266
    :cond_2
    new-instance v2, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Tool is not available: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public readData(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 317
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 318
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, ""

    return-object v1

    .line 319
    :cond_0
    new-instance v1, Ljava/lang/String;

    const/high16 v2, 0x100000

    invoke-static {v0, v2}, Lcom/mimax/ai/ExtensionScriptRuntime;->access$000(Ljava/io/File;I)[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1
.end method

.method public readSelectedText()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    const-string v0, "read_selected_file"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 114
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->hasSelectedFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    const/high16 v2, 0x100000

    invoke-static {v1, v2}, Lcom/mimax/ai/ExtensionScriptRuntime;->access$000(Ljava/io/File;I)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 114
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "No selected file"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public resetTheme()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 162
    const-string v0, "theme_control"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 163
    invoke-static {}, Lcom/mimax/ai/Store;->clearCc()V

    .line 164
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 165
    const-string v0, "Reset custom theme"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->log(Ljava/lang/String;)V

    .line 166
    return-void
.end method

.method public setAppSetting(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    const-string v0, "app_settings"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 182
    if-eqz p2, :cond_a

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x2ee0

    if-gt v0, v1, :cond_a

    .line 183
    const-string v0, "model"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "audioModel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 186
    :cond_0
    const-string v0, "temp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 187
    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 188
    .local v1, "v":D
    const-wide/16 v3, 0x0

    cmpg-double v3, v1, v3

    if-ltz v3, :cond_1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    cmpl-double v3, v1, v3

    if-gtz v3, :cond_1

    .line 189
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    .end local v1    # "v":D
    goto/16 :goto_1

    .line 188
    .restart local v1    # "v":D
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "Temperature must be between 0 and 2"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 190
    .end local v1    # "v":D
    :cond_2
    const-string v0, "prompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 191
    invoke-static {p2}, Lcom/mimax/ai/Store;->setPrompt(Ljava/lang/String;)V

    goto :goto_1

    .line 192
    :cond_3
    const-string v0, "style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 193
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 194
    .local v0, "v":I
    if-ltz v0, :cond_4

    const/4 v1, 0x2

    if-gt v0, v1, :cond_4

    .line 195
    invoke-static {v0}, Lcom/mimax/ai/Store;->setStyle(I)V

    .line 196
    .end local v0    # "v":I
    goto :goto_1

    .line 194
    .restart local v0    # "v":I
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Invalid style"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 196
    .end local v0    # "v":I
    :cond_5
    const-string v0, "theme"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 197
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 198
    .restart local v0    # "v":I
    if-ltz v0, :cond_6

    sget-object v1, Lcom/mimax/ai/Theme;->ALL:[Lcom/mimax/ai/Theme;

    array-length v1, v1

    if-ge v0, v1, :cond_6

    .line 199
    invoke-static {v0}, Lcom/mimax/ai/Store;->setTheme(I)V

    .line 200
    .end local v0    # "v":I
    goto :goto_1

    .line 198
    .restart local v0    # "v":I
    :cond_6
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Invalid theme index"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 200
    .end local v0    # "v":I
    :cond_7
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setting is not exposed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 184
    :cond_8
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb4

    if-gt v0, v1, :cond_9

    .line 185
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Updated app setting: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->log(Ljava/lang/String;)V

    .line 202
    return-void

    .line 184
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Model name too long"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Invalid setting value"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setExtensionEnabled(Ljava/lang/String;Z)V
    .locals 5
    .param p1, "extensionId"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 307
    const-string v0, "manage_extensions"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 308
    if-eqz p1, :cond_1

    const-string v0, "[A-Za-z0-9._-]{2,64}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 310
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 311
    .local v0, "target":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 312
    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    invoke-static {v1, p1, p2}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 313
    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->id:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Changed extension "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " enabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/mimax/ai/ExtensionState;->appendLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    return-void

    .line 311
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Extension not found"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 309
    .end local v0    # "target":Ljava/io/File;
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Invalid extension id"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public showMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .line 337
    const/16 v0, 0x64

    invoke-static {p1, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .local v0, "t":Ljava/lang/String;
    const/16 v1, 0xfa0

    invoke-static {p2, v1}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 338
    .local v1, "m":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, v1}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 342
    return-void
.end method

.method public showUi(Ljava/lang/String;)V
    .locals 4
    .param p1, "json"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 206
    const-string v0, "ui_control"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 207
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3e80

    if-gt v0, v1, :cond_1

    .line 208
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 209
    .local v0, "spec":Lorg/json/JSONObject;
    const-string v1, "items"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 210
    .local v1, "items":Lorg/json/JSONArray;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x28

    if-gt v2, v3, :cond_0

    .line 211
    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v1, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Lorg/json/JSONArray;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 245
    return-void

    .line 210
    :cond_0
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "UI items missing or too many"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 207
    .end local v0    # "spec":Lorg/json/JSONObject;
    .end local v1    # "items":Lorg/json/JSONArray;
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "UI description too large"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toast(Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;

    .line 332
    const/16 v0, 0x12c

    invoke-static {p1, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 333
    .local v0, "safe":Ljava/lang/String;
    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 334
    return-void
.end method

.method public writeData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 323
    if-eqz p2, :cond_0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/high16 v1, 0x100000

    if-gt v0, v1, :cond_0

    .line 325
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->dataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 326
    .local v0, "f":Ljava/io/File;
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 327
    .local v1, "out":Ljava/io/FileOutputStream;
    :try_start_0
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 329
    return-void

    .line 328
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v2

    .line 324
    .end local v0    # "f":Ljava/io/File;
    .end local v1    # "out":Ljava/io/FileOutputStream;
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Data exceeds 1 MB"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeSelectedText(Ljava/lang/String;)V
    .locals 6
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    const-string v0, "write_selected_file"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->require(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->hasSelectedFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 122
    if-eqz p1, :cond_1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/high16 v1, 0x100000

    if-gt v0, v1, :cond_1

    .line 124
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".mimax-backup-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 125
    .local v0, "backup":Ljava/io/File;
    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 126
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".mimax-tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    .local v1, "temp":Ljava/io/File;
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 128
    .local v2, "out":Ljava/io/FileOutputStream;
    :try_start_0
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 130
    iget-object v3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->selected:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Updated selected file; backup: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->log(Ljava/lang/String;)V

    .line 135
    return-void

    .line 131
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 132
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not replace selected file; backup kept at "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 129
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v3

    .line 123
    .end local v0    # "backup":Ljava/io/File;
    .end local v1    # "temp":Ljava/io/File;
    .end local v2    # "out":Ljava/io/FileOutputStream;
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Selected file content exceeds 1 MB"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "No selected file"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
