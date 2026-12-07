.class final Lcom/mimax/ai/Vault;
.super Ljava/lang/Object;
.source "Vault.java"


# static fields
.field private static cached:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ct()[B
    .locals 1

    .line 23
    const/16 v0, 0x59

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0x4dt
        -0x5ct
        0x6bt
        0x79t
        0x5ft
        -0x47t
        -0x66t
        -0x10t
        0x7t
        -0x4dt
        0xet
        -0x56t
        -0x32t
        0x14t
        -0x6ct
        0x49t
        0x4at
        -0x1ct
        0x3at
        -0x4t
        0x31t
        0x20t
        0x3ct
        -0x44t
        0x65t
        -0x6t
        0x6ft
        0x4t
        -0x7ct
        -0x13t
        0x53t
        0x2t
        -0x6ft
        0x75t
        -0xdt
        0x18t
        0x0t
        0xat
        0x53t
        0x31t
        -0x51t
        -0x6bt
        0x23t
        -0x37t
        -0x1at
        -0x4ct
        -0x7ft
        -0x17t
        -0x48t
        0x3t
        -0x3ft
        -0x1ct
        -0x6bt
        0x6bt
        0x45t
        0x18t
        -0x5ft
        -0x26t
        0x6bt
        -0x4et
        -0x7ft
        0x4t
        -0x80t
        -0x4et
        0x24t
        0x32t
        0x21t
        -0x6bt
        0x56t
        0x3bt
        0x29t
        -0x5et
        0x22t
        -0x45t
        0x1ct
        0x79t
        -0x25t
        0x5dt
        -0x24t
        -0x7bt
        -0x31t
        0x25t
        0x4ft
        -0x6ct
        0x50t
        0x27t
        -0x43t
        -0x43t
        0x16t
    .end array-data
.end method

.method private static iv()[B
    .locals 1

    .line 22
    const/16 v0, 0xc

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        0x49t
        -0x49t
        -0x6at
        -0x6t
        0x46t
        -0x3dt
        -0x1dt
        0x25t
        0x59t
        0x52t
        -0x66t
        -0x32t
    .end array-data
.end method

.method static declared-synchronized key()Ljava/lang/String;
    .locals 9

    const-class v0, Lcom/mimax/ai/Vault;

    monitor-enter v0

    .line 28
    :try_start_0
    sget-object v1, Lcom/mimax/ai/Vault;->cached:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/mimax/ai/Vault;->cached:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return-object v1

    .line 30
    :cond_0
    const/16 v1, 0x20

    :try_start_1
    new-array v2, v1, [B

    .line 31
    .local v2, "r":[B
    invoke-static {}, Lcom/mimax/ai/Vault;->p0()[B

    move-result-object v3

    invoke-static {}, Lcom/mimax/ai/Vault;->p1()[B

    move-result-object v4

    invoke-static {}, Lcom/mimax/ai/Vault;->p2()[B

    move-result-object v5

    invoke-static {}, Lcom/mimax/ai/Vault;->p3()[B

    move-result-object v6

    filled-new-array {v3, v4, v5, v6}, [[B

    move-result-object v3

    .line 32
    .local v3, "ps":[[B
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v1, :cond_1

    div-int/lit8 v5, v4, 0x8

    aget-object v5, v3, v5

    rem-int/lit8 v6, v4, 0x8

    aget-byte v5, v5, v6

    invoke-static {v4}, Lcom/mimax/ai/Vault;->mask(I)B

    move-result v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 33
    .end local v4    # "i":I
    :cond_1
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 34
    .local v1, "sha":Ljava/security/MessageDigest;
    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update([B)V

    .line 35
    const-string v4, "com.mimax.ai.v1"

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/security/MessageDigest;->update([B)V

    .line 36
    const-string v4, "AES/GCM/NoPadding"

    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    .line 37
    .local v4, "c":Ljavax/crypto/Cipher;
    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v6

    const-string v7, "AES"

    invoke-direct {v5, v6, v7}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v6, Ljavax/crypto/spec/GCMParameterSpec;

    invoke-static {}, Lcom/mimax/ai/Vault;->iv()[B

    move-result-object v7

    const/16 v8, 0x80

    invoke-direct {v6, v8, v7}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v7, 0x2

    invoke-virtual {v4, v7, v5, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 38
    new-instance v5, Ljava/lang/String;

    invoke-static {}, Lcom/mimax/ai/Vault;->ct()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sput-object v5, Lcom/mimax/ai/Vault;->cached:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    .end local v1    # "sha":Ljava/security/MessageDigest;
    .end local v2    # "r":[B
    .end local v3    # "ps":[[B
    .end local v4    # "c":Ljavax/crypto/Cipher;
    goto :goto_1

    .line 39
    :catchall_0
    move-exception v1

    .line 40
    .local v1, "e":Ljava/lang/Throwable;
    :try_start_2
    const-string v2, ""

    sput-object v2, Lcom/mimax/ai/Vault;->cached:Ljava/lang/String;

    .line 42
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_1
    sget-object v1, Lcom/mimax/ai/Vault;->cached:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object v1

    .line 27
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method private static mask(I)B
    .locals 2
    .param p0, "i"    # I

    .line 25
    mul-int/lit8 v0, p0, 0x49

    add-int/lit8 v0, v0, 0x13

    shl-int/lit8 v1, p0, 0x3

    xor-int/2addr v0, v1

    xor-int/lit16 v0, v0, 0xa7

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    return v0
.end method

.method private static p0()[B
    .locals 1

    .line 18
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0x80t
        0x57t
        -0x7t
        -0x45t
        0x70t
        -0x4ct
        0x68t
        0x7dt
    .end array-data
.end method

.method private static p1()[B
    .locals 1

    .line 19
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0x7dt
        0x7dt
        -0x1at
        0x33t
        -0x63t
        -0x59t
        -0x3ft
        -0x14t
    .end array-data
.end method

.method private static p2()[B
    .locals 1

    .line 20
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        0x45t
        0x2bt
        -0x18t
        0xdt
        -0x5ft
        0x54t
        0x34t
        0x7ft
    .end array-data
.end method

.method private static p3()[B
    .locals 1

    .line 21
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0x1dt
        0x1ct
        0x22t
        -0x56t
        -0x2ct
        -0x2et
        0x57t
        0x24t
    .end array-data
.end method
