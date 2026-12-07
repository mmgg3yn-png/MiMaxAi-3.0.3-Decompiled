.class public final Lcom/mimax/ai/ExtensionScriptRuntime;
.super Ljava/lang/Object;
.source "ExtensionScriptRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/io/File;I)[B
    .locals 1
    .param p0, "x0"    # Ljava/io/File;
    .param p1, "x1"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    invoke-static {p0, p1}, Lcom/mimax/ai/ExtensionScriptRuntime;->read(Ljava/io/File;I)[B

    move-result-object v0

    return-object v0
.end method

.method public static execute(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V
    .locals 6
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "extensionId"    # Ljava/lang/String;
    .param p2, "selectedFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 35
    .local v0, "root":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "main.js"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 36
    .local v1, "script":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x80000

    cmp-long v2, v2, v4

    if-gtz v2, :cond_0

    .line 37
    new-instance v2, Ljava/lang/String;

    const/high16 v3, 0x80000

    invoke-static {v1, v3}, Lcom/mimax/ai/ExtensionScriptRuntime;->read(Ljava/io/File;I)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 38
    .local v2, "source":Ljava/lang/String;
    new-instance v3, Lcom/mimax/ai/ExtensionScriptRuntime$1;

    invoke-direct {v3}, Lcom/mimax/ai/ExtensionScriptRuntime$1;-><init>()V

    .line 62
    .local v3, "factory":Lorg/mozilla/javascript/ContextFactory;
    new-instance v4, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

    invoke-direct {v4, p0, p1, p2}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V

    .line 63
    .local v4, "pluginApi":Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;
    new-instance v5, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4, v2, p1}, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    .line 69
    return-void

    .line 36
    .end local v2    # "source":Ljava/lang/String;
    .end local v3    # "factory":Lorg/mozilla/javascript/ContextFactory;
    .end local v4    # "pluginApi":Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;
    :cond_0
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "main.js missing or too large"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method static synthetic lambda$execute$0(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 7
    .param p0, "pluginApi"    # Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "extensionId"    # Ljava/lang/String;
    .param p3, "context"    # Lorg/mozilla/javascript/Context;

    .line 64
    invoke-virtual {p3}, Lorg/mozilla/javascript/Context;->initSafeStandardObjects()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v6

    .line 65
    .local v6, "scope":Lorg/mozilla/javascript/Scriptable;
    const-string v0, "api"

    invoke-static {p0, v6}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v6, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/main.js"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p3

    move-object v1, v6

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/Context;->evaluateString(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    .line 67
    const/4 v0, 0x0

    return-object v0
.end method

.method private static read(Ljava/io/File;I)[B
    .locals 5
    .param p0, "file"    # Ljava/io/File;
    .param p1, "max"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    int-to-long v2, p1

    cmp-long v0, v0, v2

    if-gtz v0, :cond_2

    .line 73
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 75
    .local v0, "in":Ljava/io/FileInputStream;
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 76
    .local v1, "data":[B
    const/4 v2, 0x0

    .line 77
    .local v2, "off":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .line 78
    .end local v4    # "n":I
    :cond_0
    array-length v3, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v3, :cond_1

    .line 79
    nop

    .line 80
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 79
    return-object v1

    .line 78
    :cond_1
    :try_start_1
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "Incomplete file read"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "in":Ljava/io/FileInputStream;
    .end local p0    # "file":Ljava/io/File;
    .end local p1    # "max":I
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    .end local v1    # "data":[B
    .end local v2    # "off":I
    .restart local v0    # "in":Ljava/io/FileInputStream;
    .restart local p0    # "file":Ljava/io/File;
    .restart local p1    # "max":I
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    throw v1

    .line 72
    .end local v0    # "in":Ljava/io/FileInputStream;
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "File exceeds size limit"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
