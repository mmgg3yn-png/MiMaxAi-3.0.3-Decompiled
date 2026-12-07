.class public final Lcom/mimax/ai/engine/Shell;
.super Ljava/lang/Object;
.source "Shell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Shell$Result;,
        Lcom/mimax/ai/engine/Shell$Out;
    }
.end annotation


# static fields
.field static final ANSI:Ljava/util/regex/Pattern;


# instance fields
.field public cwd:Ljava/io/File;

.field public final env:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile proc:Ljava/lang/Process;

.field public shell:Ljava/lang/String;

.field private volatile stdin:Ljava/io/OutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-string v0, "\u001b\\[[0-9;?]*[ -/]*[@-~]|\u001b\\][^\u0007]*\u0007"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/engine/Shell;->ANSI:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .param p1, "cwd"    # Ljava/io/File;
    .param p2, "home"    # Ljava/io/File;
    .param p3, "toolsBin"    # Ljava/io/File;
    .param p4, "tmp"    # Ljava/io/File;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    .line 23
    const-string v0, "/system/bin/sh"

    iput-object v0, p0, Lcom/mimax/ai/engine/Shell;->shell:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    .line 29
    const-string v0, "PATH"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 30
    .local v1, "path":Ljava/lang/String;
    if-nez v1, :cond_0

    const-string v1, "/system/bin:/system/xbin"

    .line 31
    :cond_0
    iget-object v2, p0, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_1
    const-string v4, ""

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    if-eqz p2, :cond_2

    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    const-string v2, "HOME"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    :cond_2
    if-eqz p4, :cond_3

    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    const-string v2, "TMPDIR"

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    :cond_3
    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    const-string v2, "TERM"

    const-string v3, "dumb"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    const-string v2, "LANG"

    const-string v3, "en_US.UTF-8"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    return-void
.end method

