.class public Lorg/mozilla/javascript/ObjToIntMap;
.super Ljava/lang/Object;
.source "ObjToIntMap.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    }
.end annotation


# static fields
.field private static final A:I = -0x61c88647

.field private static final DELETED:Ljava/lang/Object;

.field private static final check:Z = false

.field private static final serialVersionUID:J = -0x1567117278d454baL


# instance fields
.field private keyCount:I

.field private transient keys:[Ljava/lang/Object;

.field private transient occupiedCount:I

.field private power:I

.field private transient values:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 429
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 92
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    .line 93
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "keyCountHint"    # I

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 98
    :cond_0
    mul-int/lit8 v0, p1, 0x4

    div-int/lit8 v0, v0, 0x3

    .line 100
    .local v0, "minimalCapacity":I
    const/4 v1, 0x2

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x1

    shl-int/2addr v2, v1

    if-ge v2, v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 101
    :cond_1
    iput v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    .line 103
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 22
    sget-object v0, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    return-object v0
.end method

.method private ensureIndex(Ljava/lang/Object;)I
    .locals 12
    .param p1, "key"    # Ljava/lang/Object;

    .line 335
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 336
    .local v0, "hash":I
    const/4 v1, -0x1

    .line 337
    .local v1, "index":I
    const/4 v2, -0x1

    .line 338
    .local v2, "firstDeleted":I
    iget-object v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    .line 339
    const v3, -0x61c88647

    mul-int/2addr v3, v0

    .line 340
    .local v3, "fraction":I
    iget v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    rsub-int/lit8 v5, v5, 0x20

    ushr-int v1, v3, v5

    .line 341
    iget-object v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v5, v5, v1

    .line 342
    .local v5, "test":Ljava/lang/Object;
    if-eqz v5, :cond_7

    .line 343
    iget v6, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    shl-int v6, v4, v6

    .line 344
    .local v6, "N":I
    if-eq v5, p1, :cond_6

    iget-object v7, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    add-int v8, v6, v1

    aget v7, v7, v8

    if-ne v7, v0, :cond_0

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_2

    .line 347
    :cond_0
    sget-object v7, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    if-ne v5, v7, :cond_1

    .line 348
    move v2, v1

    .line 352
    :cond_1
    add-int/lit8 v7, v6, -0x1

    .line 353
    .local v7, "mask":I
    iget v8, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    invoke-static {v3, v7, v8}, Lorg/mozilla/javascript/ObjToIntMap;->tableLookupStep(III)I

    move-result v8

    .line 354
    .local v8, "step":I
    const/4 v9, 0x0

    .line 360
    .local v9, "n":I
    :cond_2
    :goto_0
    add-int v10, v1, v8

    and-int v1, v10, v7

    .line 361
    iget-object v10, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v5, v10, v1

    .line 362
    if-nez v5, :cond_3

    .line 363
    goto :goto_3

    .line 365
    :cond_3
    if-eq v5, p1, :cond_5

    iget-object v10, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    add-int v11, v6, v1

    aget v10, v10, v11

    if-ne v10, v0, :cond_4

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    goto :goto_1

    .line 368
    :cond_4
    sget-object v10, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    if-ne v5, v10, :cond_2

    if-gez v2, :cond_2

    .line 369
    move v2, v1

    goto :goto_0

    .line 366
    :cond_5
    :goto_1
    return v1

    .line 345
    .end local v7    # "mask":I
    .end local v8    # "step":I
    .end local v9    # "n":I
    :cond_6
    :goto_2
    return v1

    .line 376
    .end local v3    # "fraction":I
    .end local v5    # "test":Ljava/lang/Object;
    .end local v6    # "N":I
    :cond_7
    :goto_3
    if-ltz v2, :cond_8

    .line 377
    move v1, v2

    goto :goto_4

    .line 380
    :cond_8
    iget-object v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    if-eqz v3, :cond_a

    iget v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    mul-int/lit8 v3, v3, 0x4

    iget v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    shl-int v5, v4, v5

    mul-int/lit8 v5, v5, 0x3

    if-lt v3, v5, :cond_9

    goto :goto_5

    .line 385
    :cond_9
    iget v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    .line 387
    :goto_4
    iget-object v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aput-object p1, v3, v1

    .line 388
    iget-object v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    iget v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    shl-int v5, v4, v5

    add-int/2addr v5, v1

    aput v0, v3, v5

    .line 389
    iget v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 390
    return v1

    .line 382
    :cond_a
    :goto_5
    invoke-direct {p0}, Lorg/mozilla/javascript/ObjToIntMap;->rehashTable()V

    .line 383
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->insertNewKey(Ljava/lang/Object;I)I

    move-result v3

    return v3
.end method

.method private findIndex(Ljava/lang/Object;)I
    .locals 10
    .param p1, "key"    # Ljava/lang/Object;

    .line 240
    iget-object v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    if-eqz v0, :cond_5

    .line 241
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 242
    .local v0, "hash":I
    const v1, -0x61c88647

    mul-int/2addr v1, v0

    .line 243
    .local v1, "fraction":I
    iget v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    rsub-int/lit8 v2, v2, 0x20

    ushr-int v2, v1, v2

    .line 244
    .local v2, "index":I
    iget-object v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v3, v3, v2

    .line 245
    .local v3, "test":Ljava/lang/Object;
    if-eqz v3, :cond_5

    .line 246
    iget v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    const/4 v5, 0x1

    shl-int v4, v5, v4

    .line 247
    .local v4, "N":I
    if-eq v3, p1, :cond_4

    iget-object v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    add-int v6, v4, v2

    aget v5, v5, v6

    if-ne v5, v0, :cond_0

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 251
    :cond_0
    add-int/lit8 v5, v4, -0x1

    .line 252
    .local v5, "mask":I
    iget v6, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    invoke-static {v1, v5, v6}, Lorg/mozilla/javascript/ObjToIntMap;->tableLookupStep(III)I

    move-result v6

    .line 253
    .local v6, "step":I
    const/4 v7, 0x0

    .line 259
    .local v7, "n":I
    :cond_1
    add-int v8, v2, v6

    and-int v2, v8, v5

    .line 260
    iget-object v8, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v3, v8, v2

    .line 261
    if-nez v3, :cond_2

    .line 262
    goto :goto_1

    .line 264
    :cond_2
    if-eq v3, p1, :cond_3

    iget-object v8, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    add-int v9, v4, v2

    aget v8, v8, v9

    if-ne v8, v0, :cond_1

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 265
    :cond_3
    return v2

    .line 248
    .end local v5    # "mask":I
    .end local v6    # "step":I
    .end local v7    # "n":I
    :cond_4
    :goto_0
    return v2

    .line 270
    .end local v0    # "hash":I
    .end local v1    # "fraction":I
    .end local v2    # "index":I
    .end local v3    # "test":Ljava/lang/Object;
    .end local v4    # "N":I
    :cond_5
    :goto_1
    const/4 v0, -0x1

    return v0
.end method

.method private insertNewKey(Ljava/lang/Object;I)I
    .locals 8
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "hash"    # I

    .line 278
    const v0, -0x61c88647

    mul-int/2addr v0, p2

    .line 279
    .local v0, "fraction":I
    iget v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    rsub-int/lit8 v1, v1, 0x20

    ushr-int v1, v0, v1

    .line 280
    .local v1, "index":I
    iget v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    const/4 v3, 0x1

    shl-int v2, v3, v2

    .line 281
    .local v2, "N":I
    iget-object v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v4, v4, v1

    if-eqz v4, :cond_1

    .line 282
    add-int/lit8 v4, v2, -0x1

    .line 283
    .local v4, "mask":I
    iget v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    invoke-static {v0, v4, v5}, Lorg/mozilla/javascript/ObjToIntMap;->tableLookupStep(III)I

    move-result v5

    .line 284
    .local v5, "step":I
    move v6, v1

    .line 287
    .local v6, "firstIndex":I
    :cond_0
    add-int v7, v1, v5

    and-int v1, v7, v4

    .line 289
    iget-object v7, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v7, v7, v1

    if-nez v7, :cond_0

    .line 291
    .end local v4    # "mask":I
    .end local v5    # "step":I
    .end local v6    # "firstIndex":I
    :cond_1
    iget-object v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aput-object p1, v4, v1

    .line 292
    iget-object v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    add-int v5, v2, v1

    aput p2, v4, v5

    .line 293
    iget v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    .line 294
    iget v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 296
    return v1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 8
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 408
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 410
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 411
    .local v0, "writtenKeyCount":I
    if-eqz v0, :cond_0

    .line 412
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 413
    iget v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    const/4 v2, 0x1

    shl-int v1, v2, v1

    .line 414
    .local v1, "N":I
    new-array v2, v1, [Ljava/lang/Object;

    iput-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    .line 415
    mul-int/lit8 v2, v1, 0x2

    new-array v2, v2, [I

    iput-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    .line 416
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_0

    .line 417
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    .line 418
    .local v3, "key":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4

    .line 419
    .local v4, "hash":I
    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/ObjToIntMap;->insertNewKey(Ljava/lang/Object;I)I

    move-result v5

    .line 420
    .local v5, "index":I
    iget-object v6, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v7

    aput v7, v6, v5

    .line 416
    .end local v3    # "key":Ljava/lang/Object;
    .end local v4    # "hash":I
    .end local v5    # "index":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 423
    .end local v1    # "N":I
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private rehashTable()V
    .locals 11

    .line 300
    iget-object v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 303
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    shl-int v0, v1, v0

    .line 304
    .local v0, "N":I
    new-array v1, v0, [Ljava/lang/Object;

    iput-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    .line 305
    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    .line 306
    .end local v0    # "N":I
    goto :goto_1

    .line 308
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    mul-int/lit8 v0, v0, 0x2

    iget v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    if-lt v0, v2, :cond_1

    .line 310
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    .line 312
    :cond_1
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->power:I

    shl-int v0, v1, v0

    .line 313
    .restart local v0    # "N":I
    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    .line 314
    .local v1, "oldKeys":[Ljava/lang/Object;
    iget-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    .line 315
    .local v2, "oldValues":[I
    array-length v3, v1

    .line 316
    .local v3, "oldN":I
    new-array v4, v0, [Ljava/lang/Object;

    iput-object v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    .line 317
    mul-int/lit8 v4, v0, 0x2

    new-array v4, v4, [I

    iput-object v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    .line 319
    iget v4, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 320
    .local v4, "remaining":I
    const/4 v5, 0x0

    iput v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    iput v5, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    .line 321
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-eqz v4, :cond_3

    .line 322
    aget-object v6, v1, v5

    .line 323
    .local v6, "key":Ljava/lang/Object;
    if-eqz v6, :cond_2

    sget-object v7, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    if-eq v6, v7, :cond_2

    .line 324
    add-int v7, v3, v5

    aget v7, v2, v7

    .line 325
    .local v7, "keyHash":I
    invoke-direct {p0, v6, v7}, Lorg/mozilla/javascript/ObjToIntMap;->insertNewKey(Ljava/lang/Object;I)I

    move-result v8

    .line 326
    .local v8, "index":I
    iget-object v9, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    aget v10, v2, v5

    aput v10, v9, v8

    .line 327
    add-int/lit8 v4, v4, -0x1

    .line 321
    .end local v6    # "key":Ljava/lang/Object;
    .end local v7    # "keyHash":I
    .end local v8    # "index":I
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 331
    .end local v0    # "N":I
    .end local v1    # "oldKeys":[Ljava/lang/Object;
    .end local v2    # "oldValues":[I
    .end local v3    # "oldN":I
    .end local v4    # "remaining":I
    .end local v5    # "i":I
    :cond_3
    :goto_1
    return-void
.end method

.method private static tableLookupStep(III)I
    .locals 2
    .param p0, "fraction"    # I
    .param p1, "mask"    # I
    .param p2, "power"    # I

    .line 232
    mul-int/lit8 v0, p2, 0x2

    rsub-int/lit8 v0, v0, 0x20

    .line 233
    .local v0, "shift":I
    if-ltz v0, :cond_0

    .line 234
    ushr-int v1, p0, v0

    and-int/2addr v1, p1

    or-int/lit8 v1, v1, 0x1

    return v1

    .line 236
    :cond_0
    neg-int v1, v0

    ushr-int v1, p1, v1

    and-int/2addr v1, p0

    or-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 4
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 396
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 397
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eqz v0, :cond_1

    .line 398
    iget-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v2, v2, v1

    .line 399
    .local v2, "key":Ljava/lang/Object;
    if-eqz v2, :cond_0

    sget-object v3, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    if-eq v2, v3, :cond_0

    .line 400
    add-int/lit8 v0, v0, -0x1

    .line 401
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 402
    iget-object v3, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    aget v3, v3, v1

    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 397
    .end local v2    # "key":Ljava/lang/Object;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 405
    .end local v1    # "i":I
    :cond_1
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 3

    .line 190
    iget-object v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    array-length v0, v0

    .line 191
    .local v0, "i":I
    :goto_0
    if-eqz v0, :cond_0

    .line 192
    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x0

    aput-object v2, v1, v0

    goto :goto_0

    .line 194
    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 195
    iput v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->occupiedCount:I

    .line 196
    return-void
.end method

.method public get(Ljava/lang/Object;I)I
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "defaultValue"    # I

    .line 126
    if-nez p1, :cond_0

    .line 127
    sget-object p1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    .line 129
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->findIndex(Ljava/lang/Object;)I

    move-result v0

    .line 130
    .local v0, "index":I
    if-ltz v0, :cond_1

    .line 131
    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    aget v1, v1, v0

    return v1

    .line 133
    :cond_1
    return p2
.end method

.method public getExisting(Ljava/lang/Object;)I
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 143
    if-nez p1, :cond_0

    .line 144
    sget-object p1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    .line 146
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->findIndex(Ljava/lang/Object;)I

    move-result v0

    .line 147
    .local v0, "index":I
    if-ltz v0, :cond_1

    .line 148
    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    aget v1, v1, v0

    return v1

    .line 151
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 152
    const/4 v1, 0x0

    return v1
.end method

.method public getKeys([Ljava/lang/Object;I)V
    .locals 4
    .param p1, "array"    # [Ljava/lang/Object;
    .param p2, "offset"    # I

    .line 217
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 218
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eqz v0, :cond_2

    .line 219
    iget-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v2, v2, v1

    .line 220
    .local v2, "key":Ljava/lang/Object;
    if-eqz v2, :cond_1

    sget-object v3, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    if-eq v2, v3, :cond_1

    .line 221
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    if-ne v2, v3, :cond_0

    .line 222
    const/4 v2, 0x0

    .line 224
    :cond_0
    aput-object v2, p1, p2

    .line 225
    add-int/lit8 p2, p2, 0x1

    .line 226
    add-int/lit8 v0, v0, -0x1

    .line 218
    .end local v2    # "key":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 229
    .end local v1    # "i":I
    :cond_2
    return-void
.end method

.method public getKeys()[Ljava/lang/Object;
    .locals 2

    .line 211
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 212
    .local v0, "array":[Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/ObjToIntMap;->getKeys([Ljava/lang/Object;I)V

    .line 213
    return-object v0
.end method

.method public has(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 114
    if-nez p1, :cond_0

    .line 115
    sget-object p1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    .line 117
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->findIndex(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method final initIterator(Lorg/mozilla/javascript/ObjToIntMap$Iterator;)V
    .locals 3
    .param p1, "i"    # Lorg/mozilla/javascript/ObjToIntMap$Iterator;

    .line 206
    iget-object v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    iget v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->init([Ljava/lang/Object;[II)V

    .line 207
    return-void
.end method

.method public intern(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "keyArg"    # Ljava/lang/Object;

    .line 168
    const/4 v0, 0x0

    .line 169
    .local v0, "nullKey":Z
    if-nez p1, :cond_0

    .line 170
    const/4 v0, 0x1

    .line 171
    sget-object p1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    .line 173
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->ensureIndex(Ljava/lang/Object;)I

    move-result v1

    .line 174
    .local v1, "index":I
    iget-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    const/4 v3, 0x0

    aput v3, v2, v1

    .line 175
    if-eqz v0, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    aget-object v2, v2, v1

    :goto_0
    return-object v2
.end method

.method public isEmpty()Z
    .locals 1

    .line 106
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public newIterator()Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    .locals 1

    .line 199
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap$Iterator;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;-><init>(Lorg/mozilla/javascript/ObjToIntMap;)V

    return-object v0
.end method

.method public put(Ljava/lang/Object;I)V
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # I

    .line 156
    if-nez p1, :cond_0

    .line 157
    sget-object p1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    .line 159
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->ensureIndex(Ljava/lang/Object;)I

    move-result v0

    .line 160
    .local v0, "index":I
    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->values:[I

    aput p2, v1, v0

    .line 161
    return-void
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/Object;

    .line 179
    if-nez p1, :cond_0

    .line 180
    sget-object p1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    .line 182
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->findIndex(Ljava/lang/Object;)I

    move-result v0

    .line 183
    .local v0, "index":I
    if-ltz v0, :cond_1

    .line 184
    iget-object v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keys:[Ljava/lang/Object;

    sget-object v2, Lorg/mozilla/javascript/ObjToIntMap;->DELETED:Ljava/lang/Object;

    aput-object v2, v1, v0

    .line 185
    iget v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    .line 187
    :cond_1
    return-void
.end method

.method public size()I
    .locals 1

    .line 110
    iget v0, p0, Lorg/mozilla/javascript/ObjToIntMap;->keyCount:I

    return v0
.end method
