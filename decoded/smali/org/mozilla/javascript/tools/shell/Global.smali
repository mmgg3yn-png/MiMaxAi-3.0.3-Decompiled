.class public Lorg/mozilla/javascript/tools/shell/Global;
.super Lorg/mozilla/javascript/ImporterTopLevel;
.source "Global.java"


# static fields
.field static final serialVersionUID:J = 0x37ea591919c223d5L


# instance fields
.field attemptedJLineLoad:Z

.field private console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

.field private doctestCanonicalizations:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private errStream:Ljava/io/PrintStream;

.field history:Lorg/mozilla/javascript/NativeArray;

.field private inStream:Ljava/io/InputStream;

.field initialized:Z

.field private outStream:Ljava/io/PrintStream;

.field private prompts:[Ljava/lang/String;

.field private quitAction:Lorg/mozilla/javascript/tools/shell/QuitAction;

.field private sealedStdLib:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 79
    invoke-direct {p0}, Lorg/mozilla/javascript/ImporterTopLevel;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->sealedStdLib:Z

    .line 76
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "js> "

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "  > "

    aput-object v2, v1, v0

    iput-object v1, p0, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    .line 79
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Context;)V
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 81
    invoke-direct {p0}, Lorg/mozilla/javascript/ImporterTopLevel;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->sealedStdLib:Z

    .line 76
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "js> "

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "  > "

    aput-object v2, v1, v0

    iput-object v1, p0, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    .line 82
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/tools/shell/Global;->init(Lorg/mozilla/javascript/Context;)V

    .line 83
    return-void
.end method

