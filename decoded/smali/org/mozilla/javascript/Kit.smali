.class public Lorg/mozilla/javascript/Kit;
.super Ljava/lang/Object;
.source "Kit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/Kit$ComplexKey;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addListener(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "bag"    # Ljava/lang/Object;
    .param p1, "listener"    # Ljava/lang/Object;

    .line 149
    if-eqz p1, :cond_4

    .line 150
    instance-of v0, p1, [Ljava/lang/Object;

    if-nez v0, :cond_3

    .line 152
    if-nez p0, :cond_0

    .line 153
    move-object p0, p1

    goto :goto_0

    .line 154
    :cond_0
    instance-of v0, p0, [Ljava/lang/Object;

    if-nez v0, :cond_1

    .line 155
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v0

    move-object p0, v0

    goto :goto_0

    .line 157
    :cond_1
    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 158
    .local v0, "array":[Ljava/lang/Object;
    array-length v1, v0

    .line 160
    .local v1, "L":I
    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    .line 161
    add-int/lit8 v2, v1, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 162
    .local v2, "tmp":[Ljava/lang/Object;
    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 163
    aput-object p1, v2, v1

    .line 164
    move-object p0, v2

    .line 167
    .end local v0    # "array":[Ljava/lang/Object;
    .end local v1    # "L":I
    .end local v2    # "tmp":[Ljava/lang/Object;
    :goto_0
    return-object p0

    .line 160
    .restart local v0    # "array":[Ljava/lang/Object;
    .restart local v1    # "L":I
    :cond_2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2

    .line 150
    .end local v0    # "array":[Ljava/lang/Object;
    .end local v1    # "L":I
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 149
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public static classOrNull(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;
    .locals 1
    .param p0, "loader"    # Ljava/lang/ClassLoader;
    .param p1, "className"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ClassLoader;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 34
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 38
    :catch_0
    move-exception v0

    goto :goto_1

    .line 37
    :catch_1
    move-exception v0

    goto :goto_0

    .line 36
    :catch_2
    move-exception v0

    goto :goto_0

    .line 35
    :catch_3
    move-exception v0

    .line 41
    :goto_0
    nop

    .line 42
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static classOrNull(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1
    .param p0, "className"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 20
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 24
    :catch_0
    move-exception v0

    goto :goto_1

    .line 23
    :catch_1
    move-exception v0

    goto :goto_0

    .line 22
    :catch_2
    move-exception v0

    goto :goto_0

    .line 21
    :catch_3
    move-exception v0

    .line 27
    :goto_0
    nop

    .line 28
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static codeBug()Ljava/lang/RuntimeException;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 356
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "FAILED ASSERTION"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 358
    .local v0, "ex":Ljava/lang/RuntimeException;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/RuntimeException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 359
    throw v0
.end method

.method public static codeBug(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 2
    .param p0, "msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FAILED ASSERTION: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 369
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 371
    .local v0, "ex":Ljava/lang/RuntimeException;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/RuntimeException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 372
    throw v0
.end method

.method public static getListener(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 4
    .param p0, "bag"    # Ljava/lang/Object;
    .param p1, "index"    # I

    .line 231
    const/4 v0, 0x2

    const/4 v1, 0x0

    if-nez p1, :cond_3

    .line 232
    if-nez p0, :cond_0

    return-object v1

    .line 233
    :cond_0
    instance-of v1, p0, [Ljava/lang/Object;

    if-nez v1, :cond_1

    return-object p0

    .line 234
    :cond_1
    move-object v1, p0

    check-cast v1, [Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    .line 236
    .local v1, "array":[Ljava/lang/Object;
    array-length v2, v1

    if-lt v2, v0, :cond_2

    .line 237
    const/4 v0, 0x0

    aget-object v0, v1, v0

    return-object v0

    .line 236
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 238
    .end local v1    # "array":[Ljava/lang/Object;
    :cond_3
    const/4 v2, 0x1

    if-ne p1, v2, :cond_6

    .line 239
    instance-of v0, p0, [Ljava/lang/Object;

    if-nez v0, :cond_5

    .line 240
    if-eqz p0, :cond_4

    .line 241
    return-object v1

    .line 240
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 243
    :cond_5
    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 245
    .local v0, "array":[Ljava/lang/Object;
    aget-object v1, v0, v2

    return-object v1

    .line 248
    .end local v0    # "array":[Ljava/lang/Object;
    :cond_6
    move-object v2, p0

    check-cast v2, [Ljava/lang/Object;

    check-cast v2, [Ljava/lang/Object;

    .line 249
    .local v2, "array":[Ljava/lang/Object;
    array-length v3, v2

    .line 250
    .local v3, "L":I
    if-lt v3, v0, :cond_8

    .line 251
    if-ne p1, v3, :cond_7

    return-object v1

    .line 252
    :cond_7
    aget-object v0, v2, p1

    return-object v0

    .line 250
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method static initHash(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "initialValue"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 257
    .local p0, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    monitor-enter p0

    .line 258
    :try_start_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 259
    .local v0, "current":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 260
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 262
    :cond_0
    move-object p2, v0

    .line 264
    .end local v0    # "current":Ljava/lang/Object;
    :goto_0
    monitor-exit p0

    .line 265
    return-object p2

    .line 264
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static makeHashKeyFromPair(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "key1"    # Ljava/lang/Object;
    .param p1, "key2"    # Ljava/lang/Object;

    .line 295
    if-eqz p0, :cond_1

    .line 296
    if-eqz p1, :cond_0

    .line 297
    new-instance v0, Lorg/mozilla/javascript/Kit$ComplexKey;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/Kit$ComplexKey;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 296
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 295
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method static newInstanceOrNull(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 47
    .local p0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 48
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    goto :goto_0

    :catch_4
    move-exception v0

    goto :goto_0

    :catch_5
    move-exception v0

    .line 55
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static readReader(Ljava/io/Reader;)Ljava/lang/String;
    .locals 8
    .param p0, "reader"    # Ljava/io/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 302
    .local v0, "in":Ljava/io/BufferedReader;
    const/16 v1, 0x400

    :try_start_0
    new-array v2, v1, [C

    .line 303
    .local v2, "cbuf":[C
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 305
    .local v3, "sb":Ljava/lang/StringBuilder;
    :goto_0
    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v1}, Ljava/io/BufferedReader;->read([CII)I

    move-result v5

    move v6, v5

    .local v6, "bytes_read":I
    const/4 v7, -0x1

    if-eq v5, v7, :cond_0

    .line 306
    invoke-virtual {v3, v2, v4, v6}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 308
    :cond_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 309
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 308
    return-object v1

    .line 301
    .end local v2    # "cbuf":[C
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "bytes_read":I
    :catchall_0
    move-exception v1

    .end local v0    # "in":Ljava/io/BufferedReader;
    .end local p0    # "reader":Ljava/io/Reader;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 309
    .restart local v0    # "in":Ljava/io/BufferedReader;
    .restart local p0    # "reader":Ljava/io/Reader;
    :catchall_1
    move-exception v2

    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
.end method

.method public static readStream(Ljava/io/InputStream;I)[B
    .locals 6
    .param p0, "is"    # Ljava/io/InputStream;
    .param p1, "initialBufferCapacity"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    if-lez p1, :cond_4

    .line 317
    new-array v0, p1, [B

    .line 318
    .local v0, "buffer":[B
    const/4 v1, 0x0

    .line 320
    .local v1, "cursor":I
    :goto_0
    array-length v2, v0

    sub-int/2addr v2, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 321
    .local v2, "n":I
    const/4 v3, 0x0

    if-gez v2, :cond_1

    .line 322
    nop

    .line 342
    .end local v2    # "n":I
    array-length v2, v0

    if-eq v1, v2, :cond_0

    .line 343
    new-array v2, v1, [B

    .line 344
    .local v2, "tmp":[B
    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 345
    move-object v0, v2

    .line 347
    .end local v2    # "tmp":[B
    :cond_0
    return-object v0

    .line 324
    .local v2, "n":I
    :cond_1
    add-int/2addr v1, v2

    .line 325
    array-length v4, v0

    if-ne v1, v4, :cond_3

    .line 326
    const/4 v4, -0x1

    .line 327
    .local v4, "readahead":I
    if-ne v1, p1, :cond_2

    .line 328
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v4

    .line 329
    if-gez v4, :cond_2

    .line 330
    return-object v0

    .line 333
    :cond_2
    array-length v5, v0

    mul-int/lit8 v5, v5, 0x2

    new-array v5, v5, [B

    .line 334
    .local v5, "tmp":[B
    invoke-static {v0, v3, v5, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 335
    move-object v0, v5

    .line 336
    const/4 v3, -0x1

    if-eq v4, v3, :cond_3

    .line 337
    .end local v4    # "readahead":I
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "cursor":I
    .local v3, "cursor":I
    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 338
    move v1, v3

    .line 341
    .end local v2    # "n":I
    .end local v3    # "cursor":I
    .end local v5    # "tmp":[B
    .restart local v1    # "cursor":I
    :cond_3
    goto :goto_0

    .line 314
    .end local v0    # "buffer":[B
    .end local v1    # "cursor":I
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad initialBufferCapacity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static removeListener(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p0, "bag"    # Ljava/lang/Object;
    .param p1, "listener"    # Ljava/lang/Object;

    .line 184
    if-eqz p1, :cond_8

    .line 185
    instance-of v0, p1, [Ljava/lang/Object;

    if-nez v0, :cond_7

    .line 187
    if-ne p0, p1, :cond_0

    .line 188
    const/4 p0, 0x0

    goto :goto_0

    .line 189
    :cond_0
    instance-of v0, p0, [Ljava/lang/Object;

    if-eqz v0, :cond_6

    .line 190
    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 191
    .local v0, "array":[Ljava/lang/Object;
    array-length v1, v0

    .line 193
    .local v1, "L":I
    const/4 v2, 0x2

    if-lt v1, v2, :cond_5

    .line 194
    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    .line 195
    const/4 v2, 0x1

    aget-object v4, v0, v2

    if-ne v4, p1, :cond_1

    .line 196
    aget-object p0, v0, v3

    goto :goto_0

    .line 197
    :cond_1
    aget-object v3, v0, v3

    if-ne v3, p1, :cond_6

    .line 198
    aget-object p0, v0, v2

    goto :goto_0

    .line 201
    :cond_2
    move v2, v1

    .line 203
    .local v2, "i":I
    :cond_3
    add-int/lit8 v2, v2, -0x1

    .line 204
    aget-object v4, v0, v2

    if-ne v4, p1, :cond_4

    .line 205
    add-int/lit8 v4, v1, -0x1

    new-array v4, v4, [Ljava/lang/Object;

    .line 206
    .local v4, "tmp":[Ljava/lang/Object;
    invoke-static {v0, v3, v4, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 207
    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v5, v2, 0x1

    sub-int v5, v1, v5

    invoke-static {v0, v3, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 208
    move-object p0, v4

    .line 209
    goto :goto_0

    .line 211
    .end local v4    # "tmp":[Ljava/lang/Object;
    :cond_4
    if-nez v2, :cond_3

    goto :goto_0

    .line 193
    .end local v2    # "i":I
    :cond_5
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2

    .line 215
    .end local v0    # "array":[Ljava/lang/Object;
    .end local v1    # "L":I
    :cond_6
    :goto_0
    return-object p0

    .line 185
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 184
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method static testIfCanLoadRhinoClasses(Ljava/lang/ClassLoader;)Z
    .locals 3
    .param p0, "loader"    # Ljava/lang/ClassLoader;

    .line 60
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ContextFactoryClass:Ljava/lang/Class;

    .line 61
    .local v0, "testClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lorg/mozilla/javascript/Kit;->classOrNull(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 62
    .local v1, "x":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eq v1, v0, :cond_0

    .line 67
    const/4 v2, 0x0

    return v2

    .line 69
    :cond_0
    const/4 v2, 0x1

    return v2
.end method

.method public static xDigitToInt(II)I
    .locals 1
    .param p0, "c"    # I
    .param p1, "accumulator"    # I

    .line 80
    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    .line 81
    add-int/lit8 p0, p0, -0x30

    .line 82
    if-ltz p0, :cond_2

    .line 83
    goto :goto_0

    .line 85
    :cond_0
    const/16 v0, 0x46

    if-gt p0, v0, :cond_1

    .line 86
    const/16 v0, 0x41

    if-gt v0, p0, :cond_2

    .line 87
    add-int/lit8 p0, p0, -0x37

    .line 88
    goto :goto_0

    .line 90
    :cond_1
    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    .line 91
    const/16 v0, 0x61

    if-gt v0, p0, :cond_2

    .line 92
    add-int/lit8 p0, p0, -0x57

    .line 93
    nop

    .line 98
    :goto_0
    shl-int/lit8 v0, p1, 0x4

    or-int/2addr v0, p0

    return v0

    .line 96
    :cond_2
    const/4 v0, -0x1

    return v0
.end method
