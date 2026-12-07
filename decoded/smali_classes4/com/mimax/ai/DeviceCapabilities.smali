.class public final Lcom/mimax/ai/DeviceCapabilities;
.super Ljava/lang/Object;
.source "DeviceCapabilities.java"


# instance fields
.field public final appIs64Bit:Z

.field public final primaryAbi:Ljava/lang/String;

.field public final release:Ljava/lang/String;

.field public final sdkInt:I

.field public final supportedAbis:[Ljava/lang/String;

.field public final systemHas64BitAbi:Z


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->supportedAbis:[Ljava/lang/String;

    .line 23
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/mimax/ai/DeviceCapabilities;->appIs64Bit:Z

    .line 24
    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lcom/mimax/ai/DeviceCapabilities;->systemHas64BitAbi:Z

    .line 26
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iput v0, p0, Lcom/mimax/ai/DeviceCapabilities;->sdkInt:I

    .line 27
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v1, "unknown"

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_2

    :cond_2
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    :goto_2
    iput-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->release:Ljava/lang/String;

    .line 28
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->supportedAbis:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->supportedAbis:[Ljava/lang/String;

    aget-object v1, v0, v2

    :goto_3
    iput-object v1, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public static detect()Lcom/mimax/ai/DeviceCapabilities;
    .locals 1

    .line 31
    new-instance v0, Lcom/mimax/ai/DeviceCapabilities;

    invoke-direct {v0}, Lcom/mimax/ai/DeviceCapabilities;-><init>()V

    return-object v0
.end method

.method public static requestRootCheck()Ljava/lang/String;
    .locals 7

    .line 65
    const/4 v0, 0x0

    .line 67
    .local v0, "process":Ljava/lang/Process;
    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "su"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "-c"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "id"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    move-object v0, v1

    .line 68
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3

    invoke-virtual {v0, v2, v3, v1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    .line 69
    .local v1, "ended":Z
    if-nez v1, :cond_1

    .line 70
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 71
    const-string v2, "\u0644\u0645 \u064a\u0635\u0644 \u0631\u062f \u0645\u0646 \u0645\u062f\u064a\u0631 Root \u062e\u0644\u0627\u0644 \u0627\u0644\u0645\u0647\u0644\u0629."
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 71
    :cond_0
    return-object v2

    .line 73
    :cond_1
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 74
    .local v2, "reader":Ljava/io/BufferedReader;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .local v3, "output":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .local v5, "line":Ljava/lang/String;
    if-eqz v4, :cond_2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0xa

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 77
    :cond_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 78
    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "uid=0"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 79
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Root \u0645\u062a\u0627\u062d \u0641\u0639\u0644\u064a\u0627\u064b: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 79
    :cond_3
    return-object v4

    .line 80
    :cond_4
    :try_start_2
    const-string v4, "\u0644\u0645 \u062a\u064f\u0645\u0646\u062d \u0635\u0644\u0627\u062d\u064a\u0629 Root \u0623\u0648 \u0623\u0646\u0647\u0627 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629."
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 84
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 80
    :cond_5
    return-object v4

    .line 84
    .end local v1    # "ended":Z
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "output":Ljava/lang/StringBuilder;
    .end local v5    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v1

    goto :goto_2

    .line 81
    :catch_0
    move-exception v1

    .line 82
    .local v1, "e":Ljava/lang/Exception;
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Root \u063a\u064a\u0631 \u0645\u062a\u0627\u062d: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_6
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 84
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 82
    :cond_7
    return-object v2

    .line 84
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 85
    :cond_8
    throw v1
.end method


# virtual methods
.method public abiList()Ljava/lang/String;
    .locals 6

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 45
    .local v0, "b":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/mimax/ai/DeviceCapabilities;->supportedAbis:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 46
    .local v4, "abi":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_0

    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .end local v4    # "abi":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 49
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    return-object v1
.end method

.method public adbEnabled(Landroid/content/Context;)Z
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 53
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "adb_enabled"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    move v0, v2

    :cond_0
    return v0

    .line 54
    :catch_0
    move-exception v1

    .local v1, "ignored":Ljava/lang/Exception;
    return v0
.end method

.method public architectureLabel()Ljava/lang/String;
    .locals 2

    .line 34
    iget-boolean v0, p0, Lcom/mimax/ai/DeviceCapabilities;->appIs64Bit:Z

    if-eqz v0, :cond_0

    const-string v0, "64-bit (\u062a\u0637\u0628\u064a\u0642 64 \u0628\u062a)"

    return-object v0

    .line 35
    :cond_0
    iget-boolean v0, p0, Lcom/mimax/ai/DeviceCapabilities;->systemHas64BitAbi:Z

    if-eqz v0, :cond_1

    const-string v0, "\u0646\u0638\u0627\u0645 32 \u0628\u062a \u0639\u0644\u0649 \u062c\u0647\u0627\u0632 \u064a\u062f\u0639\u0645 64 \u0628\u062a"

    return-object v0

    .line 36
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    const-string v1, "armeabi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    const-string v1, "arm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 37
    :cond_2
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    const-string v1, "arm64"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "ARM64"

    return-object v0

    .line 38
    :cond_3
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    const-string v1, "x86_64"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-object v1

    .line 39
    :cond_4
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    const-string v1, "x86"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    return-object v1

    .line 40
    :cond_5
    iget-object v0, p0, Lcom/mimax/ai/DeviceCapabilities;->primaryAbi:Ljava/lang/String;

    return-object v0

    .line 36
    :cond_6
    :goto_0
    const-string v0, "ARM32"

    return-object v0
.end method

.method public suBinaryPresent()Z
    .locals 7

    .line 58
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "/system/bin/su"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "/system/xbin/su"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "/sbin/su"

    aput-object v4, v0, v1

    const/4 v1, 0x3

    const-string v4, "/vendor/bin/su"

    aput-object v4, v0, v1

    .line 59
    .local v0, "paths":[Ljava/lang/String;
    array-length v1, v0

    move v4, v2

    :goto_0
    if-ge v4, v1, :cond_1

    aget-object v5, v0, v4

    .local v5, "path":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->canExecute()Z

    move-result v6

    if-eqz v6, :cond_0

    return v3

    .end local v5    # "path":Ljava/lang/String;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 60
    :cond_1
    return v2
.end method
