.class Lcom/mimax/ai/ApkInstaller;
.super Ljava/lang/Object;
.source "ApkInstaller.java"


# static fields
.field static final ACTION:Ljava/lang/String; = "com.mimax.ai.INSTALL_DONE"


# instance fields
.field final a:Lcom/mimax/ai/MainActivity;

.field final rcv:Landroid/content/BroadcastReceiver;

.field registered:Z


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 1
    .param p1, "a"    # Lcom/mimax/ai/MainActivity;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lcom/mimax/ai/ApkInstaller$1;

    invoke-direct {v0, p0}, Lcom/mimax/ai/ApkInstaller$1;-><init>(Lcom/mimax/ai/ApkInstaller;)V

    iput-object v0, p0, Lcom/mimax/ai/ApkInstaller;->rcv:Landroid/content/BroadcastReceiver;

    .line 49
    iput-object p1, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    return-void
.end method

.method static abiOk(Ljava/lang/String;)Z
    .locals 11
    .param p0, "ln"    # Ljava/lang/String;

    .line 77
    const-string v0, "config[._-](armeabi[_-]v7a|arm64[_-]v8a|x86_64|x86)(?![a-z0-9_])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 78
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    .line 79
    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x2d

    const/16 v4, 0x5f

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 80
    .local v1, "abi":Ljava/lang/String;
    sget-object v5, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_2

    aget-object v9, v5, v8

    .local v9, "s":Ljava/lang/String;
    invoke-virtual {v9, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    return v2

    .end local v9    # "s":Ljava/lang/String;
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 81
    :cond_2
    return v7
.end method

.method static isInstallable(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".*\\.(apk|apks|xapk)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method commit(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 125
    .local p1, "apks":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    iget-object v0, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ApkInstaller;Ljava/util/List;)V

    const-string v2, "\u062c\u0627\u0631\u064d \u062a\u062c\u0647\u064a\u0632 \u0627\u0644\u062a\u062b\u0628\u064a\u062a\u2026"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 151
    return-void
.end method

.method confirmAndGo(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 108
    .local p1, "apks":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    const-string v0, "\n"

    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 109
    .local v1, "pm":Landroid/content/pm/PackageManager;
    const/4 v2, 0x0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 110
    .local v3, "base":Ljava/io/File;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .local v5, "x":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "base"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v3, v5

    goto :goto_1

    .end local v5    # "x":Ljava/io/File;
    :cond_0
    goto :goto_0

    .line 111
    :cond_1
    :goto_1
    const-string v4, ""

    .line 113
    .local v4, "info":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 114
    .local v2, "pi":Landroid/content/pm/PackageInfo;
    if-eqz v2, :cond_2

    .line 115
    iget-object v5, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 116
    iget-object v5, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    .line 117
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v6, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n\u0627\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v0

    .end local v4    # "info":Ljava/lang/String;
    .local v0, "info":Ljava/lang/String;
    goto :goto_2

    .line 119
    .end local v0    # "info":Ljava/lang/String;
    .end local v2    # "pi":Landroid/content/pm/PackageInfo;
    .restart local v4    # "info":Ljava/lang/String;
    :catch_0
    move-exception v0

    :cond_2
    :goto_2
    nop

    .line 120
    iget-object v0, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062a\u062b\u0628\u064a\u062a \u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u061f\n\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\u0639\u062f\u062f \u0627\u0644\u0645\u0644\u0641\u0627\u062a: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3

    const-string v5, " (\u062d\u0632\u0645\u0629 \u0645\u0642\u0633\u0651\u0645\u0629)"

    goto :goto_3

    :cond_3
    const-string v5, ""

    :goto_3
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\n\n\u064a\u0645\u0631\u0651 \u0627\u0644\u062a\u062b\u0628\u064a\u062a \u0639\u0628\u0631 \u0646\u0627\u0641\u0630\u0629 \u0646\u0638\u0627\u0645 Android \u0627\u0644\u0631\u0633\u0645\u064a\u0629\u060c \u0648\u062a\u0624\u0643\u062f \u0623\u0646\u062a \u0641\u064a\u0647\u0627."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, p1}, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ApkInstaller;Ljava/util/List;)V

    invoke-virtual {v0, v2, v5}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 122
    return-void
.end method

.method install(Ljava/io/File;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 67
    iget-object v0, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    if-nez v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ApkInstaller;)V

    const-string v2, "\u0644\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u064a\u062c\u0628 \u0627\u0644\u0633\u0645\u0627\u062d \u0644\u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0628\u0640 \u00ab\u062a\u062b\u0628\u064a\u062a \u062a\u0637\u0628\u064a\u0642\u0627\u062a \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641\u0629\u00bb. \u0641\u062a\u062d \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0622\u0646\u061f (\u0627\u0631\u062c\u0639 \u0628\u0639\u062f \u0627\u0644\u0633\u0645\u0627\u062d \u0648\u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629)"

    invoke-virtual {v0, v2, v1}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 70
    return-void

    .line 72
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ApkInstaller;->confirmAndGo(Ljava/util/List;)V

    goto :goto_0

    .line 73
    :cond_1
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ApkInstaller;->prepareBundle(Ljava/io/File;)V

    .line 74
    :goto_0
    return-void
.end method

.method synthetic lambda$commit$4$com-mimax-ai-ApkInstaller(Ljava/util/List;)V
    .locals 17
    .param p1, "apks"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v2

    .line 127
    .local v2, "pi":Landroid/content/pm/PackageInstaller;
    new-instance v0, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    move-object v3, v0

    .line 128
    .local v3, "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    invoke-virtual {v2, v3}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v4

    .line 129
    .local v4, "id":I
    invoke-virtual {v2, v4}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v11

    .line 131
    .local v11, "s":Landroid/content/pm/PackageInstaller$Session;
    const/4 v0, 0x0

    .line 132
    .local v0, "k":I
    :try_start_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move v5, v0

    .end local v0    # "k":I
    .local v5, "k":I
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v13, 0x0

    if-eqz v0, :cond_3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    move-object v14, v0

    .line 133
    .local v14, "f":Ljava/io/File;
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v14}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object v15, v0

    .local v15, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    add-int/lit8 v16, v5, 0x1

    .end local v5    # "k":I
    .local v16, "k":I
    :try_start_2
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "_"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/16 v7, 0x0

    move-object v5, v11

    invoke-virtual/range {v5 .. v10}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v5, v0

    .line 134
    .local v5, "o":Ljava/io/OutputStream;
    const/high16 v0, 0x10000

    :try_start_3
    new-array v0, v0, [B

    .line 136
    .local v0, "b":[B
    :goto_1
    invoke-virtual {v15, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_0

    invoke-virtual {v5, v0, v13, v7}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 137
    :cond_0
    invoke-virtual {v11, v5}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 138
    .end local v0    # "b":[B
    .end local v7    # "n":I
    if-eqz v5, :cond_1

    :try_start_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v5    # "o":Ljava/io/OutputStream;
    :cond_1
    :try_start_5
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 139
    .end local v14    # "f":Ljava/io/File;
    .end local v15    # "in":Ljava/io/InputStream;
    move/from16 v5, v16

    goto :goto_0

    .line 133
    .restart local v5    # "o":Ljava/io/OutputStream;
    .restart local v14    # "f":Ljava/io/File;
    .restart local v15    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object v6, v0

    if-eqz v5, :cond_2

    :try_start_6
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v7, v0

    :try_start_7
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "pi":Landroid/content/pm/PackageInstaller;
    .end local v3    # "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    .end local v4    # "id":I
    .end local v11    # "s":Landroid/content/pm/PackageInstaller$Session;
    .end local v14    # "f":Ljava/io/File;
    .end local v15    # "in":Ljava/io/InputStream;
    .end local v16    # "k":I
    .end local p1    # "apks":Ljava/util/List;
    :cond_2
    :goto_2
    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v5    # "o":Ljava/io/OutputStream;
    .restart local v2    # "pi":Landroid/content/pm/PackageInstaller;
    .restart local v3    # "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    .restart local v4    # "id":I
    .restart local v11    # "s":Landroid/content/pm/PackageInstaller$Session;
    .restart local v14    # "f":Ljava/io/File;
    .restart local v15    # "in":Ljava/io/InputStream;
    .restart local v16    # "k":I
    .restart local p1    # "apks":Ljava/util/List;
    :catchall_2
    move-exception v0

    move-object v6, v0

    move/from16 v5, v16

    goto :goto_3

    .end local v16    # "k":I
    .local v5, "k":I
    :catchall_3
    move-exception v0

    move-object v6, v0

    :goto_3
    :try_start_8
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    move-object v7, v0

    :try_start_9
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "pi":Landroid/content/pm/PackageInstaller;
    .end local v3    # "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    .end local v4    # "id":I
    .end local v11    # "s":Landroid/content/pm/PackageInstaller$Session;
    .end local p1    # "apks":Ljava/util/List;
    :goto_4
    throw v6

    .line 140
    .end local v14    # "f":Ljava/io/File;
    .end local v15    # "in":Ljava/io/InputStream;
    .restart local v2    # "pi":Landroid/content/pm/PackageInstaller;
    .restart local v3    # "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    .restart local v4    # "id":I
    .restart local v11    # "s":Landroid/content/pm/PackageInstaller$Session;
    .restart local p1    # "apks":Ljava/util/List;
    :cond_3
    new-instance v0, Landroid/content/Intent;

    const-string v6, "com.mimax.ai.INSTALL_DONE"

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v6}, Lcom/mimax/ai/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 141
    .local v0, "i":Landroid/content/Intent;
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_4

    const/high16 v13, 0x2000000

    :cond_4
    const/high16 v6, 0x8000000

    or-int/2addr v6, v13

    .line 142
    .local v6, "fl":I
    iget-object v7, v1, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-static {v7, v4, v0, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 143
    .local v7, "pe":Landroid/app/PendingIntent;
    invoke-virtual {v7}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v8

    invoke-virtual {v11, v8}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 148
    .end local v0    # "i":Landroid/content/Intent;
    .end local v5    # "k":I
    .end local v6    # "fl":I
    .end local v7    # "pe":Landroid/app/PendingIntent;
    invoke-virtual {v11}, Landroid/content/pm/PackageInstaller$Session;->close()V

    .line 149
    nop

    .line 150
    return-void

    .line 148
    :catchall_5
    move-exception v0

    goto :goto_5

    .line 144
    :catch_0
    move-exception v0

    .line 145
    .local v0, "e":Ljava/lang/Exception;
    :try_start_a
    invoke-virtual {v11}, Landroid/content/pm/PackageInstaller$Session;->abandon()V

    .line 146
    nop

    .end local v2    # "pi":Landroid/content/pm/PackageInstaller;
    .end local v3    # "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    .end local v4    # "id":I
    .end local v11    # "s":Landroid/content/pm/PackageInstaller$Session;
    .end local p1    # "apks":Ljava/util/List;
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 148
    .end local v0    # "e":Ljava/lang/Exception;
    .restart local v2    # "pi":Landroid/content/pm/PackageInstaller;
    .restart local v3    # "sp":Landroid/content/pm/PackageInstaller$SessionParams;
    .restart local v4    # "id":I
    .restart local v11    # "s":Landroid/content/pm/PackageInstaller$Session;
    .restart local p1    # "apks":Ljava/util/List;
    :goto_5
    invoke-virtual {v11}, Landroid/content/pm/PackageInstaller$Session;->close()V

    .line 149
    throw v0
.end method

.method synthetic lambda$confirmAndGo$3$com-mimax-ai-ApkInstaller(Ljava/util/List;)V
    .locals 0
    .param p1, "apks"    # Ljava/util/List;

    .line 121
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ApkInstaller;->commit(Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$install$0$com-mimax-ai-ApkInstaller()V
    .locals 4

    .line 69
    iget-object v0, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3}, Lcom/mimax/ai/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$prepareBundle$1$com-mimax-ai-ApkInstaller(Ljava/io/File;Ljava/util/List;)V
    .locals 8
    .param p1, "f"    # Ljava/io/File;
    .param p2, "out"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "apkinstall"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 88
    .local v0, "dir":Ljava/io/File;
    invoke-static {v0}, Lcom/mimax/ai/BootScreen;->delRec(Ljava/io/File;)V

    .line 89
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 90
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .local v1, "pick":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {p1}, Lcom/mimax/ai/engine/Archives;->list(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Archives$Item;

    .line 92
    .local v3, "it":Lcom/mimax/ai/engine/Archives$Item;
    iget-object v4, v3, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 93
    .local v4, "ln":Ljava/lang/String;
    iget-boolean v5, v3, Lcom/mimax/ai/engine/Archives$Item;->dir:Z

    if-nez v5, :cond_0

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "standalones/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 94
    :cond_1
    const-string v5, "universal.apk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v2, v3, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 95
    :cond_2
    invoke-static {v4}, Lcom/mimax/ai/ApkInstaller;->abiOk(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, v3, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    .end local v3    # "it":Lcom/mimax/ai/engine/Archives$Item;
    .end local v4    # "ln":Ljava/lang/String;
    :cond_3
    goto :goto_0

    .line 97
    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 98
    const/4 v2, 0x0

    .line 99
    .local v2, "i":I
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 100
    .local v4, "nm":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .local v7, "i":I
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "_"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v5

    .line 101
    .local v2, "o":Ljava/io/File;
    invoke-static {p1, v4, v2}, Lcom/mimax/ai/engine/Archives;->extractOne(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    .line 102
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    .end local v2    # "o":Ljava/io/File;
    .end local v4    # "nm":Ljava/lang/String;
    move v2, v7

    goto :goto_2

    .line 104
    .end local v7    # "i":I
    .local v2, "i":I
    :cond_5
    return-void

    .line 97
    .end local v2    # "i":I
    :cond_6
    new-instance v2, Ljava/io/IOException;

    const-string v3, "\u0644\u0645 \u0623\u062c\u062f \u0645\u0644\u0641\u0627\u062a APK \u0635\u0627\u0644\u062d\u0629 \u062f\u0627\u062e\u0644 \u0627\u0644\u062d\u0632\u0645\u0629"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method synthetic lambda$prepareBundle$2$com-mimax-ai-ApkInstaller(Ljava/util/List;)V
    .locals 0
    .param p1, "out"    # Ljava/util/List;

    .line 104
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ApkInstaller;->confirmAndGo(Ljava/util/List;)V

    return-void
.end method

.method prepareBundle(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 86
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ApkInstaller;Ljava/io/File;Ljava/util/List;)V

    new-instance v3, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/ApkInstaller$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ApkInstaller;Ljava/util/List;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u062a\u062c\u0647\u064a\u0632 \u0627\u0644\u062d\u0632\u0645\u0629\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 105
    return-void
.end method

.method register()V
    .locals 4

    .line 52
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.mimax.ai.INSTALL_DONE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 53
    .local v0, "f":Landroid/content/IntentFilter;
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    iget-object v2, p0, Lcom/mimax/ai/ApkInstaller;->rcv:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Lcom/mimax/ai/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 54
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    iget-object v2, p0, Lcom/mimax/ai/ApkInstaller;->rcv:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lcom/mimax/ai/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 55
    :goto_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mimax/ai/ApkInstaller;->registered:Z

    .line 56
    return-void
.end method

.method unregister()V
    .locals 2

    .line 59
    iget-boolean v0, p0, Lcom/mimax/ai/ApkInstaller;->registered:Z

    if-nez v0, :cond_0

    return-void

    .line 60
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller;->rcv:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 61
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/ApkInstaller;->registered:Z

    .line 62
    return-void
.end method