.method static synthetic lambda$run$0(Ljava/lang/Process;Lcom/mimax/ai/engine/Shell$Out;)V
    .locals 5
    .param p0, "fp"    # Ljava/lang/Process;
    .param p1, "out"    # Lcom/mimax/ai/engine/Shell$Out;

    .line 101
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    .local v0, "in":Ljava/io/Reader;
    const/16 v1, 0x1000

    :try_start_1
    new-array v1, v1, [C

    .line 104
    .local v1, "b":[C
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    move v3, v2

    .local v3, "n":I
    if-lez v2, :cond_0

    new-instance v2, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v2, v1, v4, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-static {v2}, Lcom/mimax/ai/engine/Shell;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lcom/mimax/ai/engine/Shell$Out;->on(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 105
    .end local v1    # "b":[C
    .end local v3    # "n":I
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 101
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "fp":Ljava/lang/Process;
    .end local p1    # "out":Lcom/mimax/ai/engine/Shell$Out;
    :goto_1
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 105
    .end local v0    # "in":Ljava/io/Reader;
    .restart local p0    # "fp":Ljava/lang/Process;
    .restart local p1    # "out":Lcom/mimax/ai/engine/Shell$Out;
    :catch_0
    move-exception v0

    .line 106
    :goto_2
    return-void
.end method

.method public static strip(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "s"    # Ljava/lang/String;

    .line 40
    sget-object v0, Lcom/mimax/ai/engine/Shell;->ANSI:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static words(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3
    .param p0, "cmd"    # Ljava/lang/String;

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public closeInput()V
    .locals 1

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->stdin:Ljava/io/OutputStream;

    .local v0, "o":Ljava/io/OutputStream;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .end local v0    # "o":Ljava/io/OutputStream;
    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method public run(Ljava/lang/String;Lcom/mimax/ai/engine/Shell$Out;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Shell$Result;
    .locals 16
    .param p1, "cmdRaw"    # Ljava/lang/String;
    .param p2, "out"    # Lcom/mimax/ai/engine/Shell$Out;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 59
    .local v4, "cmd":Ljava/lang/String;
    new-instance v0, Lcom/mimax/ai/engine/Shell$Result;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Shell$Result;-><init>()V

    move-object v5, v0

    .line 60
    .local v5, "r":Lcom/mimax/ai/engine/Shell$Result;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v5

    .line 61
    :cond_0
    iget-object v0, v1, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    invoke-static {v4}, Lcom/mimax/ai/engine/Shell;->words(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 63
    .local v6, "w":[Ljava/lang/String;
    array-length v0, v6

    const/4 v7, 0x1

    if-le v0, v7, :cond_1

    aget-object v0, v6, v7

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    move-object v8, v0

    .line 64
    .local v8, "arg":Ljava/lang/String;
    const/4 v0, 0x0

    aget-object v9, v6, v0

    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v10

    const/4 v11, 0x3

    const/4 v12, 0x2

    sparse-switch v10, :sswitch_data_0

    :cond_2
    goto :goto_1

    :sswitch_0
    const-string v10, "history"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x4

    goto :goto_2

    :sswitch_1
    const-string v10, "unset"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x6

    goto :goto_2

    :sswitch_2
    const-string v10, "clear"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move v9, v12

    goto :goto_2

    :sswitch_3
    const-string v10, "exit"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move v9, v11

    goto :goto_2

    :sswitch_4
    const-string v10, "pwd"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move v9, v7

    goto :goto_2

    :sswitch_5
    const-string v10, "cd"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move v9, v0

    goto :goto_2

    :sswitch_6
    const-string v10, "export"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x5

    goto :goto_2

    :goto_1
    const/4 v9, -0x1

    :goto_2
    const-string v10, "\n"

    const-string v13, "/"

    packed-switch v9, :pswitch_data_0

    goto/16 :goto_a

    .line 88
    :pswitch_0
    iget-object v0, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    .line 81
    :pswitch_1
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 82
    .local v9, "eq":I
    if-gtz v9, :cond_4

    iget-object v0, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .local v7, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "export "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11}, Lcom/mimax/ai/engine/Shell$Out;->on(Ljava/lang/String;)V

    .end local v7    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_3

    :cond_3
    return-object v5

    .line 83
    :cond_4
    add-int/lit8 v10, v9, 0x1

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 84
    .local v10, "v":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lt v11, v12, :cond_7

    const-string v11, "\""

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    :cond_5
    const-string v11, "\'"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    :cond_6
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v7

    invoke-virtual {v10, v7, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 85
    :cond_7
    iget-object v7, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-virtual {v8, v0, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    return-object v5

    .line 79
    .end local v9    # "eq":I
    .end local v10    # "v":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_4
    iget-object v7, v1, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v0, v7, :cond_8

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v9, v0, 0x1

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "  "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v1, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Lcom/mimax/ai/engine/Shell$Out;->on(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .end local v0    # "i":I
    :cond_8
    return-object v5

    .line 78
    :pswitch_3
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e

    iput-boolean v7, v5, Lcom/mimax/ai/engine/Shell$Result;->exitSession:Z

    return-object v5

    .line 77
    :pswitch_4
    iput-boolean v7, v5, Lcom/mimax/ai/engine/Shell$Result;->clear:Z

    return-object v5

    .line 76
    :pswitch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/mimax/ai/engine/Shell$Out;->on(Ljava/lang/String;)V

    return-object v5

    .line 67
    :pswitch_6
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v9, "HOME"

    if-eqz v0, :cond_9

    iget-object v0, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v0, v9, v13}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_5

    :cond_9
    move-object v0, v8

    .line 68
    .local v0, "a":Ljava/lang/String;
    :goto_5
    const-string v10, "-"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    iget-object v10, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_a

    move-object v10, v13

    goto :goto_6

    :cond_a
    iget-object v10, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v10

    :goto_6
    move-object v0, v10

    .line 69
    :cond_b
    iget-object v10, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v10, v9, v13}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const-string v10, "^~"

    invoke-virtual {v0, v10, v9}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 70
    .end local v0    # "a":Ljava/lang/String;
    .local v9, "a":Ljava/lang/String;
    invoke-virtual {v9, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_7

    :cond_c
    new-instance v0, Ljava/io/File;

    iget-object v10, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-direct {v0, v10, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_7
    move-object v10, v0

    .line 71
    .local v10, "t":Ljava/io/File;
    :try_start_0
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v10, v0

    goto :goto_8

    :catch_0
    move-exception v0

    .line 72
    :goto_8
    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "cd: "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ": \u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u062c\u0644\u062f \u0628\u0647\u0630\u0627 \u0627\u0644\u0627\u0633\u0645\n"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/mimax/ai/engine/Shell$Out;->on(Ljava/lang/String;)V

    iput v7, v5, Lcom/mimax/ai/engine/Shell$Result;->exit:I

    goto :goto_9

    .line 73
    :cond_d
    iput-object v10, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    .line 74
    :goto_9
    return-object v5

    .line 91
    .end local v9    # "a":Ljava/lang/String;
    .end local v10    # "t":Ljava/io/File;
    :cond_e
    :goto_a
    new-instance v9, Ljava/lang/ProcessBuilder;

    new-array v11, v11, [Ljava/lang/String;

    iget-object v14, v1, Lcom/mimax/ai/engine/Shell;->shell:Ljava/lang/String;

    aput-object v14, v11, v0

    const-string v0, "-c"

    aput-object v0, v11, v7

    aput-object v4, v11, v12

    invoke-direct {v9, v11}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 92
    .local v9, "pb":Ljava/lang/ProcessBuilder;
    iget-object v0, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    goto :goto_b

    :cond_f
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_b
    invoke-virtual {v9, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 93
    invoke-virtual {v9}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v0

    iget-object v11, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v0, v11}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 94
    invoke-virtual {v9, v7}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 96
    :try_start_1
    invoke-virtual {v9}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    move-object v10, v0

    .line 97
    .local v10, "p":Ljava/lang/Process;
    iput-object v10, v1, Lcom/mimax/ai/engine/Shell;->proc:Ljava/lang/Process;

    .line 98
    invoke-virtual {v10}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, v1, Lcom/mimax/ai/engine/Shell;->stdin:Ljava/io/OutputStream;

    .line 99
    move-object v11, v10

    .line 100
    .local v11, "fp":Ljava/lang/Process;
    new-instance v0, Ljava/lang/Thread;

    new-instance v12, Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;

    invoke-direct {v12, v11, v2}, Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Process;Lcom/mimax/ai/engine/Shell$Out;)V

    invoke-direct {v0, v12}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    move-object v12, v0

    .line 107
    .local v12, "rd":Ljava/lang/Thread;
    invoke-virtual {v12, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 108
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    .line 111
    :cond_10
    const/4 v13, 0x0

    :try_start_2
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v14, 0x64

    invoke-virtual {v10, v14, v15, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_c

    .line 112
    :cond_11
    if-eqz v3, :cond_10

    iget-boolean v0, v3, Lcom/mimax/ai/engine/Io$Cancel;->cancelled:Z

    if-eqz v0, :cond_10

    .line 113
    invoke-virtual {v10}, Ljava/lang/Process;->destroy()V

    .line 114
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v14, 0x12c

    invoke-virtual {v10, v14, v15, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v10}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 115
    :cond_12
    iput-boolean v7, v5, Lcom/mimax/ai/engine/Shell$Result;->cancelled:Z

    .line 116
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v14, 0x2

    invoke-virtual {v10, v14, v15, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    .line 117
    nop

    .line 120
    :goto_c
    const-wide/16 v14, 0x7d0

    invoke-virtual {v12, v14, v15}, Ljava/lang/Thread;->join(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_d

    .line 125
    :catchall_0
    move-exception v0

    goto :goto_f

    .line 121
    :catch_1
    move-exception v0

    .line 122
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_3
    invoke-virtual {v10}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 123
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 125
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_d
    iput-object v13, v1, Lcom/mimax/ai/engine/Shell;->proc:Ljava/lang/Process;

    .line 126
    iput-object v13, v1, Lcom/mimax/ai/engine/Shell;->stdin:Ljava/io/OutputStream;

    .line 127
    nop

    .line 128
    iget-boolean v0, v5, Lcom/mimax/ai/engine/Shell$Result;->cancelled:Z

    if-eqz v0, :cond_13

    const/16 v0, 0x82

    goto :goto_e

    :cond_13
    invoke-virtual {v10}, Ljava/lang/Process;->exitValue()I

    move-result v0

    :goto_e
    iput v0, v5, Lcom/mimax/ai/engine/Shell$Result;->exit:I

    .line 129
    return-object v5

    .line 125
    :goto_f
    iput-object v13, v1, Lcom/mimax/ai/engine/Shell;->proc:Ljava/lang/Process;

    .line 126
    iput-object v13, v1, Lcom/mimax/ai/engine/Shell;->stdin:Ljava/io/OutputStream;

    .line 127
    throw v0

    .line 96
    .end local v10    # "p":Ljava/lang/Process;
    .end local v11    # "fp":Ljava/lang/Process;
    .end local v12    # "rd":Ljava/lang/Thread;
    :catch_2
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .local v0, "e":Ljava/io/IOException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0623\u0645\u0631: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Lcom/mimax/ai/engine/Shell$Out;->on(Ljava/lang/String;)V

    const/16 v7, 0x7f

    iput v7, v5, Lcom/mimax/ai/engine/Shell$Result;->exit:I

    return-object v5

    :sswitch_data_0
    .sparse-switch
        -0x4cd6ec4c -> :sswitch_6
        0xc61 -> :sswitch_5
        0x1b33d -> :sswitch_4
        0x2fb91e -> :sswitch_3
        0x5a5b64d -> :sswitch_2
        0x6a47b29 -> :sswitch_1
        0x373fe494 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public running()Z
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->proc:Ljava/lang/Process;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public sendInput(Ljava/lang/String;)V
    .locals 3
    .param p1, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/mimax/ai/engine/Shell;->stdin:Ljava/io/OutputStream;

    .line 47
    .local v0, "o":Ljava/io/OutputStream;
    if-eqz v0, :cond_0

    .line 48
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 49
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 50
    return-void

    .line 47
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0623\u0645\u0631 \u0642\u064a\u062f \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
