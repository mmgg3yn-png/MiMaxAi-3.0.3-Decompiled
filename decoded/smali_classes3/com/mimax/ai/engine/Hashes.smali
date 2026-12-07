.class public final Lcom/mimax/ai/engine/Hashes;
.super Ljava/lang/Object;
.source "Hashes.java"


# static fields
.field public static final ALGOS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 12
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "MD5"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "SHA-1"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "SHA-256"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "SHA-512"

    aput-object v2, v0, v1

    sput-object v0, Lcom/mimax/ai/engine/Hashes;->ALGOS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static all(Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)[Ljava/lang/String;
    .locals 16
    .param p0, "f"    # Ljava/io/File;
    .param p1, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    move-object/from16 v1, p1

    sget-object v0, Lcom/mimax/ai/engine/Hashes;->ALGOS:[Ljava/lang/String;

    array-length v0, v0

    new-array v2, v0, [Ljava/security/MessageDigest;

    .line 17
    .local v2, "md":[Ljava/security/MessageDigest;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    :try_start_0
    array-length v3, v2

    if-ge v0, v3, :cond_0

    sget-object v3, Lcom/mimax/ai/engine/Hashes;->ALGOS:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    aput-object v3, v2, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 18
    .end local v0    # "i":I
    :cond_0
    nop

    .line 19
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v3

    .local v3, "total":J
    const-wide/16 v5, 0x0

    .line 20
    .local v5, "done":J
    new-instance v0, Ljava/io/FileInputStream;

    move-object/from16 v7, p0

    invoke-direct {v0, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v8, v0

    .line 21
    .local v8, "in":Ljava/io/InputStream;
    const/high16 v0, 0x40000

    :try_start_1
    new-array v0, v0, [B

    .line 23
    .local v0, "b":[B
    :cond_1
    :goto_1
    invoke-virtual {v8, v0}, Ljava/io/InputStream;->read([B)I

    move-result v9

    move v10, v9

    .local v10, "n":I
    const/4 v11, 0x0

    if-lez v9, :cond_4

    .line 24
    if-eqz p2, :cond_2

    invoke-virtual/range {p2 .. p2}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 25
    :cond_2
    array-length v9, v2

    move v12, v11

    :goto_2
    if-ge v12, v9, :cond_3

    aget-object v13, v2, v12

    .local v13, "m":Ljava/security/MessageDigest;
    invoke-virtual {v13, v0, v11, v10}, Ljava/security/MessageDigest;->update([BII)V

    .end local v13    # "m":Ljava/security/MessageDigest;
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 26
    :cond_3
    int-to-long v11, v10

    add-long/2addr v5, v11

    .line 27
    if-eqz v1, :cond_1

    invoke-interface {v1, v5, v6, v3, v4}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 29
    .end local v0    # "b":[B
    .end local v10    # "n":I
    :cond_4
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 30
    .end local v8    # "in":Ljava/io/InputStream;
    array-length v0, v2

    new-array v0, v0, [Ljava/lang/String;

    .line 31
    .local v0, "out":[Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_3
    array-length v9, v2

    if-ge v8, v9, :cond_6

    .line 32
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    .local v9, "sb":Ljava/lang/StringBuilder;
    aget-object v10, v2, v8

    invoke-virtual {v10}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v10

    array-length v12, v10

    move v13, v11

    :goto_4
    if-ge v13, v12, :cond_5

    aget-byte v14, v10, v13

    .local v14, "x":B
    invoke-static {v14}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v15

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    const-string v11, "%02x"

    invoke-static {v11, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .end local v14    # "x":B
    add-int/lit8 v13, v13, 0x1

    const/4 v11, 0x0

    goto :goto_4

    .line 34
    :cond_5
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v0, v8

    .line 31
    .end local v9    # "sb":Ljava/lang/StringBuilder;
    add-int/lit8 v8, v8, 0x1

    const/4 v11, 0x0

    goto :goto_3

    .line 36
    .end local v8    # "i":I
    :cond_6
    return-object v0

    .line 20
    .end local v0    # "out":[Ljava/lang/String;
    .local v8, "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object v9, v0

    :try_start_2
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v10, v0

    invoke-virtual {v9, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v9

    .line 18
    .end local v3    # "total":J
    .end local v5    # "done":J
    .end local v8    # "in":Ljava/io/InputStream;
    :catch_0
    move-exception v0

    move-object/from16 v7, p0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/io/IOException;

    const-string v4, "\u062e\u0648\u0627\u0631\u0632\u0645\u064a\u0629 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method
