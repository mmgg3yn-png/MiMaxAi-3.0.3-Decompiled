.class public Lorg/mozilla/javascript/tools/jsc/Main;
.super Ljava/lang/Object;
.source "Main.java"


# instance fields
.field private characterEncoding:Ljava/lang/String;

.field private compiler:Lorg/mozilla/javascript/optimizer/ClassCompiler;

.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private destinationDir:Ljava/lang/String;

.field private printHelp:Z

.field private reporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

.field private targetName:Ljava/lang/String;

.field private targetPackage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Lorg/mozilla/javascript/tools/ToolErrorReporter;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;-><init>(Z)V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->reporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    .line 46
    new-instance v0, Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v0}, Lorg/mozilla/javascript/CompilerEnvirons;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 47
    iget-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    iget-object v1, p0, Lorg/mozilla/javascript/tools/jsc/Main;->reporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/CompilerEnvirons;->setErrorReporter(Lorg/mozilla/javascript/ErrorReporter;)V

    .line 48
    new-instance v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;

    iget-object v1, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/optimizer/ClassCompiler;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;)V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compiler:Lorg/mozilla/javascript/optimizer/ClassCompiler;

    .line 49
    return-void
.end method

.method private addError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;

    .line 315
    if-nez p2, :cond_0

    .line 316
    invoke-static {p1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "msg":Ljava/lang/String;
    goto :goto_0

    .line 318
    .end local v0    # "msg":Ljava/lang/String;
    :cond_0
    invoke-static {p1, p2}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 320
    .restart local v0    # "msg":Ljava/lang/String;
    :goto_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/tools/jsc/Main;->addFormatedError(Ljava/lang/String;)V

    .line 321
    return-void
.end method

.method private addFormatedError(Ljava/lang/String;)V
    .locals 6
    .param p1, "message"    # Ljava/lang/String;

    .line 324
    iget-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->reporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 325
    return-void
.end method

.method private static badUsage(Ljava/lang/String;)V
    .locals 3
    .param p0, "s"    # Ljava/lang/String;

    .line 198
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 199
    const-class v1, Lorg/mozilla/javascript/tools/jsc/Main;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "msg.jsc.bad.usage"

    invoke-static {v2, v1, p0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 198
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 200
    return-void
.end method

.method private getOutputFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 7
    .param p1, "parentDir"    # Ljava/io/File;
    .param p2, "className"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    const/16 v0, 0x2e

    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 271
    .local v0, "path":Ljava/lang/String;
    const-string v1, ".class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 272
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 273
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    .line 274
    .local v2, "dirPath":Ljava/lang/String;
    if-eqz v2, :cond_1

    .line 275
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 276
    .local v3, "dir":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 277
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error making output directory "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 282
    .end local v3    # "dir":Ljava/io/File;
    :cond_1
    :goto_0
    return-object v1
.end method

.method public static main([Ljava/lang/String;)V
    .locals 4
    .param p0, "args"    # [Ljava/lang/String;

    .line 29
    new-instance v0, Lorg/mozilla/javascript/tools/jsc/Main;

    invoke-direct {v0}, Lorg/mozilla/javascript/tools/jsc/Main;-><init>()V

    .line 30
    .local v0, "main":Lorg/mozilla/javascript/tools/jsc/Main;
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/tools/jsc/Main;->processOptions([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 31
    if-nez p0, :cond_1

    .line 32
    iget-boolean v1, v0, Lorg/mozilla/javascript/tools/jsc/Main;->printHelp:Z

    if-eqz v1, :cond_0

    .line 33
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 34
    const-class v2, Lorg/mozilla/javascript/tools/jsc/Main;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "msg.jsc.usage"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 35
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 37
    :cond_0
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 39
    :cond_1
    iget-object v1, v0, Lorg/mozilla/javascript/tools/jsc/Main;->reporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->hasReportedError()Z

    move-result v1

    if-nez v1, :cond_2

    .line 40
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/tools/jsc/Main;->processSource([Ljava/lang/String;)V

    .line 42
    :cond_2
    return-void
.end method

.method private static p(Ljava/lang/String;)V
    .locals 1
    .param p0, "s"    # Ljava/lang/String;

    .line 310
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 311
    return-void
.end method

.method private readSource(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 254
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 255
    .local v0, "absPath":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 256
    const-string v1, "msg.jsfile.not.found"

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    return-object v2

    .line 260
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/jsc/Main;->characterEncoding:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v0, v3, v1}, Lorg/mozilla/javascript/tools/SourceReader;->readFileOrUrl(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 263
    :catch_0
    move-exception v1

    .line 264
    .local v1, "ioe":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/tools/jsc/Main;->addFormatedError(Ljava/lang/String;)V

    goto :goto_0

    .line 261
    .end local v1    # "ioe":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 262
    .local v1, "ex":Ljava/io/FileNotFoundException;
    const-string v3, "msg.couldnt.open"

    invoke-direct {p0, v3, v0}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    .end local v1    # "ex":Ljava/io/FileNotFoundException;
    nop

    .line 266
    :goto_0
    return-object v2
.end method


# virtual methods
.method getClassName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "name"    # Ljava/lang/String;

    .line 291
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [C

    .line 293
    .local v0, "s":[C
    const/4 v1, 0x0

    .line 295
    .local v1, "j":I
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v2

    const/16 v3, 0x5f

    if-nez v2, :cond_0

    .line 296
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "j":I
    .local v2, "j":I
    aput-char v3, v0, v1

    move v1, v2

    .line 298
    .end local v2    # "j":I
    .restart local v1    # "j":I
    :cond_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 299
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 300
    .local v4, "c":C
    invoke-static {v4}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 301
    aput-char v4, v0, v1

    goto :goto_1

    .line 303
    :cond_1
    aput-char v3, v0, v1

    .line 298
    :goto_1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 306
    .end local v2    # "i":I
    .end local v4    # "c":C
    :cond_2
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public processOptions([Ljava/lang/String;)[Ljava/lang/String;
    .locals 11
    .param p1, "args"    # [Ljava/lang/String;

    .line 53
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->targetPackage:Ljava/lang/String;

    .line 54
    iget-object v0, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/CompilerEnvirons;->setGenerateDebugInfo(Z)V

    .line 55
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p1

    const/4 v3, 0x0

    if-ge v0, v2, :cond_1e

    .line 56
    aget-object v2, p1, v0

    .line 57
    .local v2, "arg":Ljava/lang/String;
    const-string v4, "-"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_2

    .line 58
    array-length v1, p1

    sub-int/2addr v1, v0

    .line 59
    .local v1, "tail":I
    iget-object v4, p0, Lorg/mozilla/javascript/tools/jsc/Main;->targetName:Ljava/lang/String;

    if-eqz v4, :cond_0

    if-le v1, v5, :cond_0

    .line 60
    const-string v4, "msg.multiple.js.to.file"

    iget-object v5, p0, Lorg/mozilla/javascript/tools/jsc/Main;->targetName:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    return-object v3

    .line 63
    :cond_0
    new-array v3, v1, [Ljava/lang/String;

    .line 64
    .local v3, "result":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_1
    if-eq v4, v1, :cond_1

    .line 65
    add-int v5, v0, v4

    aget-object v5, p1, v5

    aput-object v5, v3, v4

    .line 64
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 67
    .end local v4    # "j":I
    :cond_1
    return-object v3

    .line 69
    .end local v1    # "tail":I
    .end local v3    # "result":[Ljava/lang/String;
    :cond_2
    const-string v4, "-help"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d

    const-string v4, "-h"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d

    const-string v4, "--help"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_a

    .line 75
    :cond_3
    :try_start_0
    const-string v4, "-version"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_4

    .line 76
    aget-object v4, p1, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 77
    .local v4, "version":I
    iget-object v6, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/CompilerEnvirons;->setLanguageVersion(I)V

    .line 78
    goto/16 :goto_9

    .line 80
    .end local v4    # "version":I
    :cond_4
    const-string v4, "-opt"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "-O"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    :cond_5
    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_6

    .line 81
    aget-object v4, p1, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 82
    .local v4, "optLevel":I
    iget-object v6, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/CompilerEnvirons;->setOptimizationLevel(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_2

    .line 83
    goto/16 :goto_9

    .line 88
    .end local v4    # "optLevel":I
    :cond_6
    nop

    .line 89
    const-string v4, "-nosource"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 90
    iget-object v3, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/CompilerEnvirons;->setGeneratingSource(Z)V

    .line 91
    goto/16 :goto_9

    .line 93
    :cond_7
    const-string v4, "-debug"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1c

    const-string v4, "-g"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto/16 :goto_8

    .line 97
    :cond_8
    const-string v4, "-main-method-class"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_9

    .line 98
    iget-object v3, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compiler:Lorg/mozilla/javascript/optimizer/ClassCompiler;

    aget-object v4, p1, v0

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->setMainMethodClass(Ljava/lang/String;)V

    .line 99
    goto/16 :goto_9

    .line 101
    :cond_9
    const-string v4, "-encoding"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_a

    .line 102
    aget-object v3, p1, v0

    iput-object v3, p0, Lorg/mozilla/javascript/tools/jsc/Main;->characterEncoding:Ljava/lang/String;

    .line 103
    goto/16 :goto_9

    .line 105
    :cond_a
    const-string v4, "-o"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/16 v6, 0x2e

    if-eqz v4, :cond_10

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_10

    .line 106
    aget-object v3, p1, v0

    .line 107
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 108
    .local v4, "end":I
    const-string v7, "msg.invalid.classfile.name"

    if-eqz v4, :cond_f

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_4

    .line 112
    :cond_b
    const/4 v8, 0x1

    .local v8, "j":I
    :goto_2
    if-ge v8, v4, :cond_e

    .line 113
    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 114
    .local v9, "c":C
    invoke-static {v9}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v10

    if-nez v10, :cond_d

    .line 115
    if-ne v9, v6, :cond_c

    .line 117
    add-int/lit8 v6, v4, -0x6

    if-ne v8, v6, :cond_c

    const-string v6, ".class"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 118
    invoke-virtual {v3, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 119
    goto :goto_3

    .line 122
    :cond_c
    invoke-direct {p0, v7, v3}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    goto :goto_3

    .line 112
    .end local v9    # "c":C
    :cond_d
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 126
    .end local v8    # "j":I
    :cond_e
    :goto_3
    iput-object v3, p0, Lorg/mozilla/javascript/tools/jsc/Main;->targetName:Ljava/lang/String;

    .line 127
    goto/16 :goto_9

    .line 109
    :cond_f
    :goto_4
    invoke-direct {p0, v7, v3}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    goto/16 :goto_9

    .line 129
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "end":I
    :cond_10
    const-string v4, "-observe-instruction-count"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 130
    iget-object v4, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/CompilerEnvirons;->setGenerateObserverCount(Z)V

    .line 132
    :cond_11
    const-string v4, "-package"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_17

    .line 133
    aget-object v4, p1, v0

    .line 134
    .local v4, "pkg":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    .line 135
    .local v7, "end":I
    const/4 v8, 0x0

    .restart local v8    # "j":I
    :goto_5
    if-eq v8, v7, :cond_16

    .line 136
    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 137
    .restart local v9    # "c":C
    invoke-static {v9}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v10

    if-eqz v10, :cond_15

    .line 138
    :cond_12
    add-int/lit8 v8, v8, 0x1

    if-eq v8, v7, :cond_13

    .line 139
    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 140
    invoke-static {v9}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v10

    if-nez v10, :cond_12

    .line 141
    nop

    .line 144
    :cond_13
    if-ne v8, v7, :cond_14

    .line 145
    goto :goto_6

    .line 147
    :cond_14
    if-ne v9, v6, :cond_15

    add-int/lit8 v10, v7, -0x1

    if-eq v8, v10, :cond_15

    .line 148
    nop

    .line 135
    .end local v9    # "c":C
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 151
    .restart local v9    # "c":C
    :cond_15
    const-string v1, "msg.package.name"

    iget-object v5, p0, Lorg/mozilla/javascript/tools/jsc/Main;->targetPackage:Ljava/lang/String;

    invoke-direct {p0, v1, v5}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    return-object v3

    .line 154
    .end local v8    # "j":I
    .end local v9    # "c":C
    :cond_16
    :goto_6
    iput-object v4, p0, Lorg/mozilla/javascript/tools/jsc/Main;->targetPackage:Ljava/lang/String;

    .line 155
    goto/16 :goto_9

    .line 157
    .end local v4    # "pkg":Ljava/lang/String;
    .end local v7    # "end":I
    :cond_17
    const-string v4, "-extends"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_18

    .line 158
    aget-object v3, p1, v0

    .line 161
    .local v3, "targetExtends":Ljava/lang/String;
    :try_start_1
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 164
    .local v4, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 165
    iget-object v6, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compiler:Lorg/mozilla/javascript/optimizer/ClassCompiler;

    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->setTargetExtends(Ljava/lang/Class;)V

    .line 166
    goto/16 :goto_9

    .line 162
    .end local v4    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v1

    .line 163
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    new-instance v4, Ljava/lang/Error;

    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v4

    .line 168
    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    .end local v3    # "targetExtends":Ljava/lang/String;
    :cond_18
    const-string v4, "-implements"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_1a

    .line 170
    aget-object v3, p1, v0

    .line 171
    .local v3, "targetImplements":Ljava/lang/String;
    new-instance v4, Ljava/util/StringTokenizer;

    const-string v6, ","

    invoke-direct {v4, v3, v6}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    .local v4, "st":Ljava/util/StringTokenizer;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 173
    .local v6, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    :goto_7
    invoke-virtual {v4}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v7

    if-eqz v7, :cond_19

    .line 174
    invoke-virtual {v4}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v7

    .line 176
    .local v7, "className":Ljava/lang/String;
    :try_start_2
    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    .line 179
    nop

    .line 180
    .end local v7    # "className":Ljava/lang/String;
    goto :goto_7

    .line 177
    .restart local v7    # "className":Ljava/lang/String;
    :catch_1
    move-exception v1

    .line 178
    .restart local v1    # "e":Ljava/lang/ClassNotFoundException;
    new-instance v5, Ljava/lang/Error;

    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v5

    .line 181
    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    .end local v7    # "className":Ljava/lang/String;
    :cond_19
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    new-array v7, v7, [Ljava/lang/Class;

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/Class;

    .line 182
    .local v7, "implementsClasses":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    iget-object v8, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compiler:Lorg/mozilla/javascript/optimizer/ClassCompiler;

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->setTargetImplements([Ljava/lang/Class;)V

    .line 183
    goto :goto_9

    .line 185
    .end local v3    # "targetImplements":Ljava/lang/String;
    .end local v4    # "st":Ljava/util/StringTokenizer;
    .end local v6    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    .end local v7    # "implementsClasses":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_1a
    const-string v4, "-d"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    add-int/lit8 v0, v0, 0x1

    array-length v4, p1

    if-ge v0, v4, :cond_1b

    .line 186
    aget-object v3, p1, v0

    iput-object v3, p0, Lorg/mozilla/javascript/tools/jsc/Main;->destinationDir:Ljava/lang/String;

    .line 187
    goto :goto_9

    .line 189
    :cond_1b
    invoke-static {v2}, Lorg/mozilla/javascript/tools/jsc/Main;->badUsage(Ljava/lang/String;)V

    .line 190
    return-object v3

    .line 94
    :cond_1c
    :goto_8
    iget-object v3, p0, Lorg/mozilla/javascript/tools/jsc/Main;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/CompilerEnvirons;->setGenerateDebugInfo(Z)V

    .line 95
    nop

    .line 55
    .end local v2    # "arg":Ljava/lang/String;
    :goto_9
    add-int/2addr v0, v5

    goto/16 :goto_0

    .line 85
    .restart local v2    # "arg":Ljava/lang/String;
    :catch_2
    move-exception v1

    .line 86
    .local v1, "e":Ljava/lang/NumberFormatException;
    aget-object v4, p1, v0

    invoke-static {v4}, Lorg/mozilla/javascript/tools/jsc/Main;->badUsage(Ljava/lang/String;)V

    .line 87
    return-object v3

    .line 70
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_1d
    :goto_a
    iput-boolean v5, p0, Lorg/mozilla/javascript/tools/jsc/Main;->printHelp:Z

    .line 71
    return-object v3

    .line 193
    .end local v0    # "i":I
    .end local v2    # "arg":Ljava/lang/String;
    :cond_1e
    const-string v0, "msg.no.file"

    invoke-static {v0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/tools/jsc/Main;->p(Ljava/lang/String;)V

    .line 194
    return-object v3
.end method

.method public processSource([Ljava/lang/String;)V
    .locals 17
    .param p1, "filenames"    # [Ljava/lang/String;

    .line 204
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v0, 0x0

    move v3, v0

    .local v3, "i":I
    :goto_0
    array-length v0, v2

    if-eq v3, v0, :cond_9

    .line 205
    aget-object v4, v2, v3

    .line 206
    .local v4, "filename":Ljava/lang/String;
    const-string v0, ".js"

    invoke-virtual {v4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    const-string v0, "msg.extension.not.js"

    invoke-direct {v1, v0, v4}, Lorg/mozilla/javascript/tools/jsc/Main;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    return-void

    .line 210
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v5, v0

    .line 211
    .local v5, "f":Ljava/io/File;
    invoke-direct {v1, v5}, Lorg/mozilla/javascript/tools/jsc/Main;->readSource(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    .line 212
    .local v6, "source":Ljava/lang/String;
    if-nez v6, :cond_1

    return-void

    .line 214
    :cond_1
    iget-object v0, v1, Lorg/mozilla/javascript/tools/jsc/Main;->targetName:Ljava/lang/String;

    .line 215
    .local v0, "mainClassName":Ljava/lang/String;
    if-nez v0, :cond_2

    .line 216
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 217
    .local v7, "name":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x3

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 218
    .local v8, "nojs":Ljava/lang/String;
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/tools/jsc/Main;->getClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 220
    .end local v7    # "name":Ljava/lang/String;
    .end local v8    # "nojs":Ljava/lang/String;
    :cond_2
    iget-object v7, v1, Lorg/mozilla/javascript/tools/jsc/Main;->targetPackage:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_3

    .line 221
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lorg/mozilla/javascript/tools/jsc/Main;->targetPackage:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    goto :goto_1

    .line 220
    :cond_3
    move-object v7, v0

    .line 224
    .end local v0    # "mainClassName":Ljava/lang/String;
    .local v7, "mainClassName":Ljava/lang/String;
    :goto_1
    iget-object v0, v1, Lorg/mozilla/javascript/tools/jsc/Main;->compiler:Lorg/mozilla/javascript/optimizer/ClassCompiler;

    const/4 v8, 0x1

    invoke-virtual {v0, v6, v4, v8, v7}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compileToClassFiles(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)[Ljava/lang/Object;

    move-result-object v8

    .line 225
    .local v8, "compiled":[Ljava/lang/Object;
    if-eqz v8, :cond_8

    array-length v0, v8

    if-nez v0, :cond_4

    goto/16 :goto_6

    .line 229
    :cond_4
    const/4 v0, 0x0

    .line 230
    .local v0, "targetTopDir":Ljava/io/File;
    iget-object v9, v1, Lorg/mozilla/javascript/tools/jsc/Main;->destinationDir:Ljava/lang/String;

    if-eqz v9, :cond_5

    .line 231
    new-instance v9, Ljava/io/File;

    iget-object v10, v1, Lorg/mozilla/javascript/tools/jsc/Main;->destinationDir:Ljava/lang/String;

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v9

    goto :goto_2

    .line 233
    :cond_5
    invoke-virtual {v5}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v9

    .line 234
    .local v9, "parent":Ljava/lang/String;
    if-eqz v9, :cond_6

    .line 235
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v10

    move-object v9, v0

    goto :goto_2

    .line 234
    :cond_6
    move-object v9, v0

    .line 238
    .end local v0    # "targetTopDir":Ljava/io/File;
    .local v9, "targetTopDir":Ljava/io/File;
    :goto_2
    const/4 v0, 0x0

    move v10, v0

    .local v10, "j":I
    :goto_3
    array-length v0, v8

    if-eq v10, v0, :cond_7

    .line 239
    aget-object v0, v8, v10

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 240
    .local v11, "className":Ljava/lang/String;
    add-int/lit8 v0, v10, 0x1

    aget-object v0, v8, v0

    check-cast v0, [B

    move-object v12, v0

    check-cast v12, [B

    .line 242
    .local v12, "bytes":[B
    :try_start_0
    invoke-direct {v1, v9, v11}, Lorg/mozilla/javascript/tools/jsc/Main;->getOutputFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    move-object v13, v0

    .line 243
    .local v13, "outfile":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v14, v0

    .line 244
    .local v14, "os":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v14, v12}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 245
    :try_start_2
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 248
    .end local v13    # "outfile":Ljava/io/File;
    .end local v14    # "os":Ljava/io/FileOutputStream;
    goto :goto_5

    .line 243
    .restart local v13    # "outfile":Ljava/io/File;
    .restart local v14    # "os":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v0

    move-object v15, v0

    .end local v3    # "i":I
    .end local v4    # "filename":Ljava/lang/String;
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "source":Ljava/lang/String;
    .end local v7    # "mainClassName":Ljava/lang/String;
    .end local v8    # "compiled":[Ljava/lang/Object;
    .end local v9    # "targetTopDir":Ljava/io/File;
    .end local v10    # "j":I
    .end local v11    # "className":Ljava/lang/String;
    .end local v12    # "bytes":[B
    .end local v13    # "outfile":Ljava/io/File;
    .end local v14    # "os":Ljava/io/FileOutputStream;
    .end local p1    # "filenames":[Ljava/lang/String;
    :try_start_3
    throw v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 245
    .restart local v3    # "i":I
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v5    # "f":Ljava/io/File;
    .restart local v6    # "source":Ljava/lang/String;
    .restart local v7    # "mainClassName":Ljava/lang/String;
    .restart local v8    # "compiled":[Ljava/lang/Object;
    .restart local v9    # "targetTopDir":Ljava/io/File;
    .restart local v10    # "j":I
    .restart local v11    # "className":Ljava/lang/String;
    .restart local v12    # "bytes":[B
    .restart local v13    # "outfile":Ljava/io/File;
    .restart local v14    # "os":Ljava/io/FileOutputStream;
    .restart local p1    # "filenames":[Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v16, v0

    :try_start_4
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v15, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "i":I
    .end local v4    # "filename":Ljava/lang/String;
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "source":Ljava/lang/String;
    .end local v7    # "mainClassName":Ljava/lang/String;
    .end local v8    # "compiled":[Ljava/lang/Object;
    .end local v9    # "targetTopDir":Ljava/io/File;
    .end local v10    # "j":I
    .end local v11    # "className":Ljava/lang/String;
    .end local v12    # "bytes":[B
    .end local p1    # "filenames":[Ljava/lang/String;
    :goto_4
    throw v16
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 246
    .end local v13    # "outfile":Ljava/io/File;
    .end local v14    # "os":Ljava/io/FileOutputStream;
    .restart local v3    # "i":I
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v5    # "f":Ljava/io/File;
    .restart local v6    # "source":Ljava/lang/String;
    .restart local v7    # "mainClassName":Ljava/lang/String;
    .restart local v8    # "compiled":[Ljava/lang/Object;
    .restart local v9    # "targetTopDir":Ljava/io/File;
    .restart local v10    # "j":I
    .restart local v11    # "className":Ljava/lang/String;
    .restart local v12    # "bytes":[B
    .restart local p1    # "filenames":[Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 247
    .local v0, "ioe":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/tools/jsc/Main;->addFormatedError(Ljava/lang/String;)V

    .line 238
    .end local v0    # "ioe":Ljava/io/IOException;
    .end local v11    # "className":Ljava/lang/String;
    .end local v12    # "bytes":[B
    :goto_5
    add-int/lit8 v10, v10, 0x2

    move-object/from16 v2, p1

    goto :goto_3

    .line 204
    .end local v4    # "filename":Ljava/lang/String;
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "source":Ljava/lang/String;
    .end local v7    # "mainClassName":Ljava/lang/String;
    .end local v8    # "compiled":[Ljava/lang/Object;
    .end local v9    # "targetTopDir":Ljava/io/File;
    .end local v10    # "j":I
    :cond_7
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, p1

    goto/16 :goto_0

    .line 226
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v5    # "f":Ljava/io/File;
    .restart local v6    # "source":Ljava/lang/String;
    .restart local v7    # "mainClassName":Ljava/lang/String;
    .restart local v8    # "compiled":[Ljava/lang/Object;
    :cond_8
    :goto_6
    return-void

    .line 251
    .end local v3    # "i":I
    .end local v4    # "filename":Ljava/lang/String;
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "source":Ljava/lang/String;
    .end local v7    # "mainClassName":Ljava/lang/String;
    .end local v8    # "compiled":[Ljava/lang/Object;
    :cond_9
    return-void
.end method