.method public static defineClass(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 287
    invoke-static {p2}, Lorg/mozilla/javascript/tools/shell/Global;->getClass([Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    .line 288
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v1, Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 291
    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)V

    .line 292
    return-void

    .line 289
    :cond_0
    const-string v1, "msg.must.implement.Scriptable"

    invoke-static {v1}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static deserialize(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 350
    array-length v0, p2

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 353
    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 354
    .local v0, "filename":Ljava/lang/String;
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 355
    .local v1, "fis":Ljava/io/FileInputStream;
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 356
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    new-instance v3, Lorg/mozilla/javascript/serialize/ScriptableInputStream;

    invoke-direct {v3, v1, v2}, Lorg/mozilla/javascript/serialize/ScriptableInputStream;-><init>(Ljava/io/InputStream;Lorg/mozilla/javascript/Scriptable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 357
    .local v3, "in":Ljava/io/ObjectInputStream;
    :try_start_1
    invoke-virtual {v3}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v4

    .line 358
    .local v4, "deserialized":Ljava/lang/Object;
    invoke-static {v4, v2}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 359
    :try_start_2
    invoke-virtual {v3}, Ljava/io/ObjectInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 360
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 358
    return-object v5

    .line 356
    .end local v4    # "deserialized":Ljava/lang/Object;
    :catchall_0
    move-exception v4

    .end local v0    # "filename":Ljava/lang/String;
    .end local v1    # "fis":Ljava/io/FileInputStream;
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "in":Ljava/io/ObjectInputStream;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "args":[Ljava/lang/Object;
    .end local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 359
    .restart local v0    # "filename":Ljava/lang/String;
    .restart local v1    # "fis":Ljava/io/FileInputStream;
    .restart local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v3    # "in":Ljava/io/ObjectInputStream;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "args":[Ljava/lang/Object;
    .restart local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-virtual {v3}, Ljava/io/ObjectInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v6

    :try_start_5
    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "filename":Ljava/lang/String;
    .end local v1    # "fis":Ljava/io/FileInputStream;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "args":[Ljava/lang/Object;
    .end local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :goto_0
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 354
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "in":Ljava/io/ObjectInputStream;
    .restart local v0    # "filename":Ljava/lang/String;
    .restart local v1    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "args":[Ljava/lang/Object;
    .restart local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :catchall_3
    move-exception v2

    .end local v0    # "filename":Ljava/lang/String;
    .end local v1    # "fis":Ljava/io/FileInputStream;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "args":[Ljava/lang/Object;
    .end local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 360
    .restart local v0    # "filename":Ljava/lang/String;
    .restart local v1    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "args":[Ljava/lang/Object;
    .restart local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :catchall_4
    move-exception v3

    :try_start_7
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_1

    :catchall_5
    move-exception v4

    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3

    .line 351
    .end local v0    # "filename":Ljava/lang/String;
    .end local v1    # "fis":Ljava/io/FileInputStream;
    :cond_0
    const-string v0, "Expected a filename to read the serialization from"

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0
.end method

.method private static doPrint([Ljava/lang/Object;Lorg/mozilla/javascript/Function;Z)Ljava/lang/Object;
    .locals 3
    .param p0, "args"    # [Ljava/lang/Object;
    .param p1, "funObj"    # Lorg/mozilla/javascript/Function;
    .param p2, "newline"    # Z

    .line 207
    invoke-static {p1}, Lorg/mozilla/javascript/tools/shell/Global;->getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v0

    .line 208
    .local v0, "out":Ljava/io/PrintStream;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 209
    if-lez v1, :cond_0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 212
    :cond_0
    aget-object v2, p0, v1

    invoke-static {v2}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 214
    .local v2, "s":Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 208
    .end local v2    # "s":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 216
    .end local v1    # "i":I
    :cond_1
    if-eqz p2, :cond_2

    .line 217
    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    .line 219
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Context;->getUndefinedValue()Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static doctest(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 390
    array-length v0, p2

    if-nez v0, :cond_0

    .line 391
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    .line 393
    :cond_0
    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 394
    .local v0, "session":Ljava/lang/String;
    invoke-static {p3}, Lorg/mozilla/javascript/tools/shell/Global;->getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v7

    .line 395
    .local v7, "global":Lorg/mozilla/javascript/tools/shell/Global;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    move-object v3, v7

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/tools/shell/Global;->runDoctest(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method private doctestOutputMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 10
    .param p1, "expected"    # Ljava/lang/String;
    .param p2, "actual"    # Ljava/lang/String;

    .line 481
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 482
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\r\n"

    const-string v2, "\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 483
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 484
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->doctestCanonicalizations:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 485
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 486
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 487
    :cond_1
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 494
    :cond_2
    const-string v0, "@[0-9a-fA-F]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 495
    .local v0, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 496
    .local v2, "expectedMatcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 498
    .local v3, "actualMatcher":Ljava/util/regex/Matcher;
    :goto_1
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_3

    return v5

    .line 499
    :cond_3
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_4

    return v5

    .line 500
    :cond_4
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    if-eq v4, v6, :cond_5

    return v5

    .line 501
    :cond_5
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    .line 502
    .local v4, "start":I
    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    return v5

    .line 503
    :cond_6
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    .line 504
    .local v6, "expectedGroup":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v7

    .line 505
    .local v7, "actualGroup":Ljava/lang/String;
    iget-object v8, p0, Lorg/mozilla/javascript/tools/shell/Global;->doctestCanonicalizations:Ljava/util/HashMap;

    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 506
    .local v8, "mapping":Ljava/lang/String;
    if-nez v8, :cond_7

    .line 507
    iget-object v5, p0, Lorg/mozilla/javascript/tools/shell/Global;->doctestCanonicalizations:Ljava/util/HashMap;

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    invoke-virtual {p1, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 509
    :cond_7
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_8

    .line 510
    return v5

    .line 512
    :cond_8
    :goto_2
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    return v1

    .line 513
    .end local v4    # "start":I
    .end local v6    # "expectedGroup":Ljava/lang/String;
    .end local v7    # "actualGroup":Ljava/lang/String;
    .end local v8    # "mapping":Ljava/lang/String;
    :cond_9
    goto :goto_1
.end method

.method public static gc(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 0
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 187
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 188
    return-void
.end method

.method private static getCharCodingFromType(Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "type"    # Ljava/lang/String;

    .line 1068
    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1069
    .local v0, "i":I
    if-ltz v0, :cond_4

    .line 1070
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 1071
    .local v1, "end":I
    add-int/lit8 v0, v0, 0x1

    .line 1072
    :goto_0
    const/16 v8, 0x20

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v2, v8, :cond_0

    .line 1073
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1075
    :cond_0
    const-string v9, "charset"

    .line 1076
    .local v9, "charset":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v3, 0x1

    move-object v2, v9

    move-object v5, p0

    move v6, v0

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1077
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    .line 1078
    :goto_1
    if-eq v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v2, v8, :cond_1

    .line 1079
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1081
    :cond_1
    if-eq v0, v1, :cond_4

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3d

    if-ne v2, v3, :cond_4

    .line 1082
    add-int/lit8 v0, v0, 0x1

    .line 1083
    :goto_2
    if-eq v0, v1, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v2, v8, :cond_2

    .line 1084
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1086
    :cond_2
    if-eq v0, v1, :cond_4

    .line 1089
    :goto_3
    add-int/lit8 v2, v1, -0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    .line 1090
    add-int/lit8 v1, v1, -0x1

    goto :goto_3

    .line 1092
    :cond_3
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1097
    .end local v1    # "end":I
    .end local v9    # "charset":Ljava/lang/String;
    :cond_4
    const/4 v1, 0x0

    return-object v1
.end method

.method private static getClass([Ljava/lang/Object;)Ljava/lang/Class;
    .locals 4
    .param p0, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 316
    array-length v0, p0

    if-eqz v0, :cond_1

    .line 319
    const/4 v0, 0x0

    aget-object v1, p0, v0

    .line 320
    .local v1, "arg0":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/Wrapper;

    if-eqz v2, :cond_0

    .line 321
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v2}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v2

    .line 322
    .local v2, "wrapped":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Class;

    if-eqz v3, :cond_0

    move-object v0, v2

    check-cast v0, Ljava/lang/Class;

    return-object v0

    .line 324
    .end local v2    # "wrapped":Ljava/lang/Object;
    :cond_0
    aget-object v0, p0, v0

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 326
    .local v0, "className":Ljava/lang/String;
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 327
    :catch_0
    move-exception v2

    .line 328
    .local v2, "cnfe":Ljava/lang/ClassNotFoundException;
    const-string v3, "msg.class.not.found"

    invoke-static {v3, v0}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 317
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "arg0":Ljava/lang/Object;
    .end local v2    # "cnfe":Ljava/lang/ClassNotFoundException;
    :cond_1
    const-string v0, "msg.expected.string.arg"

    invoke-static {v0}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;
    .locals 3
    .param p0, "function"    # Lorg/mozilla/javascript/Function;

    .line 843
    invoke-interface {p0}, Lorg/mozilla/javascript/Function;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 844
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/tools/shell/Global;

    if-eqz v1, :cond_0

    .line 846
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/tools/shell/Global;

    return-object v1

    .line 845
    :cond_0
    const-string v1, "msg.bad.shell.function.scope"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static help(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 182
    invoke-static {p3}, Lorg/mozilla/javascript/tools/shell/Global;->getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v0

    .line 183
    .local v0, "out":Ljava/io/PrintStream;
    const-string v1, "msg.help"

    invoke-static {v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 184
    return-void
.end method

.method public static load(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 254
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    .line 255
    .local v2, "arg":Ljava/lang/Object;
    invoke-static {v2}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 257
    .local v3, "file":Ljava/lang/String;
    :try_start_0
    invoke-static {p0, p1, v3}, Lorg/mozilla/javascript/tools/shell/Main;->processFile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/VirtualMachineError; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    nop

    .line 254
    .end local v2    # "arg":Ljava/lang/Object;
    .end local v3    # "file":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 263
    .restart local v2    # "arg":Ljava/lang/Object;
    .restart local v3    # "file":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 265
    .local v0, "ex":Ljava/lang/VirtualMachineError;
    invoke-virtual {v0}, Ljava/lang/VirtualMachineError;->printStackTrace()V

    .line 266
    const-string v1, "msg.uncaughtJSException"

    invoke-virtual {v0}, Ljava/lang/VirtualMachineError;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 267
    .local v1, "msg":Ljava/lang/String;
    invoke-static {v1}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4

    .line 258
    .end local v0    # "ex":Ljava/lang/VirtualMachineError;
    .end local v1    # "msg":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 259
    .local v0, "ioex":Ljava/io/IOException;
    nop

    .line 261
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 260
    const-string v4, "msg.couldnt.read.source"

    invoke-static {v4, v3, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 262
    .restart local v1    # "msg":Ljava/lang/String;
    invoke-static {v1}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4

    .line 270
    .end local v0    # "ioex":Ljava/io/IOException;
    .end local v1    # "msg":Ljava/lang/String;
    .end local v2    # "arg":Ljava/lang/Object;
    .end local v3    # "file":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public static loadClass(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 307
    invoke-static {p2}, Lorg/mozilla/javascript/tools/shell/Global;->getClass([Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    .line 308
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v1, Lorg/mozilla/javascript/Script;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 311
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Script;

    .line 312
    .local v1, "script":Lorg/mozilla/javascript/Script;
    invoke-interface {v1, p0, p1}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    .line 313
    return-void

    .line 309
    .end local v1    # "script":Lorg/mozilla/javascript/Script;
    :cond_0
    const-string v1, "msg.must.implement.Script"

    invoke-static {v1}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private loadJLine(Ljava/nio/charset/Charset;)Z
    .locals 2
    .param p1, "cs"    # Ljava/nio/charset/Charset;

    .line 794
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->attemptedJLineLoad:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 796
    iput-boolean v1, p0, Lorg/mozilla/javascript/tools/shell/Global;->attemptedJLineLoad:Z

    .line 797
    invoke-static {p0, p1}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->getConsole(Lorg/mozilla/javascript/Scriptable;Ljava/nio/charset/Charset;)Lorg/mozilla/javascript/tools/shell/ShellConsole;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    .line 799
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method static pipe(ZLjava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 5
    .param p0, "fromProcess"    # Z
    .param p1, "from"    # Ljava/io/InputStream;
    .param p2, "to"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 923
    const/16 v0, 0x1000

    .line 924
    .local v0, "SIZE":I
    const/16 v1, 0x1000

    :try_start_0
    new-array v2, v1, [B

    .line 927
    .local v2, "buffer":[B
    :goto_0
    const/4 v3, 0x0

    if-nez p0, :cond_0

    .line 928
    invoke-virtual {p1, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .local v4, "n":I
    goto :goto_1

    .line 931
    .end local v4    # "n":I
    :cond_0
    :try_start_1
    invoke-virtual {p1, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 935
    .restart local v4    # "n":I
    nop

    .line 937
    :goto_1
    if-gez v4, :cond_1

    .line 938
    goto :goto_3

    .line 940
    :cond_1
    if-eqz p0, :cond_2

    .line 941
    :try_start_2
    invoke-virtual {p2, v2, v3, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 942
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 945
    :cond_2
    :try_start_3
    invoke-virtual {p2, v2, v3, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 946
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 950
    nop

    .line 952
    .end local v4    # "n":I
    :goto_2
    goto :goto_0

    .line 947
    .restart local v4    # "n":I
    :catch_0
    move-exception v1

    .line 949
    .local v1, "ex":Ljava/io/IOException;
    goto :goto_3

    .line 932
    .end local v1    # "ex":Ljava/io/IOException;
    .end local v4    # "n":I
    :catch_1
    move-exception v1

    .line 934
    .restart local v1    # "ex":Ljava/io/IOException;
    nop

    .line 955
    .end local v0    # "SIZE":I
    .end local v1    # "ex":Ljava/io/IOException;
    .end local v2    # "buffer":[B
    :goto_3
    if-eqz p0, :cond_3

    .line 956
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_4

    .line 958
    :cond_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 963
    :goto_4
    goto :goto_5

    .line 960
    :catch_2
    move-exception v0

    .line 964
    nop

    .line 965
    :goto_5
    return-void

    .line 954
    :catchall_0
    move-exception v0

    .line 955
    if-eqz p0, :cond_4

    .line 956
    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_6

    .line 958
    :cond_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 963
    :goto_6
    goto :goto_7

    .line 960
    :catch_3
    move-exception v1

    .line 964
    :goto_7
    throw v0
.end method

.method public static print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 198
    const/4 v0, 0x1

    invoke-static {p2, p3, v0}, Lorg/mozilla/javascript/tools/shell/Global;->doPrint([Ljava/lang/Object;Lorg/mozilla/javascript/Function;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static quit(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 228
    invoke-static {p3}, Lorg/mozilla/javascript/tools/shell/Global;->getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    .line 229
    .local v0, "global":Lorg/mozilla/javascript/tools/shell/Global;
    iget-object v1, v0, Lorg/mozilla/javascript/tools/shell/Global;->quitAction:Lorg/mozilla/javascript/tools/shell/QuitAction;

    if-eqz v1, :cond_1

    .line 230
    array-length v1, p2

    const/4 v2, 0x0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    aget-object v1, p2, v2

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    :goto_0
    move v1, v2

    .line 231
    .local v1, "exitCode":I
    iget-object v2, v0, Lorg/mozilla/javascript/tools/shell/Global;->quitAction:Lorg/mozilla/javascript/tools/shell/QuitAction;

    invoke-interface {v2, p0, v1}, Lorg/mozilla/javascript/tools/shell/QuitAction;->quit(Lorg/mozilla/javascript/Context;I)V

    .line 233
    .end local v1    # "exitCode":I
    :cond_1
    return-void
.end method

.method public static readFile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 746
    array-length v0, p2

    if-eqz v0, :cond_1

    .line 749
    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 750
    .local v0, "path":Ljava/lang/String;
    const/4 v1, 0x0

    .line 751
    .local v1, "charCoding":Ljava/lang/String;
    array-length v2, p2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-lt v2, v3, :cond_0

    .line 752
    aget-object v2, p2, v4

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 755
    :cond_0
    invoke-static {v0, v1, v4}, Lorg/mozilla/javascript/tools/shell/Global;->readUrl(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 747
    .end local v0    # "path":Ljava/lang/String;
    .end local v1    # "charCoding":Ljava/lang/String;
    :cond_1
    const-string v0, "msg.shell.readFile.bad.args"

    invoke-static {v0}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static readReader(Ljava/io/Reader;)Ljava/lang/String;
    .locals 1
    .param p0, "reader"    # Ljava/io/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1101
    const/16 v0, 0x1000

    invoke-static {p0, v0}, Lorg/mozilla/javascript/tools/shell/Global;->readReader(Ljava/io/Reader;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readReader(Ljava/io/Reader;I)Ljava/lang/String;
    .locals 5
    .param p0, "reader"    # Ljava/io/Reader;
    .param p1, "initialBufferSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1105
    new-array v0, p1, [C

    .line 1106
    .local v0, "buffer":[C
    const/4 v1, 0x0

    .line 1108
    .local v1, "offset":I
    :goto_0
    array-length v2, v0

    sub-int/2addr v2, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/Reader;->read([CII)I

    move-result v2

    .line 1109
    .local v2, "n":I
    const/4 v3, 0x0

    if-gez v2, :cond_0

    .line 1110
    nop

    .line 1119
    .end local v2    # "n":I
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v3, v1}, Ljava/lang/String;-><init>([CII)V

    return-object v2

    .line 1112
    .restart local v2    # "n":I
    :cond_0
    add-int/2addr v1, v2

    .line 1113
    array-length v4, v0

    if-ne v1, v4, :cond_1

    .line 1114
    array-length v4, v0

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [C

    .line 1115
    .local v4, "tmp":[C
    invoke-static {v0, v3, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1116
    move-object v0, v4

    .line 1118
    .end local v2    # "n":I
    .end local v4    # "tmp":[C
    :cond_1
    goto :goto_0
.end method

.method public static readUrl(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 774
    array-length v0, p2

    if-eqz v0, :cond_1

    .line 777
    const/4 v0, 0x0

    aget-object v1, p2, v0

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 778
    .local v1, "url":Ljava/lang/String;
    const/4 v2, 0x0

    .line 779
    .local v2, "charCoding":Ljava/lang/String;
    array-length v3, p2

    const/4 v4, 0x2

    if-lt v3, v4, :cond_0

    .line 780
    const/4 v3, 0x1

    aget-object v3, p2, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 783
    :cond_0
    invoke-static {v1, v2, v0}, Lorg/mozilla/javascript/tools/shell/Global;->readUrl(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 775
    .end local v1    # "url":Ljava/lang/String;
    .end local v2    # "charCoding":Ljava/lang/String;
    :cond_1
    const-string v0, "msg.shell.readUrl.bad.args"

    invoke-static {v0}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static readUrl(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 8
    .param p0, "filePath"    # Ljava/lang/String;
    .param p1, "charCoding"    # Ljava/lang/String;
    .param p2, "urlIsFile"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1005
    const/4 v0, 0x0

    .line 1007
    .local v0, "is":Ljava/io/InputStream;
    if-nez p2, :cond_2

    .line 1008
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1009
    .local v1, "urlObj":Ljava/net/URL;
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    .line 1010
    .local v2, "uc":Ljava/net/URLConnection;
    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    move-object v0, v3

    .line 1011
    invoke-virtual {v2}, Ljava/net/URLConnection;->getContentLength()I

    move-result v3

    .line 1012
    .local v3, "chunkLength":I
    if-gtz v3, :cond_0

    const/16 v3, 0x400

    .line 1013
    :cond_0
    if-nez p1, :cond_1

    .line 1014
    invoke-virtual {v2}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4

    .line 1015
    .local v4, "type":Ljava/lang/String;
    if-eqz v4, :cond_1

    .line 1016
    invoke-static {v4}, Lorg/mozilla/javascript/tools/shell/Global;->getCharCodingFromType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object p1, v5

    .line 1019
    .end local v1    # "urlObj":Ljava/net/URL;
    .end local v2    # "uc":Ljava/net/URLConnection;
    .end local v4    # "type":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 1020
    .end local v3    # "chunkLength":I
    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1021
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1023
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1026
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 1027
    .local v2, "length":J
    long-to-int v4, v2

    .line 1028
    .local v4, "chunkLength":I
    int-to-long v5, v4

    cmp-long v5, v5, v2

    if-nez v5, :cond_7

    .line 1030
    if-nez v4, :cond_4

    .line 1031
    const-string v5, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1044
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1031
    :cond_3
    return-object v5

    .line 1034
    :cond_4
    :try_start_1
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v0, v5

    move v3, v4

    .line 1037
    .end local v1    # "f":Ljava/io/File;
    .end local v2    # "length":J
    .end local v4    # "chunkLength":I
    .restart local v3    # "chunkLength":I
    :goto_0
    new-instance v1, Ljava/io/InputStreamReader;

    if-nez p1, :cond_5

    .line 1040
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_5
    move-object v2, p1

    :goto_1
    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 1037
    .local v1, "r":Ljava/io/Reader;
    nop

    .line 1041
    :try_start_2
    invoke-static {v1, v3}, Lorg/mozilla/javascript/tools/shell/Global;->readReader(Ljava/io/Reader;I)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1042
    :try_start_3
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1044
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1041
    :cond_6
    return-object v2

    .line 1037
    :catchall_0
    move-exception v2

    .end local v0    # "is":Ljava/io/InputStream;
    .end local v1    # "r":Ljava/io/Reader;
    .end local v3    # "chunkLength":I
    .end local p0    # "filePath":Ljava/lang/String;
    .end local p1    # "charCoding":Ljava/lang/String;
    .end local p2    # "urlIsFile":Z
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1042
    .restart local v0    # "is":Ljava/io/InputStream;
    .restart local v1    # "r":Ljava/io/Reader;
    .restart local v3    # "chunkLength":I
    .restart local p0    # "filePath":Ljava/lang/String;
    .restart local p1    # "charCoding":Ljava/lang/String;
    .restart local p2    # "urlIsFile":Z
    :catchall_1
    move-exception v4

    :try_start_5
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v5

    :try_start_6
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "is":Ljava/io/InputStream;
    .end local p0    # "filePath":Ljava/lang/String;
    .end local p1    # "charCoding":Ljava/lang/String;
    .end local p2    # "urlIsFile":Z
    :goto_2
    throw v4

    .line 1028
    .end local v3    # "chunkLength":I
    .restart local v0    # "is":Ljava/io/InputStream;
    .local v1, "f":Ljava/io/File;
    .restart local v2    # "length":J
    .restart local v4    # "chunkLength":I
    .restart local p0    # "filePath":Ljava/lang/String;
    .restart local p1    # "charCoding":Ljava/lang/String;
    .restart local p2    # "urlIsFile":Z
    :cond_7
    new-instance v5, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Too big file size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "is":Ljava/io/InputStream;
    .end local p0    # "filePath":Ljava/lang/String;
    .end local p1    # "charCoding":Ljava/lang/String;
    .end local p2    # "urlIsFile":Z
    throw v5

    .line 1024
    .end local v2    # "length":J
    .end local v4    # "chunkLength":I
    .restart local v0    # "is":Ljava/io/InputStream;
    .restart local p0    # "filePath":Ljava/lang/String;
    .restart local p1    # "charCoding":Ljava/lang/String;
    .restart local p2    # "urlIsFile":Z
    :cond_8
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot read file: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "is":Ljava/io/InputStream;
    .end local p0    # "filePath":Ljava/lang/String;
    .end local p1    # "charCoding":Ljava/lang/String;
    .end local p2    # "urlIsFile":Z
    throw v2

    .line 1022
    .restart local v0    # "is":Ljava/io/InputStream;
    .restart local p0    # "filePath":Ljava/lang/String;
    .restart local p1    # "charCoding":Ljava/lang/String;
    .restart local p2    # "urlIsFile":Z
    :cond_9
    new-instance v2, Ljava/io/FileNotFoundException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File not found: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    .end local v0    # "is":Ljava/io/InputStream;
    .end local p0    # "filePath":Ljava/lang/String;
    .end local p1    # "charCoding":Ljava/lang/String;
    .end local p2    # "urlIsFile":Z
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1044
    .end local v1    # "f":Ljava/io/File;
    .restart local v0    # "is":Ljava/io/InputStream;
    .restart local p0    # "filePath":Ljava/lang/String;
    .restart local p1    # "charCoding":Ljava/lang/String;
    .restart local p2    # "urlIsFile":Z
    :catchall_3
    move-exception v1

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1045
    :cond_a
    throw v1
.end method

.method public static readline(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1059
    invoke-static {p3}, Lorg/mozilla/javascript/tools/shell/Global;->getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    .line 1061
    .local v0, "self":Lorg/mozilla/javascript/tools/shell/Global;
    array-length v1, p2

    if-lez v1, :cond_0

    .line 1062
    iget-object v1, v0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    const/4 v2, 0x0

    aget-object v2, p2, v2

    invoke-static {v2}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->readLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1064
    :cond_0
    iget-object v1, v0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->readLine()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 2
    .param p0, "msgId"    # Ljava/lang/String;

    .line 1123
    invoke-static {p0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1124
    .local v0, "message":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    return-object v1
.end method

.method static reportRuntimeError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 2
    .param p0, "msgId"    # Ljava/lang/String;
    .param p1, "msgArg"    # Ljava/lang/String;

    .line 1128
    invoke-static {p0, p1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1129
    .local v0, "message":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    return-object v1
.end method

.method public static runCommand(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 25
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 602
    move-object/from16 v0, p2

    array-length v1, v0

    .line 603
    .local v1, "L":I
    if-eqz v1, :cond_17

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    aget-object v3, v0, v2

    instance-of v3, v3, Lorg/mozilla/javascript/Scriptable;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    move-object/from16 v1, p0

    goto/16 :goto_d

    .line 606
    :cond_1
    :goto_0
    const/4 v3, 0x0

    .line 607
    .local v3, "wd":Ljava/io/File;
    const/4 v4, 0x0

    .line 608
    .local v4, "in":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "out":Ljava/io/OutputStream;
    const/4 v6, 0x0

    .line 609
    .local v6, "err":Ljava/io/OutputStream;
    const/4 v7, 0x0

    .local v7, "outBytes":Ljava/io/ByteArrayOutputStream;
    const/4 v8, 0x0

    .line 610
    .local v8, "errBytes":Ljava/io/ByteArrayOutputStream;
    const/4 v9, 0x0

    .local v9, "outObj":Ljava/lang/Object;
    const/4 v10, 0x0

    .line 611
    .local v10, "errObj":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 612
    .local v11, "environment":[Ljava/lang/String;
    const/4 v12, 0x0

    .line 613
    .local v12, "params":Lorg/mozilla/javascript/Scriptable;
    const/4 v13, 0x0

    .line 614
    .local v13, "addArgs":[Ljava/lang/Object;
    add-int/lit8 v14, v1, -0x1

    aget-object v14, v0, v14

    instance-of v14, v14, Lorg/mozilla/javascript/Scriptable;

    const-string v15, "err"

    const-string v2, "output"

    if-eqz v14, :cond_f

    .line 615
    add-int/lit8 v14, v1, -0x1

    aget-object v14, v0, v14

    move-object v12, v14

    check-cast v12, Lorg/mozilla/javascript/Scriptable;

    .line 616
    add-int/lit8 v1, v1, -0x1

    .line 617
    const-string v14, "env"

    invoke-static {v12, v14}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 618
    .local v14, "envObj":Ljava/lang/Object;
    move/from16 v17, v1

    .end local v1    # "L":I
    .local v17, "L":I
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v14, v1, :cond_7

    .line 619
    if-nez v14, :cond_2

    .line 620
    const/4 v1, 0x0

    new-array v11, v1, [Ljava/lang/String;

    move-object/from16 v16, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    goto/16 :goto_3

    .line 622
    :cond_2
    instance-of v1, v14, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_6

    .line 625
    move-object v1, v14

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 626
    .local v1, "envHash":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v16, v3

    .end local v3    # "wd":Ljava/io/File;
    .local v16, "wd":Ljava/io/File;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptableObject;->getPropertyIds(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v3

    .line 627
    .local v3, "ids":[Ljava/lang/Object;
    move-object/from16 v18, v4

    .end local v4    # "in":Ljava/io/InputStream;
    .local v18, "in":Ljava/io/InputStream;
    array-length v4, v3

    new-array v11, v4, [Ljava/lang/String;

    .line 628
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    move-object/from16 v19, v5

    .end local v5    # "out":Ljava/io/OutputStream;
    .local v19, "out":Ljava/io/OutputStream;
    array-length v5, v3

    if-eq v4, v5, :cond_5

    .line 629
    aget-object v5, v3, v4

    .line 631
    .local v5, "keyObj":Ljava/lang/Object;
    move-object/from16 v20, v3

    .end local v3    # "ids":[Ljava/lang/Object;
    .local v20, "ids":[Ljava/lang/Object;
    instance-of v3, v5, Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 632
    move-object v3, v5

    check-cast v3, Ljava/lang/String;

    .line 633
    .local v3, "key":Ljava/lang/String;
    invoke-static {v1, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v24, v21

    move-object/from16 v21, v1

    move-object/from16 v1, v24

    .local v21, "val":Ljava/lang/Object;
    goto :goto_2

    .line 635
    .end local v3    # "key":Ljava/lang/String;
    .end local v21    # "val":Ljava/lang/Object;
    :cond_3
    move-object v3, v5

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 636
    .local v3, "ikey":I
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v21

    .line 637
    .local v21, "key":Ljava/lang/String;
    invoke-static {v1, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v3, v21

    move-object/from16 v21, v1

    move-object/from16 v1, v22

    .line 639
    .local v1, "val":Ljava/lang/Object;
    .local v3, "key":Ljava/lang/String;
    .local v21, "envHash":Lorg/mozilla/javascript/Scriptable;
    :goto_2
    move-object/from16 v22, v5

    .end local v5    # "keyObj":Ljava/lang/Object;
    .local v22, "keyObj":Ljava/lang/Object;
    sget-object v5, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-ne v1, v5, :cond_4

    .line 640
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 642
    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v23, v3

    .end local v3    # "key":Ljava/lang/String;
    .local v23, "key":Ljava/lang/String;
    const/16 v3, 0x3d

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v11, v4

    .line 628
    .end local v1    # "val":Ljava/lang/Object;
    .end local v22    # "keyObj":Ljava/lang/Object;
    .end local v23    # "key":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, v19

    move-object/from16 v3, v20

    move-object/from16 v1, v21

    goto :goto_1

    .end local v20    # "ids":[Ljava/lang/Object;
    .end local v21    # "envHash":Lorg/mozilla/javascript/Scriptable;
    .local v1, "envHash":Lorg/mozilla/javascript/Scriptable;
    .local v3, "ids":[Ljava/lang/Object;
    :cond_5
    move-object/from16 v21, v1

    move-object/from16 v20, v3

    .end local v1    # "envHash":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "ids":[Ljava/lang/Object;
    .restart local v20    # "ids":[Ljava/lang/Object;
    .restart local v21    # "envHash":Lorg/mozilla/javascript/Scriptable;
    goto :goto_3

    .line 623
    .end local v16    # "wd":Ljava/io/File;
    .end local v18    # "in":Ljava/io/InputStream;
    .end local v19    # "out":Ljava/io/OutputStream;
    .end local v20    # "ids":[Ljava/lang/Object;
    .end local v21    # "envHash":Lorg/mozilla/javascript/Scriptable;
    .local v3, "wd":Ljava/io/File;
    .local v4, "in":Ljava/io/InputStream;
    .local v5, "out":Ljava/io/OutputStream;
    :cond_6
    const-string v1, "msg.runCommand.bad.env"

    invoke-static {v1}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 618
    :cond_7
    move-object/from16 v16, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    .line 646
    .end local v3    # "wd":Ljava/io/File;
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v5    # "out":Ljava/io/OutputStream;
    .restart local v16    # "wd":Ljava/io/File;
    .restart local v18    # "in":Ljava/io/InputStream;
    .restart local v19    # "out":Ljava/io/OutputStream;
    :goto_3
    const-string v1, "dir"

    invoke-static {v12, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 647
    .local v1, "wdObj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v3, :cond_8

    .line 648
    new-instance v3, Ljava/io/File;

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .end local v16    # "wd":Ljava/io/File;
    .restart local v3    # "wd":Ljava/io/File;
    goto :goto_4

    .line 647
    .end local v3    # "wd":Ljava/io/File;
    .restart local v16    # "wd":Ljava/io/File;
    :cond_8
    move-object/from16 v3, v16

    .line 651
    .end local v16    # "wd":Ljava/io/File;
    .restart local v3    # "wd":Ljava/io/File;
    :goto_4
    const-string v4, "input"

    invoke-static {v12, v4}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 652
    .local v4, "inObj":Ljava/lang/Object;
    sget-object v5, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v4, v5, :cond_9

    .line 653
    invoke-static {v4}, Lorg/mozilla/javascript/tools/shell/Global;->toInputStream(Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v5

    move-object/from16 v18, v5

    .line 655
    :cond_9
    invoke-static {v12, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 656
    sget-object v5, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v9, v5, :cond_a

    .line 657
    invoke-static {v9}, Lorg/mozilla/javascript/tools/shell/Global;->toOutputStream(Ljava/lang/Object;)Ljava/io/OutputStream;

    move-result-object v5

    .line 658
    .end local v19    # "out":Ljava/io/OutputStream;
    .restart local v5    # "out":Ljava/io/OutputStream;
    if-nez v5, :cond_b

    .line 659
    new-instance v16, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v16 .. v16}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object/from16 v7, v16

    .line 660
    move-object v5, v7

    goto :goto_5

    .line 656
    .end local v5    # "out":Ljava/io/OutputStream;
    .restart local v19    # "out":Ljava/io/OutputStream;
    :cond_a
    move-object/from16 v5, v19

    .line 663
    .end local v19    # "out":Ljava/io/OutputStream;
    .restart local v5    # "out":Ljava/io/OutputStream;
    :cond_b
    :goto_5
    invoke-static {v12, v15}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 664
    move-object/from16 v20, v1

    .end local v1    # "wdObj":Ljava/lang/Object;
    .local v20, "wdObj":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v10, v1, :cond_d

    .line 665
    invoke-static {v10}, Lorg/mozilla/javascript/tools/shell/Global;->toOutputStream(Ljava/lang/Object;)Ljava/io/OutputStream;

    move-result-object v1

    .line 666
    .end local v6    # "err":Ljava/io/OutputStream;
    .local v1, "err":Ljava/io/OutputStream;
    if-nez v1, :cond_c

    .line 667
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v8, v6

    .line 668
    move-object v1, v8

    move-object v6, v1

    goto :goto_6

    .line 666
    :cond_c
    move-object v6, v1

    .line 671
    .end local v1    # "err":Ljava/io/OutputStream;
    .restart local v6    # "err":Ljava/io/OutputStream;
    :cond_d
    :goto_6
    const-string v1, "args"

    invoke-static {v12, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 672
    .local v1, "addArgsObj":Ljava/lang/Object;
    move-object/from16 v16, v3

    .end local v3    # "wd":Ljava/io/File;
    .restart local v16    # "wd":Ljava/io/File;
    sget-object v3, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v3, :cond_e

    .line 673
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/tools/shell/Global;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    invoke-static {v1, v3}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 674
    .local v3, "s":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v19, v1

    move-object/from16 v1, p0

    .end local v1    # "addArgsObj":Ljava/lang/Object;
    .local v19, "addArgsObj":Ljava/lang/Object;
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Context;->getElements(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v13

    move-object v14, v11

    move/from16 v3, v17

    move-object v11, v8

    move-object v8, v13

    move-object v13, v10

    move-object v10, v7

    move-object/from16 v24, v12

    move-object v12, v9

    move-object/from16 v9, v24

    goto :goto_7

    .line 672
    .end local v3    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v19    # "addArgsObj":Ljava/lang/Object;
    .restart local v1    # "addArgsObj":Ljava/lang/Object;
    :cond_e
    move-object/from16 v19, v1

    move-object/from16 v1, p0

    .end local v1    # "addArgsObj":Ljava/lang/Object;
    .restart local v19    # "addArgsObj":Ljava/lang/Object;
    move-object v14, v11

    move/from16 v3, v17

    move-object v11, v8

    move-object v8, v13

    move-object v13, v10

    move-object v10, v7

    move-object/from16 v24, v12

    move-object v12, v9

    move-object/from16 v9, v24

    goto :goto_7

    .line 614
    .end local v14    # "envObj":Ljava/lang/Object;
    .end local v16    # "wd":Ljava/io/File;
    .end local v17    # "L":I
    .end local v18    # "in":Ljava/io/InputStream;
    .end local v19    # "addArgsObj":Ljava/lang/Object;
    .end local v20    # "wdObj":Ljava/lang/Object;
    .local v1, "L":I
    .local v3, "wd":Ljava/io/File;
    .local v4, "in":Ljava/io/InputStream;
    :cond_f
    move-object/from16 v16, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move v3, v1

    move-object/from16 v1, p0

    .end local v1    # "L":I
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v5    # "out":Ljava/io/OutputStream;
    .local v3, "L":I
    .restart local v16    # "wd":Ljava/io/File;
    .restart local v18    # "in":Ljava/io/InputStream;
    .local v19, "out":Ljava/io/OutputStream;
    move-object v14, v11

    move-object v11, v8

    move-object v8, v13

    move-object v13, v10

    move-object v10, v7

    move-object/from16 v24, v12

    move-object v12, v9

    move-object/from16 v9, v24

    .line 677
    .end local v7    # "outBytes":Ljava/io/ByteArrayOutputStream;
    .end local v19    # "out":Ljava/io/OutputStream;
    .restart local v5    # "out":Ljava/io/OutputStream;
    .local v8, "addArgs":[Ljava/lang/Object;
    .local v9, "params":Lorg/mozilla/javascript/Scriptable;
    .local v10, "outBytes":Ljava/io/ByteArrayOutputStream;
    .local v11, "errBytes":Ljava/io/ByteArrayOutputStream;
    .local v12, "outObj":Ljava/lang/Object;
    .local v13, "errObj":Ljava/lang/Object;
    .local v14, "environment":[Ljava/lang/String;
    :goto_7
    invoke-static/range {p3 .. p3}, Lorg/mozilla/javascript/tools/shell/Global;->getInstance(Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v17

    .line 678
    .local v17, "global":Lorg/mozilla/javascript/tools/shell/Global;
    if-nez v5, :cond_10

    .line 679
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v5

    move-object/from16 v19, v5

    goto :goto_8

    .line 678
    :cond_10
    move-object/from16 v19, v5

    .line 681
    .end local v5    # "out":Ljava/io/OutputStream;
    .restart local v19    # "out":Ljava/io/OutputStream;
    :goto_8
    if-nez v6, :cond_11

    .line 682
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/tools/shell/Global;->getErr()Ljava/io/PrintStream;

    move-result-object v6

    move-object/from16 v20, v6

    goto :goto_9

    .line 681
    :cond_11
    move-object/from16 v20, v6

    .line 689
    .end local v6    # "err":Ljava/io/OutputStream;
    .local v20, "err":Ljava/io/OutputStream;
    :goto_9
    if-nez v8, :cond_12

    move v4, v3

    goto :goto_a

    :cond_12
    array-length v4, v8

    add-int/2addr v4, v3

    :goto_a
    new-array v7, v4, [Ljava/lang/String;

    .line 690
    .local v7, "cmd":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_b
    if-eq v4, v3, :cond_13

    .line 691
    aget-object v5, v0, v4

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v7, v4

    .line 690
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 693
    .end local v4    # "i":I
    :cond_13
    if-eqz v8, :cond_14

    .line 694
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_c
    array-length v5, v8

    if-eq v4, v5, :cond_14

    .line 695
    add-int v5, v3, v4

    aget-object v6, v8, v4

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v7, v5

    .line 694
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 699
    .end local v4    # "i":I
    :cond_14
    move-object v4, v7

    move-object v5, v14

    move-object/from16 v6, v16

    move-object/from16 v21, v7

    .end local v7    # "cmd":[Ljava/lang/String;
    .local v21, "cmd":[Ljava/lang/String;
    move-object/from16 v7, v18

    move-object/from16 v22, v8

    .end local v8    # "addArgs":[Ljava/lang/Object;
    .local v22, "addArgs":[Ljava/lang/Object;
    move-object/from16 v8, v19

    move-object v0, v9

    .end local v9    # "params":Lorg/mozilla/javascript/Scriptable;
    .local v0, "params":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v9, v20

    invoke-static/range {v4 .. v9}, Lorg/mozilla/javascript/tools/shell/Global;->runProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)I

    move-result v4

    .line 700
    .local v4, "exitCode":I
    if-eqz v10, :cond_15

    .line 701
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 702
    .local v5, "s":Ljava/lang/String;
    invoke-static {v0, v2, v5}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 704
    .end local v5    # "s":Ljava/lang/String;
    :cond_15
    if-eqz v11, :cond_16

    .line 705
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v11}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 706
    .local v2, "s":Ljava/lang/String;
    invoke-static {v0, v15, v2}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 709
    .end local v2    # "s":Ljava/lang/String;
    :cond_16
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 603
    .end local v0    # "params":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "L":I
    .end local v4    # "exitCode":I
    .end local v10    # "outBytes":Ljava/io/ByteArrayOutputStream;
    .end local v11    # "errBytes":Ljava/io/ByteArrayOutputStream;
    .end local v12    # "outObj":Ljava/lang/Object;
    .end local v13    # "errObj":Ljava/lang/Object;
    .end local v14    # "environment":[Ljava/lang/String;
    .end local v16    # "wd":Ljava/io/File;
    .end local v17    # "global":Lorg/mozilla/javascript/tools/shell/Global;
    .end local v18    # "in":Ljava/io/InputStream;
    .end local v19    # "out":Ljava/io/OutputStream;
    .end local v20    # "err":Ljava/io/OutputStream;
    .end local v21    # "cmd":[Ljava/lang/String;
    .end local v22    # "addArgs":[Ljava/lang/Object;
    .restart local v1    # "L":I
    :cond_17
    move v3, v1

    move-object/from16 v1, p0

    .line 604
    .end local v1    # "L":I
    .restart local v3    # "L":I
    :goto_d
    const-string v0, "msg.runCommand.bad.args"

    invoke-static {v0}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static runProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)I
    .locals 7
    .param p0, "cmd"    # [Ljava/lang/String;
    .param p1, "environment"    # [Ljava/lang/String;
    .param p2, "wd"    # Ljava/io/File;
    .param p3, "in"    # Ljava/io/InputStream;
    .param p4, "out"    # Ljava/io/OutputStream;
    .param p5, "err"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 866
    if-nez p1, :cond_0

    .line 867
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v0

    .local v0, "p":Ljava/lang/Process;
    goto :goto_0

    .line 869
    .end local v0    # "p":Ljava/lang/Process;
    :cond_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v0

    .line 873
    .restart local v0    # "p":Ljava/lang/Process;
    :goto_0
    const/4 v1, 0x0

    .line 874
    .local v1, "inThread":Lorg/mozilla/javascript/tools/shell/PipeThread;
    if-eqz p3, :cond_1

    .line 875
    :try_start_0
    new-instance v2, Lorg/mozilla/javascript/tools/shell/PipeThread;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v2, v4, p3, v3}, Lorg/mozilla/javascript/tools/shell/PipeThread;-><init>(ZLjava/io/InputStream;Ljava/io/OutputStream;)V

    move-object v1, v2

    .line 876
    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/shell/PipeThread;->start()V

    goto :goto_1

    .line 878
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 881
    :goto_1
    const/4 v2, 0x0

    .line 882
    .local v2, "outThread":Lorg/mozilla/javascript/tools/shell/PipeThread;
    const/4 v3, 0x1

    if-eqz p4, :cond_2

    .line 883
    new-instance v4, Lorg/mozilla/javascript/tools/shell/PipeThread;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v3, v5, p4}, Lorg/mozilla/javascript/tools/shell/PipeThread;-><init>(ZLjava/io/InputStream;Ljava/io/OutputStream;)V

    move-object v2, v4

    .line 884
    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/shell/PipeThread;->start()V

    goto :goto_2

    .line 886
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 889
    :goto_2
    const/4 v4, 0x0

    .line 890
    .local v4, "errThread":Lorg/mozilla/javascript/tools/shell/PipeThread;
    if-eqz p5, :cond_3

    .line 891
    new-instance v5, Lorg/mozilla/javascript/tools/shell/PipeThread;

    invoke-virtual {v0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v3, v6, p5}, Lorg/mozilla/javascript/tools/shell/PipeThread;-><init>(ZLjava/io/InputStream;Ljava/io/OutputStream;)V

    move-object v4, v5

    .line 892
    invoke-virtual {v4}, Lorg/mozilla/javascript/tools/shell/PipeThread;->start()V

    goto :goto_3

    .line 894
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 900
    :goto_3
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 901
    if-eqz v2, :cond_4

    .line 902
    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/shell/PipeThread;->join()V

    .line 904
    :cond_4
    if-eqz v1, :cond_5

    .line 905
    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/shell/PipeThread;->join()V

    .line 907
    :cond_5
    if-eqz v4, :cond_6

    .line 908
    invoke-virtual {v4}, Lorg/mozilla/javascript/tools/shell/PipeThread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 910
    :cond_6
    nop

    .line 915
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 917
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 915
    return v3

    .line 911
    :catch_0
    move-exception v3

    .line 912
    goto :goto_3

    .line 917
    .end local v1    # "inThread":Lorg/mozilla/javascript/tools/shell/PipeThread;
    .end local v2    # "outThread":Lorg/mozilla/javascript/tools/shell/PipeThread;
    .end local v4    # "errThread":Lorg/mozilla/javascript/tools/shell/PipeThread;
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 918
    throw v1
.end method

.method public static seal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 714
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p2

    if-eq v0, v1, :cond_4

    .line 715
    aget-object v1, p2, v0

    .line 716
    .local v1, "arg":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v2, :cond_1

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 714
    .end local v1    # "arg":Ljava/lang/Object;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 717
    .restart local v1    # "arg":Ljava/lang/Object;
    :cond_1
    :goto_1
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_3

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v1, v2, :cond_2

    goto :goto_2

    .line 720
    :cond_2
    const-string v2, "msg.shell.seal.not.scriptable"

    invoke-static {v2}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 718
    :cond_3
    :goto_2
    const-string v2, "msg.shell.seal.not.object"

    invoke-static {v2}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 725
    .end local v0    # "i":I
    .end local v1    # "arg":Ljava/lang/Object;
    :cond_4
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_3
    array-length v1, p2

    if-eq v0, v1, :cond_5

    .line 726
    aget-object v1, p2, v0

    .line 727
    .restart local v1    # "arg":Ljava/lang/Object;
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ScriptableObject;->sealObject()V

    .line 725
    .end local v1    # "arg":Ljava/lang/Object;
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 729
    .end local v0    # "i":I
    :cond_5
    return-void
.end method

.method public static serialize(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 334
    array-length v0, p2

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 339
    const/4 v0, 0x0

    aget-object v0, p2, v0

    .line 340
    .local v0, "obj":Ljava/lang/Object;
    const/4 v1, 0x1

    aget-object v1, p2, v1

    invoke-static {v1}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 341
    .local v1, "filename":Ljava/lang/String;
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 342
    .local v2, "fos":Ljava/io/FileOutputStream;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 343
    .local v3, "scope":Lorg/mozilla/javascript/Scriptable;
    new-instance v4, Lorg/mozilla/javascript/serialize/ScriptableOutputStream;

    invoke-direct {v4, v2, v3}, Lorg/mozilla/javascript/serialize/ScriptableOutputStream;-><init>(Ljava/io/OutputStream;Lorg/mozilla/javascript/Scriptable;)V

    .line 344
    .local v4, "out":Lorg/mozilla/javascript/serialize/ScriptableOutputStream;
    :try_start_0
    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/serialize/ScriptableOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    invoke-virtual {v4}, Lorg/mozilla/javascript/serialize/ScriptableOutputStream;->close()V

    .line 346
    .end local v4    # "out":Lorg/mozilla/javascript/serialize/ScriptableOutputStream;
    return-void

    .line 343
    .restart local v4    # "out":Lorg/mozilla/javascript/serialize/ScriptableOutputStream;
    :catchall_0
    move-exception v5

    .end local v0    # "obj":Ljava/lang/Object;
    .end local v1    # "filename":Ljava/lang/String;
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .end local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "out":Lorg/mozilla/javascript/serialize/ScriptableOutputStream;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "args":[Ljava/lang/Object;
    .end local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 345
    .restart local v0    # "obj":Ljava/lang/Object;
    .restart local v1    # "filename":Ljava/lang/String;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "out":Lorg/mozilla/javascript/serialize/ScriptableOutputStream;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "args":[Ljava/lang/Object;
    .restart local p3    # "funObj":Lorg/mozilla/javascript/Function;
    :catchall_1
    move-exception v6

    :try_start_2
    invoke-virtual {v4}, Lorg/mozilla/javascript/serialize/ScriptableOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v7

    invoke-virtual {v5, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v6

    .line 335
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v1    # "filename":Ljava/lang/String;
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .end local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "out":Lorg/mozilla/javascript/serialize/ScriptableOutputStream;
    :cond_0
    const-string v0, "Expected an object to serialize and a filename to write the serialization to"

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0
.end method

.method public static spawn(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 523
    invoke-interface {p3}, Lorg/mozilla/javascript/Function;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 525
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    array-length v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    aget-object v1, p2, v2

    instance-of v1, v1, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_2

    .line 526
    const/4 v1, 0x0

    .line 527
    .local v1, "newArgs":[Ljava/lang/Object;
    array-length v3, p2

    const/4 v4, 0x1

    if-le v3, v4, :cond_0

    aget-object v3, p2, v4

    instance-of v3, v3, Lorg/mozilla/javascript/Scriptable;

    if-eqz v3, :cond_0

    .line 528
    aget-object v3, p2, v4

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Context;->getElements(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v1

    .line 530
    :cond_0
    if-nez v1, :cond_1

    .line 531
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .line 533
    :cond_1
    new-instance v3, Lorg/mozilla/javascript/tools/shell/Runner;

    aget-object v2, p2, v2

    check-cast v2, Lorg/mozilla/javascript/Function;

    invoke-direct {v3, v0, v2, v1}, Lorg/mozilla/javascript/tools/shell/Runner;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;)V

    move-object v1, v3

    .line 534
    .local v1, "runner":Lorg/mozilla/javascript/tools/shell/Runner;
    goto :goto_0

    .end local v1    # "runner":Lorg/mozilla/javascript/tools/shell/Runner;
    :cond_2
    array-length v1, p2

    if-eqz v1, :cond_3

    aget-object v1, p2, v2

    instance-of v1, v1, Lorg/mozilla/javascript/Script;

    if-eqz v1, :cond_3

    .line 535
    new-instance v1, Lorg/mozilla/javascript/tools/shell/Runner;

    aget-object v2, p2, v2

    check-cast v2, Lorg/mozilla/javascript/Script;

    invoke-direct {v1, v0, v2}, Lorg/mozilla/javascript/tools/shell/Runner;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Script;)V

    .line 539
    .restart local v1    # "runner":Lorg/mozilla/javascript/tools/shell/Runner;
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v2

    iput-object v2, v1, Lorg/mozilla/javascript/tools/shell/Runner;->factory:Lorg/mozilla/javascript/ContextFactory;

    .line 540
    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 541
    .local v2, "thread":Ljava/lang/Thread;
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 542
    return-object v2

    .line 537
    .end local v1    # "runner":Lorg/mozilla/javascript/tools/shell/Runner;
    .end local v2    # "thread":Ljava/lang/Thread;
    :cond_3
    const-string v1, "msg.spawn.args"

    invoke-static {v1}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static sync(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 554
    array-length v0, p2

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    array-length v0, p2

    const/4 v2, 0x2

    if-gt v0, v2, :cond_1

    const/4 v0, 0x0

    aget-object v3, p2, v0

    instance-of v3, v3, Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_1

    .line 555
    const/4 v3, 0x0

    .line 556
    .local v3, "syncObject":Ljava/lang/Object;
    array-length v4, p2

    if-ne v4, v2, :cond_0

    aget-object v2, p2, v1

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v2, v4, :cond_0

    .line 557
    aget-object v3, p2, v1

    .line 559
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/Synchronizer;

    aget-object v0, p2, v0

    check-cast v0, Lorg/mozilla/javascript/Function;

    invoke-direct {v1, v0, v3}, Lorg/mozilla/javascript/Synchronizer;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-object v1

    .line 561
    .end local v3    # "syncObject":Ljava/lang/Object;
    :cond_1
    const-string v0, "msg.sync.args"

    invoke-static {v0}, Lorg/mozilla/javascript/tools/shell/Global;->reportRuntimeError(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static toInputStream(Ljava/lang/Object;)Ljava/io/InputStream;
    .locals 5
    .param p0, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 968
    const/4 v0, 0x0

    .line 969
    .local v0, "is":Ljava/io/InputStream;
    const/4 v1, 0x0

    .line 970
    .local v1, "s":Ljava/lang/String;
    instance-of v2, p0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v2, :cond_3

    .line 971
    move-object v2, p0

    check-cast v2, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v2}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v2

    .line 972
    .local v2, "unwrapped":Ljava/lang/Object;
    instance-of v3, v2, Ljava/io/InputStream;

    if-eqz v3, :cond_0

    .line 973
    move-object v0, v2

    check-cast v0, Ljava/io/InputStream;

    goto :goto_0

    .line 974
    :cond_0
    instance-of v3, v2, [B

    if-eqz v3, :cond_1

    .line 975
    new-instance v3, Ljava/io/ByteArrayInputStream;

    move-object v4, v2

    check-cast v4, [B

    check-cast v4, [B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v3

    goto :goto_0

    .line 976
    :cond_1
    instance-of v3, v2, Ljava/io/Reader;

    if-eqz v3, :cond_2

    .line 977
    move-object v3, v2

    check-cast v3, Ljava/io/Reader;

    invoke-static {v3}, Lorg/mozilla/javascript/tools/shell/Global;->readReader(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 978
    :cond_2
    instance-of v3, v2, [C

    if-eqz v3, :cond_3

    .line 979
    new-instance v3, Ljava/lang/String;

    move-object v4, v2

    check-cast v4, [C

    check-cast v4, [C

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([C)V

    move-object v1, v3

    .line 982
    .end local v2    # "unwrapped":Ljava/lang/Object;
    :cond_3
    :goto_0
    if-nez v0, :cond_5

    .line 983
    if-nez v1, :cond_4

    .line 984
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 986
    :cond_4
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v2

    .line 988
    :cond_5
    return-object v0
.end method

.method private static toOutputStream(Ljava/lang/Object;)Ljava/io/OutputStream;
    .locals 3
    .param p0, "value"    # Ljava/lang/Object;

    .line 992
    const/4 v0, 0x0

    .line 993
    .local v0, "os":Ljava/io/OutputStream;
    instance-of v1, p0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v1, :cond_0

    .line 994
    move-object v1, p0

    check-cast v1, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v1}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v1

    .line 995
    .local v1, "unwrapped":Ljava/lang/Object;
    instance-of v2, v1, Ljava/io/OutputStream;

    if-eqz v2, :cond_0

    .line 996
    move-object v0, v1

    check-cast v0, Ljava/io/OutputStream;

    .line 999
    .end local v1    # "unwrapped":Ljava/lang/Object;
    :cond_0
    return-object v0
.end method

.method public static toint32(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 788
    array-length v0, p2

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p2, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 789
    .local v0, "arg":Ljava/lang/Object;
    :goto_0
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    return-object v0

    .line 790
    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method public static version(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)D
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 241
    array-length v0, p2

    if-lez v0, :cond_0

    .line 242
    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 243
    .local v0, "d":D
    double-to-int v2, v0

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Context;->setLanguageVersion(I)V

    .line 245
    .end local v0    # "d":D
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    int-to-double v0, v0

    return-wide v0
.end method

.method public static write(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)Ljava/lang/Object;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "funObj"    # Lorg/mozilla/javascript/Function;

    .line 203
    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Lorg/mozilla/javascript/tools/shell/Global;->doPrint([Ljava/lang/Object;Lorg/mozilla/javascript/Function;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getConsole(Ljava/nio/charset/Charset;)Lorg/mozilla/javascript/tools/shell/ShellConsole;
    .locals 2
    .param p1, "cs"    # Ljava/nio/charset/Charset;

    .line 803
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/shell/Global;->loadJLine(Ljava/nio/charset/Charset;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 804
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/shell/Global;->getIn()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/shell/Global;->getErr()Ljava/io/PrintStream;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->getConsole(Ljava/io/InputStream;Ljava/io/PrintStream;Ljava/nio/charset/Charset;)Lorg/mozilla/javascript/tools/shell/ShellConsole;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    .line 806
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    return-object v0
.end method

.method public getErr()Ljava/io/PrintStream;
    .locals 1

    .line 831
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->errStream:Ljava/io/PrintStream;

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->errStream:Ljava/io/PrintStream;

    :goto_0
    return-object v0
.end method

.method public getIn()Ljava/io/InputStream;
    .locals 1

    .line 810
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->inStream:Ljava/io/InputStream;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->attemptedJLineLoad:Z

    if-nez v0, :cond_0

    .line 811
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/tools/shell/Global;->loadJLine(Ljava/nio/charset/Charset;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 812
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->console:Lorg/mozilla/javascript/tools/shell/ShellConsole;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->getIn()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->inStream:Ljava/io/InputStream;

    .line 815
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->inStream:Ljava/io/InputStream;

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/System;->in:Ljava/io/InputStream;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->inStream:Ljava/io/InputStream;

    :goto_0
    return-object v0
.end method

.method public getOut()Ljava/io/PrintStream;
    .locals 1

    .line 823
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->outStream:Ljava/io/PrintStream;

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->outStream:Ljava/io/PrintStream;

    :goto_0
    return-object v0
.end method

.method public getPrompts(Lorg/mozilla/javascript/Context;)[Ljava/lang/String;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 364
    const-string v0, "prompts"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 365
    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 366
    .local v0, "promptsJS":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_2

    .line 367
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 368
    .local v1, "s":Lorg/mozilla/javascript/Scriptable;
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;I)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 369
    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v4

    .line 370
    .local v4, "elem0":Ljava/lang/Object;
    instance-of v5, v4, Lorg/mozilla/javascript/Function;

    if-eqz v5, :cond_0

    .line 371
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/Function;

    new-array v6, v2, [Ljava/lang/Object;

    invoke-interface {v5, p1, p0, v1, v6}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 373
    :cond_0
    iget-object v5, p0, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    invoke-static {v4}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    .line 374
    invoke-static {v1, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v5

    .line 375
    .local v5, "elem1":Ljava/lang/Object;
    instance-of v6, v5, Lorg/mozilla/javascript/Function;

    if-eqz v6, :cond_1

    .line 376
    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/Function;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {v6, p1, p0, v1, v2}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 378
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    invoke-static {v5}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v3

    .line 382
    .end local v0    # "promptsJS":Ljava/lang/Object;
    .end local v1    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "elem0":Ljava/lang/Object;
    .end local v5    # "elem1":Ljava/lang/Object;
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    return-object v0
.end method

.method public init(Lorg/mozilla/javascript/Context;)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 108
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->sealedStdLib:Z

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/tools/shell/Global;->initStandardObjects(Lorg/mozilla/javascript/Context;Z)V

    .line 109
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->sealedStdLib:Z

    new-instance v1, Lorg/mozilla/javascript/tools/shell/ShellConsolePrinter;

    invoke-direct {v1}, Lorg/mozilla/javascript/tools/shell/ShellConsolePrinter;-><init>()V

    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/NativeConsole;->init(Lorg/mozilla/javascript/Scriptable;ZLorg/mozilla/javascript/NativeConsole$ConsolePrinter;)V

    .line 110
    const/16 v0, 0x14

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "defineClass"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "deserialize"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "doctest"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v5, "gc"

    aput-object v5, v0, v1

    const/4 v1, 0x4

    const-string v5, "help"

    aput-object v5, v0, v1

    const/4 v1, 0x5

    const-string v5, "load"

    aput-object v5, v0, v1

    const/4 v1, 0x6

    const-string v5, "loadClass"

    aput-object v5, v0, v1

    const/4 v1, 0x7

    const-string v5, "print"

    aput-object v5, v0, v1

    const/16 v1, 0x8

    const-string v5, "quit"

    aput-object v5, v0, v1

    const/16 v1, 0x9

    const-string v5, "readline"

    aput-object v5, v0, v1

    const/16 v1, 0xa

    const-string v5, "readFile"

    aput-object v5, v0, v1

    const/16 v1, 0xb

    const-string v5, "readUrl"

    aput-object v5, v0, v1

    const/16 v1, 0xc

    const-string v5, "runCommand"

    aput-object v5, v0, v1

    const/16 v1, 0xd

    const-string v5, "seal"

    aput-object v5, v0, v1

    const/16 v1, 0xe

    const-string v5, "serialize"

    aput-object v5, v0, v1

    const/16 v1, 0xf

    const-string v5, "spawn"

    aput-object v5, v0, v1

    const/16 v1, 0x10

    const-string v5, "sync"

    aput-object v5, v0, v1

    const/16 v1, 0x11

    const-string v5, "toint32"

    aput-object v5, v0, v1

    const/16 v1, 0x12

    const-string v5, "version"

    aput-object v5, v0, v1

    const/16 v1, 0x13

    const-string v5, "write"

    aput-object v5, v0, v1

    .line 132
    .local v0, "names":[Ljava/lang/String;
    const-class v1, Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {p0, v0, v1, v4}, Lorg/mozilla/javascript/tools/shell/Global;->defineFunctionProperties([Ljava/lang/String;Ljava/lang/Class;I)V

    .line 136
    invoke-static {p0}, Lorg/mozilla/javascript/tools/shell/Environment;->defineClass(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 137
    new-instance v1, Lorg/mozilla/javascript/tools/shell/Environment;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/tools/shell/Environment;-><init>(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 138
    .local v1, "environment":Lorg/mozilla/javascript/tools/shell/Environment;
    const-string v5, "environment"

    invoke-virtual {p0, v5, v1, v4}, Lorg/mozilla/javascript/tools/shell/Global;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 140
    invoke-virtual {p1, p0, v2}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    iput-object v2, p0, Lorg/mozilla/javascript/tools/shell/Global;->history:Lorg/mozilla/javascript/NativeArray;

    .line 141
    const-string v2, "history"

    iget-object v5, p0, Lorg/mozilla/javascript/tools/shell/Global;->history:Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {p0, v2, v5, v4}, Lorg/mozilla/javascript/tools/shell/Global;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 143
    iput-boolean v3, p0, Lorg/mozilla/javascript/tools/shell/Global;->initialized:Z

    .line 144
    return-void
.end method

.method public init(Lorg/mozilla/javascript/ContextFactory;)V
    .locals 1
    .param p1, "factory"    # Lorg/mozilla/javascript/ContextFactory;

    .line 98
    new-instance v0, Lorg/mozilla/javascript/tools/shell/Global$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/tools/shell/Global$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/tools/shell/Global;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    .line 103
    return-void
.end method

.method public initQuitAction(Lorg/mozilla/javascript/tools/shell/QuitAction;)V
    .locals 2
    .param p1, "quitAction"    # Lorg/mozilla/javascript/tools/shell/QuitAction;

    .line 91
    if-eqz p1, :cond_1

    .line 92
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->quitAction:Lorg/mozilla/javascript/tools/shell/QuitAction;

    if-nez v0, :cond_0

    .line 94
    iput-object p1, p0, Lorg/mozilla/javascript/tools/shell/Global;->quitAction:Lorg/mozilla/javascript/tools/shell/QuitAction;

    .line 95
    return-void

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The method is once-call."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "quitAction is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public installRequire(Lorg/mozilla/javascript/Context;Ljava/util/List;Z)Lorg/mozilla/javascript/commonjs/module/Require;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "sandboxed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lorg/mozilla/javascript/commonjs/module/Require;"
        }
    .end annotation

    .line 147
    .local p2, "modulePath":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v0, "/"

    new-instance v1, Lorg/mozilla/javascript/commonjs/module/RequireBuilder;

    invoke-direct {v1}, Lorg/mozilla/javascript/commonjs/module/RequireBuilder;-><init>()V

    .line 148
    .local v1, "rb":Lorg/mozilla/javascript/commonjs/module/RequireBuilder;
    invoke-virtual {v1, p3}, Lorg/mozilla/javascript/commonjs/module/RequireBuilder;->setSandboxed(Z)Lorg/mozilla/javascript/commonjs/module/RequireBuilder;

    .line 149
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 150
    .local v2, "uris":Ljava/util/List;, "Ljava/util/List<Ljava/net/URI;>;"
    if-eqz p2, :cond_2

    .line 151
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 153
    .local v4, "path":Ljava/lang/String;
    :try_start_0
    new-instance v5, Ljava/net/URI;

    invoke-direct {v5, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 154
    .local v5, "uri":Ljava/net/URI;
    invoke-virtual {v5}, Ljava/net/URI;->isAbsolute()Z

    move-result v6

    if-nez v6, :cond_0

    .line 156
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v6

    move-object v5, v6

    .line 158
    :cond_0
    invoke-virtual {v5}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 161
    new-instance v6, Ljava/net/URI;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    move-object v5, v6

    .line 163
    :cond_1
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    nop

    .line 167
    .end local v4    # "path":Ljava/lang/String;
    .end local v5    # "uri":Ljava/net/URI;
    goto :goto_0

    .line 164
    .restart local v4    # "path":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 165
    .local v0, "usx":Ljava/net/URISyntaxException;
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 169
    .end local v0    # "usx":Ljava/net/URISyntaxException;
    .end local v4    # "path":Ljava/lang/String;
    :cond_2
    new-instance v0, Lorg/mozilla/javascript/commonjs/module/provider/SoftCachingModuleScriptProvider;

    new-instance v3, Lorg/mozilla/javascript/commonjs/module/provider/UrlModuleSourceProvider;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Lorg/mozilla/javascript/commonjs/module/provider/UrlModuleSourceProvider;-><init>(Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    invoke-direct {v0, v3}, Lorg/mozilla/javascript/commonjs/module/provider/SoftCachingModuleScriptProvider;-><init>(Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;)V

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/commonjs/module/RequireBuilder;->setModuleScriptProvider(Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;)Lorg/mozilla/javascript/commonjs/module/RequireBuilder;

    .line 171
    invoke-virtual {v1, p1, p0}, Lorg/mozilla/javascript/commonjs/module/RequireBuilder;->createRequire(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/commonjs/module/Require;

    move-result-object v0

    .line 172
    .local v0, "require":Lorg/mozilla/javascript/commonjs/module/Require;
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/commonjs/module/Require;->install(Lorg/mozilla/javascript/Scriptable;)V

    .line 173
    return-object v0
.end method

.method public isInitialized()Z
    .locals 1

    .line 86
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/shell/Global;->initialized:Z

    return v0
.end method

.method synthetic lambda$init$0$org-mozilla-javascript-tools-shell-Global(Lorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 100
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/tools/shell/Global;->init(Lorg/mozilla/javascript/Context;)V

    .line 101
    const/4 v0, 0x0

    return-object v0
.end method

.method public runDoctest(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 27
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "session"    # Ljava/lang/String;
    .param p4, "sourceName"    # Ljava/lang/String;
    .param p5, "lineNumber"    # I

    .line 400
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/tools/shell/Global;->doctestCanonicalizations:Ljava/util/HashMap;

    .line 401
    const-string v0, "\r\n?|\n"

    move-object/from16 v10, p3

    invoke-virtual {v10, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 402
    .local v11, "lines":[Ljava/lang/String;
    iget-object v0, v1, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    const/4 v12, 0x0

    aget-object v0, v0, v12

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 403
    .local v13, "prompt0":Ljava/lang/String;
    iget-object v0, v1, Lorg/mozilla/javascript/tools/shell/Global;->prompts:[Ljava/lang/String;

    const/4 v14, 0x1

    aget-object v0, v0, v14

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 404
    .local v15, "prompt1":Ljava/lang/String;
    const/4 v0, 0x0

    .line 405
    .local v0, "testCount":I
    const/4 v2, 0x0

    .line 406
    .local v2, "i":I
    :goto_0
    array-length v3, v11

    if-ge v2, v3, :cond_0

    aget-object v3, v11, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 407
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 409
    :cond_0
    :goto_1
    array-length v3, v11

    if-ge v2, v3, :cond_7

    .line 410
    new-instance v3, Ljava/lang/StringBuilder;

    aget-object v4, v11, v2

    .line 411
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v7, v3

    .line 412
    .local v7, "inputString":Ljava/lang/StringBuilder;
    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 413
    add-int/lit8 v2, v2, 0x1

    .line 414
    :goto_2
    array-length v4, v11

    if-ge v2, v4, :cond_1

    aget-object v4, v11, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 415
    aget-object v4, v11, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 417
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 419
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object v6, v4

    move v5, v2

    .line 420
    .end local v2    # "i":I
    .local v5, "i":I
    .local v6, "expectedString":Ljava/lang/StringBuilder;
    :goto_3
    array-length v2, v11

    if-ge v5, v2, :cond_2

    aget-object v2, v11, v5

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 421
    aget-object v2, v11, v5

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 422
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 424
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v3

    .line 425
    .local v3, "savedOut":Ljava/io/PrintStream;
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/tools/shell/Global;->getErr()Ljava/io/PrintStream;

    move-result-object v2

    .line 426
    .local v2, "savedErr":Ljava/io/PrintStream;
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 427
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v16, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v16 .. v16}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object/from16 v17, v16

    .line 428
    .local v17, "err":Ljava/io/ByteArrayOutputStream;
    new-instance v14, Ljava/io/PrintStream;

    invoke-direct {v14, v4}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1, v14}, Lorg/mozilla/javascript/tools/shell/Global;->setOut(Ljava/io/PrintStream;)V

    .line 429
    new-instance v14, Ljava/io/PrintStream;

    move-object/from16 v18, v6

    move-object/from16 v6, v17

    .end local v17    # "err":Ljava/io/ByteArrayOutputStream;
    .local v6, "err":Ljava/io/ByteArrayOutputStream;
    .local v18, "expectedString":Ljava/lang/StringBuilder;
    invoke-direct {v14, v6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1, v14}, Lorg/mozilla/javascript/tools/shell/Global;->setErr(Ljava/io/PrintStream;)V

    .line 430
    const-string v14, ""

    .line 431
    .local v14, "resultString":Ljava/lang/String;
    nop

    .end local v6    # "err":Ljava/io/ByteArrayOutputStream;
    .restart local v17    # "err":Ljava/io/ByteArrayOutputStream;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v6

    .line 432
    .local v6, "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    move-object/from16 v19, v2

    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .local v19, "savedErr":Ljava/io/PrintStream;
    new-instance v2, Lorg/mozilla/javascript/tools/ToolErrorReporter;

    move-object/from16 v20, v3

    .end local v3    # "savedOut":Ljava/io/PrintStream;
    .local v20, "savedOut":Ljava/io/PrintStream;
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/tools/shell/Global;->getErr()Ljava/io/PrintStream;

    move-result-object v3

    invoke-direct {v2, v12, v3}, Lorg/mozilla/javascript/tools/ToolErrorReporter;-><init>(ZLjava/io/PrintStream;)V

    invoke-virtual {v8, v2}, Lorg/mozilla/javascript/Context;->setErrorReporter(Lorg/mozilla/javascript/ErrorReporter;)Lorg/mozilla/javascript/ErrorReporter;

    .line 434
    add-int/lit8 v21, v0, 0x1

    .line 435
    .end local v0    # "testCount":I
    .local v21, "testCount":I
    :try_start_0
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v22, v4

    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .local v22, "out":Ljava/io/ByteArrayOutputStream;
    move-object v4, v0

    .line 436
    .local v4, "finalInputString":Ljava/lang/String;
    :try_start_1
    const-string v0, "doctest input"
    :try_end_1
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 437
    const/16 v23, 0x1

    const/16 v24, 0x0

    move-object/from16 v3, v19

    .end local v19    # "savedErr":Ljava/io/PrintStream;
    .local v3, "savedErr":Ljava/io/PrintStream;
    move-object/from16 v2, p1

    move-object/from16 v25, v3

    move-object/from16 v12, v20

    .end local v3    # "savedErr":Ljava/io/PrintStream;
    .end local v20    # "savedOut":Ljava/io/PrintStream;
    .local v12, "savedOut":Ljava/io/PrintStream;
    .local v25, "savedErr":Ljava/io/PrintStream;
    move-object/from16 v3, p2

    move/from16 v20, v5

    .end local v5    # "i":I
    .local v20, "i":I
    move-object v5, v0

    move-object v10, v6

    move-object/from16 v26, v18

    .end local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v18    # "expectedString":Ljava/lang/StringBuilder;
    .local v10, "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .local v26, "expectedString":Ljava/lang/StringBuilder;
    move/from16 v6, v23

    move-object/from16 v18, v11

    move-object v11, v7

    .end local v7    # "inputString":Ljava/lang/StringBuilder;
    .local v11, "inputString":Ljava/lang/StringBuilder;
    .local v18, "lines":[Ljava/lang/String;
    move-object/from16 v7, v24

    :try_start_2
    invoke-virtual/range {v2 .. v7}, Lorg/mozilla/javascript/Context;->evaluateString(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 438
    .local v0, "result":Ljava/lang/Object;
    invoke-static {}, Lorg/mozilla/javascript/Context;->getUndefinedValue()Ljava/lang/Object;

    move-result-object v2
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eq v0, v2, :cond_4

    :try_start_3
    instance-of v2, v0, Lorg/mozilla/javascript/Function;

    if-eqz v2, :cond_3

    .line 440
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "function"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 441
    :cond_3
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v14, v2

    goto :goto_4

    .line 446
    .end local v0    # "result":Ljava/lang/Object;
    .end local v4    # "finalInputString":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 v2, v25

    move-object/from16 v4, v26

    goto/16 :goto_7

    .line 443
    :catch_0
    move-exception v0

    move-object/from16 v2, v25

    goto/16 :goto_5

    .line 446
    :cond_4
    :goto_4
    invoke-virtual {v1, v12}, Lorg/mozilla/javascript/tools/shell/Global;->setOut(Ljava/io/PrintStream;)V

    .line 447
    move-object/from16 v2, v25

    .end local v25    # "savedErr":Ljava/io/PrintStream;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/shell/Global;->setErr(Ljava/io/PrintStream;)V

    .line 448
    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/Context;->setErrorReporter(Lorg/mozilla/javascript/ErrorReporter;)Lorg/mozilla/javascript/ErrorReporter;

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_6

    .line 446
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v25    # "savedErr":Ljava/io/PrintStream;
    :catchall_1
    move-exception v0

    move-object/from16 v2, v25

    move-object/from16 v4, v26

    .end local v25    # "savedErr":Ljava/io/PrintStream;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    goto/16 :goto_7

    .line 443
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v25    # "savedErr":Ljava/io/PrintStream;
    :catch_1
    move-exception v0

    move-object/from16 v2, v25

    .end local v25    # "savedErr":Ljava/io/PrintStream;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    goto :goto_5

    .line 446
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .end local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v12    # "savedOut":Ljava/io/PrintStream;
    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    .restart local v5    # "i":I
    .restart local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .restart local v7    # "inputString":Ljava/lang/StringBuilder;
    .local v11, "lines":[Ljava/lang/String;
    .local v18, "expectedString":Ljava/lang/StringBuilder;
    .restart local v19    # "savedErr":Ljava/io/PrintStream;
    .local v20, "savedOut":Ljava/io/PrintStream;
    :catchall_2
    move-exception v0

    move-object v10, v6

    move-object/from16 v26, v18

    move-object/from16 v2, v19

    move-object/from16 v12, v20

    move/from16 v20, v5

    move-object/from16 v18, v11

    move-object v11, v7

    move-object/from16 v4, v26

    .end local v5    # "i":I
    .end local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v7    # "inputString":Ljava/lang/StringBuilder;
    .end local v19    # "savedErr":Ljava/io/PrintStream;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .local v11, "inputString":Ljava/lang/StringBuilder;
    .restart local v12    # "savedOut":Ljava/io/PrintStream;
    .local v18, "lines":[Ljava/lang/String;
    .local v20, "i":I
    .restart local v26    # "expectedString":Ljava/lang/StringBuilder;
    goto/16 :goto_7

    .line 443
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .end local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v12    # "savedOut":Ljava/io/PrintStream;
    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    .restart local v5    # "i":I
    .restart local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .restart local v7    # "inputString":Ljava/lang/StringBuilder;
    .local v11, "lines":[Ljava/lang/String;
    .local v18, "expectedString":Ljava/lang/StringBuilder;
    .restart local v19    # "savedErr":Ljava/io/PrintStream;
    .local v20, "savedOut":Ljava/io/PrintStream;
    :catch_2
    move-exception v0

    move-object v10, v6

    move-object/from16 v26, v18

    move-object/from16 v2, v19

    move-object/from16 v12, v20

    move/from16 v20, v5

    move-object/from16 v18, v11

    move-object v11, v7

    .end local v5    # "i":I
    .end local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v7    # "inputString":Ljava/lang/StringBuilder;
    .end local v19    # "savedErr":Ljava/io/PrintStream;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .local v11, "inputString":Ljava/lang/StringBuilder;
    .restart local v12    # "savedOut":Ljava/io/PrintStream;
    .local v18, "lines":[Ljava/lang/String;
    .local v20, "i":I
    .restart local v26    # "expectedString":Ljava/lang/StringBuilder;
    goto :goto_5

    .line 446
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .end local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v12    # "savedOut":Ljava/io/PrintStream;
    .end local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    .restart local v5    # "i":I
    .restart local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .restart local v7    # "inputString":Ljava/lang/StringBuilder;
    .local v11, "lines":[Ljava/lang/String;
    .local v18, "expectedString":Ljava/lang/StringBuilder;
    .restart local v19    # "savedErr":Ljava/io/PrintStream;
    .local v20, "savedOut":Ljava/io/PrintStream;
    :catchall_3
    move-exception v0

    move-object/from16 v22, v4

    move-object v10, v6

    move-object/from16 v26, v18

    move-object/from16 v2, v19

    move-object/from16 v12, v20

    move/from16 v20, v5

    move-object/from16 v18, v11

    move-object v11, v7

    move-object/from16 v4, v26

    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v5    # "i":I
    .end local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v7    # "inputString":Ljava/lang/StringBuilder;
    .end local v19    # "savedErr":Ljava/io/PrintStream;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .local v11, "inputString":Ljava/lang/StringBuilder;
    .restart local v12    # "savedOut":Ljava/io/PrintStream;
    .local v18, "lines":[Ljava/lang/String;
    .local v20, "i":I
    .restart local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v26    # "expectedString":Ljava/lang/StringBuilder;
    goto/16 :goto_7

    .line 443
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .end local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v12    # "savedOut":Ljava/io/PrintStream;
    .end local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    .restart local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v5    # "i":I
    .restart local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .restart local v7    # "inputString":Ljava/lang/StringBuilder;
    .local v11, "lines":[Ljava/lang/String;
    .local v18, "expectedString":Ljava/lang/StringBuilder;
    .restart local v19    # "savedErr":Ljava/io/PrintStream;
    .local v20, "savedOut":Ljava/io/PrintStream;
    :catch_3
    move-exception v0

    move-object/from16 v22, v4

    move-object v10, v6

    move-object/from16 v26, v18

    move-object/from16 v2, v19

    move-object/from16 v12, v20

    move/from16 v20, v5

    move-object/from16 v18, v11

    move-object v11, v7

    .line 444
    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v5    # "i":I
    .end local v6    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v7    # "inputString":Ljava/lang/StringBuilder;
    .end local v19    # "savedErr":Ljava/io/PrintStream;
    .local v0, "e":Lorg/mozilla/javascript/RhinoException;
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .local v11, "inputString":Ljava/lang/StringBuilder;
    .restart local v12    # "savedOut":Ljava/io/PrintStream;
    .local v18, "lines":[Ljava/lang/String;
    .local v20, "i":I
    .restart local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v26    # "expectedString":Ljava/lang/StringBuilder;
    :goto_5
    :try_start_4
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v3

    invoke-static {v3, v0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 446
    .end local v0    # "e":Lorg/mozilla/javascript/RhinoException;
    invoke-virtual {v1, v12}, Lorg/mozilla/javascript/tools/shell/Global;->setOut(Ljava/io/PrintStream;)V

    .line 447
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/shell/Global;->setErr(Ljava/io/PrintStream;)V

    .line 448
    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/Context;->setErrorReporter(Lorg/mozilla/javascript/ErrorReporter;)Lorg/mozilla/javascript/ErrorReporter;

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_6
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {v22 .. v22}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 450
    .end local v14    # "resultString":Ljava/lang/String;
    .local v0, "resultString":Ljava/lang/String;
    nop

    .line 451
    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Lorg/mozilla/javascript/tools/shell/Global;->doctestOutputMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 452
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "doctest failure running:\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "expected: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v4, v26

    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    .local v4, "expectedString":Ljava/lang/StringBuilder;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "actual: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 460
    .local v3, "message":Ljava/lang/String;
    if-eqz v9, :cond_5

    .line 461
    add-int v5, p5, v20

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v3, v9, v5, v6, v7}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v5

    throw v5

    .line 464
    :cond_5
    invoke-static {v3}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v5

    throw v5

    .line 451
    .end local v3    # "message":Ljava/lang/String;
    .end local v4    # "expectedString":Ljava/lang/StringBuilder;
    .restart local v26    # "expectedString":Ljava/lang/StringBuilder;
    :cond_6
    move-object/from16 v4, v26

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 467
    .end local v0    # "resultString":Ljava/lang/String;
    .end local v2    # "savedErr":Ljava/io/PrintStream;
    .end local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v11    # "inputString":Ljava/lang/StringBuilder;
    .end local v12    # "savedOut":Ljava/io/PrintStream;
    .end local v17    # "err":Ljava/io/ByteArrayOutputStream;
    .end local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    move-object/from16 v10, p3

    move v14, v6

    move v12, v7

    move-object/from16 v11, v18

    move/from16 v2, v20

    move/from16 v0, v21

    goto/16 :goto_1

    .line 446
    .restart local v2    # "savedErr":Ljava/io/PrintStream;
    .restart local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .restart local v11    # "inputString":Ljava/lang/StringBuilder;
    .restart local v12    # "savedOut":Ljava/io/PrintStream;
    .restart local v14    # "resultString":Ljava/lang/String;
    .restart local v17    # "err":Ljava/io/ByteArrayOutputStream;
    .restart local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v26    # "expectedString":Ljava/lang/StringBuilder;
    :catchall_4
    move-exception v0

    move-object/from16 v4, v26

    .end local v26    # "expectedString":Ljava/lang/StringBuilder;
    .restart local v4    # "expectedString":Ljava/lang/StringBuilder;
    :goto_7
    invoke-virtual {v1, v12}, Lorg/mozilla/javascript/tools/shell/Global;->setOut(Ljava/io/PrintStream;)V

    .line 447
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/shell/Global;->setErr(Ljava/io/PrintStream;)V

    .line 448
    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/Context;->setErrorReporter(Lorg/mozilla/javascript/ErrorReporter;)Lorg/mozilla/javascript/ErrorReporter;

    .line 449
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {v22 .. v22}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 450
    .end local v14    # "resultString":Ljava/lang/String;
    .local v3, "resultString":Ljava/lang/String;
    throw v0

    .line 468
    .end local v3    # "resultString":Ljava/lang/String;
    .end local v4    # "expectedString":Ljava/lang/StringBuilder;
    .end local v10    # "savedErrorReporter":Lorg/mozilla/javascript/ErrorReporter;
    .end local v12    # "savedOut":Ljava/io/PrintStream;
    .end local v17    # "err":Ljava/io/ByteArrayOutputStream;
    .end local v18    # "lines":[Ljava/lang/String;
    .end local v20    # "i":I
    .end local v21    # "testCount":I
    .end local v22    # "out":Ljava/io/ByteArrayOutputStream;
    .local v0, "testCount":I
    .local v2, "i":I
    .local v11, "lines":[Ljava/lang/String;
    :cond_7
    return v0
.end method

.method public setErr(Ljava/io/PrintStream;)V
    .locals 0
    .param p1, "err"    # Ljava/io/PrintStream;

    .line 835
    iput-object p1, p0, Lorg/mozilla/javascript/tools/shell/Global;->errStream:Ljava/io/PrintStream;

    .line 836
    return-void
.end method

.method public setIn(Ljava/io/InputStream;)V
    .locals 0
    .param p1, "in"    # Ljava/io/InputStream;

    .line 819
    iput-object p1, p0, Lorg/mozilla/javascript/tools/shell/Global;->inStream:Ljava/io/InputStream;

    .line 820
    return-void
.end method

.method public setOut(Ljava/io/PrintStream;)V
    .locals 0
    .param p1, "out"    # Ljava/io/PrintStream;

    .line 827
    iput-object p1, p0, Lorg/mozilla/javascript/tools/shell/Global;->outStream:Ljava/io/PrintStream;

    .line 828
    return-void
.end method

.method public setSealedStdLib(Z)V
    .locals 0
    .param p1, "value"    # Z

    .line 839
    iput-boolean p1, p0, Lorg/mozilla/javascript/tools/shell/Global;->sealedStdLib:Z

    .line 840
    return-void
.end method
