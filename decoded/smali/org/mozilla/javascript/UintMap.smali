.class public Lorg/mozilla/javascript/UintMap;
.super Ljava/lang/Object;
.source "UintMap.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final A:I = -0x61c88647

.field private static final DELETED:I = -0x2

.field private static final EMPTY:I = -0x1

.field private static final check:Z = false

.field private static final serialVersionUID:J = 0x3ae1178bbc3ee17cL


# instance fields
.field private transient ivaluesShift:I

.field private keyCount:I

.field private transient keys:[I

.field private transient occupiedCount:I

.field private power:I

.field private transient values:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/UintMap;-><init>(I)V

    .line 30
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "initialCapacity"    # I

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 35
    :cond_0
    mul-int/lit8 v0, p1, 0x4

    div-int/lit8 v0, v0, 0x3

    .line 37
    .local v0, "minimalCapacity":I
    const/4 v1, 0x2

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x1

    shl-int/2addr v2, v1

    if-ge v2, v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 38
    :cond_1
    iput v1, p0, Lorg/mozilla/javascript/UintMap;->power:I

    .line 40
    return-void
.end method

.method private ensureIndex(IZ)I
    .locals 12
    .param p1, "key"    # I
    .param p2, "intType"    # Z

    .line 293
    const/4 v0, -0x1

    .line 294
    .local v0, "index":I
    const/4 v1, -0x1

    .line 295
    .local v1, "firstDeleted":I
    iget-object v2, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 296
    .local v2, "keys":[I
    const/4 v3, 0x1

    if-eqz v2, :cond_5

    .line 297
    const v4, -0x61c88647

    mul-int/2addr v4, p1

    .line 298
    .local v4, "fraction":I
    iget v5, p0, Lorg/mozilla/javascript/UintMap;->power:I

    rsub-int/lit8 v5, v5, 0x20

    ushr-int v0, v4, v5

    .line 299
    aget v5, v2, v0

    .line 300
    .local v5, "entry":I
    if-ne v5, p1, :cond_0

    .line 301
    return v0

    .line 303
    :cond_0
    const/4 v6, -0x1

    if-eq v5, v6, :cond_5

    .line 304
    const/4 v7, -0x2

    if-ne v5, v7, :cond_1

    .line 305
    move v1, v0

    .line 308
    :cond_1
    iget v8, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int v8, v3, v8

    sub-int/2addr v8, v3

    .line 309
    .local v8, "mask":I
    iget v9, p0, Lorg/mozilla/javascript/UintMap;->power:I

    invoke-static {v4, v8, v9}, Lorg/mozilla/javascript/UintMap;->tableLookupStep(III)I

    move-result v9

    .line 310
    .local v9, "step":I
    const/4 v10, 0x0

    .line 316
    .local v10, "n":I
    :cond_2
    add-int v11, v0, v9

    and-int v0, v11, v8

    .line 317
    aget v5, v2, v0

    .line 318
    if-ne v5, p1, :cond_3

    .line 319
    return v0

    .line 321
    :cond_3
    if-ne v5, v7, :cond_4

    if-gez v1, :cond_4

    .line 322
    move v1, v0

    .line 324
    :cond_4
    if-ne v5, v6, :cond_2

    .line 329
    .end local v4    # "fraction":I
    .end local v5    # "entry":I
    .end local v8    # "mask":I
    .end local v9    # "step":I
    .end local v10    # "n":I
    :cond_5
    if-ltz v1, :cond_6

    .line 330
    move v0, v1

    goto :goto_0

    .line 333
    :cond_6
    if-eqz v2, :cond_8

    iget v4, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    mul-int/lit8 v4, v4, 0x4

    iget v5, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int v5, v3, v5

    mul-int/lit8 v5, v5, 0x3

    if-lt v4, v5, :cond_7

    goto :goto_1

    .line 338
    :cond_7
    iget v4, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    .line 340
    :goto_0
    aput p1, v2, v0

    .line 341
    iget v4, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 342
    return v0

    .line 335
    :cond_8
    :goto_1
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/UintMap;->rehashTable(Z)V

    .line 336
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/UintMap;->insertNewKey(I)I

    move-result v3

    return v3
.end method

.method private findIndex(I)I
    .locals 9
    .param p1, "key"    # I

    .line 192
    iget-object v0, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 193
    .local v0, "keys":[I
    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 194
    const v2, -0x61c88647

    mul-int/2addr v2, p1

    .line 195
    .local v2, "fraction":I
    iget v3, p0, Lorg/mozilla/javascript/UintMap;->power:I

    rsub-int/lit8 v3, v3, 0x20

    ushr-int v3, v2, v3

    .line 196
    .local v3, "index":I
    aget v4, v0, v3

    .line 197
    .local v4, "entry":I
    if-ne v4, p1, :cond_0

    .line 198
    return v3

    .line 200
    :cond_0
    if-eq v4, v1, :cond_3

    .line 202
    iget v5, p0, Lorg/mozilla/javascript/UintMap;->power:I

    const/4 v6, 0x1

    shl-int v5, v6, v5

    sub-int/2addr v5, v6

    .line 203
    .local v5, "mask":I
    iget v6, p0, Lorg/mozilla/javascript/UintMap;->power:I

    invoke-static {v2, v5, v6}, Lorg/mozilla/javascript/UintMap;->tableLookupStep(III)I

    move-result v6

    .line 204
    .local v6, "step":I
    const/4 v7, 0x0

    .line 210
    .local v7, "n":I
    :cond_1
    add-int v8, v3, v6

    and-int v3, v8, v5

    .line 211
    aget v4, v0, v3

    .line 212
    if-ne v4, p1, :cond_2

    .line 213
    return v3

    .line 215
    :cond_2
    if-ne v4, v1, :cond_1

    .line 218
    .end local v2    # "fraction":I
    .end local v3    # "index":I
    .end local v4    # "entry":I
    .end local v5    # "mask":I
    .end local v6    # "step":I
    .end local v7    # "n":I
    :cond_3
    return v1
.end method

.method private insertNewKey(I)I
    .locals 9
    .param p1, "key"    # I

    .line 226
    iget-object v0, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 227
    .local v0, "keys":[I
    const v1, -0x61c88647

    mul-int/2addr v1, p1

    .line 228
    .local v1, "fraction":I
    iget v2, p0, Lorg/mozilla/javascript/UintMap;->power:I

    rsub-int/lit8 v2, v2, 0x20

    ushr-int v2, v1, v2

    .line 229
    .local v2, "index":I
    aget v3, v0, v2

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-eq v3, v5, :cond_1

    .line 230
    iget v3, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int v3, v4, v3

    sub-int/2addr v3, v4

    .line 231
    .local v3, "mask":I
    iget v6, p0, Lorg/mozilla/javascript/UintMap;->power:I

    invoke-static {v1, v3, v6}, Lorg/mozilla/javascript/UintMap;->tableLookupStep(III)I

    move-result v6

    .line 232
    .local v6, "step":I
    move v7, v2

    .line 235
    .local v7, "firstIndex":I
    :cond_0
    add-int v8, v2, v6

    and-int v2, v8, v3

    .line 237
    aget v8, v0, v2

    if-ne v8, v5, :cond_0

    .line 239
    .end local v3    # "mask":I
    .end local v6    # "step":I
    .end local v7    # "firstIndex":I
    :cond_1
    aput p1, v0, v2

    .line 240
    iget v3, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    .line 241
    iget v3, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 242
    return v2
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 10
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 372
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 374
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 375
    .local v0, "writtenKeyCount":I
    if-eqz v0, :cond_5

    .line 376
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 377
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readBoolean()Z

    move-result v1

    .line 378
    .local v1, "hasIntValues":Z
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readBoolean()Z

    move-result v2

    .line 380
    .local v2, "hasObjectValues":Z
    iget v3, p0, Lorg/mozilla/javascript/UintMap;->power:I

    const/4 v4, 0x1

    shl-int v3, v4, v3

    .line 381
    .local v3, "N":I
    if-eqz v1, :cond_0

    .line 382
    mul-int/lit8 v4, v3, 0x2

    new-array v4, v4, [I

    iput-object v4, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 383
    iput v3, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    goto :goto_0

    .line 385
    :cond_0
    new-array v4, v3, [I

    iput-object v4, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 387
    :goto_0
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-eq v4, v3, :cond_1

    .line 388
    iget-object v5, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    const/4 v6, -0x1

    aput v6, v5, v4

    .line 387
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 390
    .end local v4    # "i":I
    :cond_1
    if-eqz v2, :cond_2

    .line 391
    new-array v4, v3, [Ljava/lang/Object;

    iput-object v4, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    .line 393
    :cond_2
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_2
    if-eq v4, v0, :cond_5

    .line 394
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v5

    .line 395
    .local v5, "key":I
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/UintMap;->insertNewKey(I)I

    move-result v6

    .line 396
    .local v6, "index":I
    if-eqz v1, :cond_3

    .line 397
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v7

    .line 398
    .local v7, "ivalue":I
    iget-object v8, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v9, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v9, v6

    aput v7, v8, v9

    .line 400
    .end local v7    # "ivalue":I
    :cond_3
    if-eqz v2, :cond_4

    .line 401
    iget-object v7, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v8

    aput-object v8, v7, v6

    .line 393
    .end local v5    # "key":I
    .end local v6    # "index":I
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 405
    .end local v1    # "hasIntValues":Z
    .end local v2    # "hasObjectValues":Z
    .end local v3    # "N":I
    .end local v4    # "i":I
    :cond_5
    return-void
.end method

.method private rehashTable(Z)V
    .locals 13
    .param p1, "ensureIntSpace"    # Z

    .line 246
    iget-object v0, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 248
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    mul-int/lit8 v0, v0, 0x2

    iget v2, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    if-lt v0, v2, :cond_0

    .line 250
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->power:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/UintMap;->power:I

    .line 253
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int v0, v1, v0

    .line 254
    .local v0, "N":I
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 255
    .local v1, "old":[I
    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    .line 256
    .local v2, "oldShift":I
    if-nez v2, :cond_1

    if-nez p1, :cond_1

    .line 257
    new-array v3, v0, [I

    iput-object v3, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    goto :goto_0

    .line 259
    :cond_1
    iput v0, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    .line 260
    mul-int/lit8 v3, v0, 0x2

    new-array v3, v3, [I

    iput-object v3, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 262
    :goto_0
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    const/4 v4, -0x1

    if-eq v3, v0, :cond_2

    .line 263
    iget-object v5, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    aput v4, v5, v3

    .line 262
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 266
    .end local v3    # "i":I
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    .line 267
    .local v3, "oldValues":[Ljava/lang/Object;
    if-eqz v3, :cond_3

    .line 268
    new-array v5, v0, [Ljava/lang/Object;

    iput-object v5, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    .line 271
    :cond_3
    iget v5, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 272
    .local v5, "oldCount":I
    const/4 v6, 0x0

    iput v6, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    .line 273
    if-eqz v5, :cond_7

    .line 274
    iput v6, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 275
    const/4 v6, 0x0

    .local v6, "i":I
    move v7, v5

    .local v7, "remaining":I
    :goto_2
    if-eqz v7, :cond_7

    .line 276
    aget v8, v1, v6

    .line 277
    .local v8, "key":I
    if-eq v8, v4, :cond_6

    const/4 v9, -0x2

    if-eq v8, v9, :cond_6

    .line 278
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/UintMap;->insertNewKey(I)I

    move-result v9

    .line 279
    .local v9, "index":I
    if-eqz v3, :cond_4

    .line 280
    iget-object v10, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    aget-object v11, v3, v6

    aput-object v11, v10, v9

    .line 282
    :cond_4
    if-eqz v2, :cond_5

    .line 283
    iget-object v10, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v11, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v11, v9

    add-int v12, v2, v6

    aget v12, v1, v12

    aput v12, v10, v11

    .line 285
    :cond_5
    add-int/lit8 v7, v7, -0x1

    .line 275
    .end local v8    # "key":I
    .end local v9    # "index":I
    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 289
    .end local v6    # "i":I
    .end local v7    # "remaining":I
    :cond_7
    return-void
.end method

.method private static tableLookupStep(III)I
    .locals 2
    .param p0, "fraction"    # I
    .param p1, "mask"    # I
    .param p2, "power"    # I

    .line 184
    mul-int/lit8 v0, p2, 0x2

    rsub-int/lit8 v0, v0, 0x20

    .line 185
    .local v0, "shift":I
    if-ltz v0, :cond_0

    .line 186
    ushr-int v1, p0, v0

    and-int/2addr v1, p1

    or-int/lit8 v1, v1, 0x1

    return v1

    .line 188
    :cond_0
    neg-int v1, v0

    ushr-int v1, p1, v1

    and-int/2addr v1, p0

    or-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 7
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 348
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 349
    .local v0, "count":I
    if-eqz v0, :cond_4

    .line 350
    iget v1, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 351
    .local v1, "hasIntValues":Z
    :goto_0
    iget-object v4, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    if-eqz v4, :cond_1

    move v2, v3

    .line 352
    .local v2, "hasObjectValues":Z
    :cond_1
    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeBoolean(Z)V

    .line 353
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeBoolean(Z)V

    .line 355
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-eqz v0, :cond_4

    .line 356
    iget-object v4, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    aget v4, v4, v3

    .line 357
    .local v4, "key":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    const/4 v5, -0x2

    if-eq v4, v5, :cond_3

    .line 358
    add-int/lit8 v0, v0, -0x1

    .line 359
    invoke-virtual {p1, v4}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 360
    if-eqz v1, :cond_2

    .line 361
    iget-object v5, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v6, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v6, v3

    aget v5, v5, v6

    invoke-virtual {p1, v5}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 363
    :cond_2
    if-eqz v2, :cond_3

    .line 364
    iget-object v5, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    aget-object v5, v5, v3

    invoke-virtual {p1, v5}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 355
    .end local v4    # "key":I
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 369
    .end local v1    # "hasIntValues":Z
    .end local v2    # "hasObjectValues":Z
    .end local v3    # "i":I
    :cond_4
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 4

    .line 153
    const/4 v0, 0x1

    iget v1, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int/2addr v0, v1

    .line 154
    .local v0, "N":I
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    if-eqz v1, :cond_1

    .line 155
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 156
    iget-object v2, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    const/4 v3, -0x1

    aput v3, v2, v1

    .line 155
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 158
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 159
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    if-eq v1, v0, :cond_1

    .line 160
    iget-object v2, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v3, v2, v1

    .line 159
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 164
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    .line 165
    iput v1, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 166
    iput v1, p0, Lorg/mozilla/javascript/UintMap;->occupiedCount:I

    .line 167
    return-void
.end method

.method public getExistingInt(I)I
    .locals 3
    .param p1, "key"    # I

    .line 95
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 96
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/UintMap;->findIndex(I)I

    move-result v0

    .line 97
    .local v0, "index":I
    const/4 v1, 0x0

    if-ltz v0, :cond_2

    .line 98
    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    if-eqz v2, :cond_1

    .line 99
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v2, v0

    aget v1, v1, v2

    return v1

    .line 101
    :cond_1
    return v1

    .line 104
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 105
    return v1
.end method

.method public getInt(II)I
    .locals 3
    .param p1, "key"    # I
    .param p2, "defaultValue"    # I

    .line 77
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 78
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/UintMap;->findIndex(I)I

    move-result v0

    .line 79
    .local v0, "index":I
    if-ltz v0, :cond_2

    .line 80
    iget v1, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    if-eqz v1, :cond_1

    .line 81
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v2, v0

    aget v1, v1, v2

    return v1

    .line 83
    :cond_1
    const/4 v1, 0x0

    return v1

    .line 85
    :cond_2
    return p2
.end method

.method public getKeys()[I
    .locals 6

    .line 171
    iget-object v0, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 172
    .local v0, "keys":[I
    iget v1, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 173
    .local v1, "n":I
    new-array v2, v1, [I

    .line 174
    .local v2, "result":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eqz v1, :cond_1

    .line 175
    aget v4, v0, v3

    .line 176
    .local v4, "entry":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    const/4 v5, -0x2

    if-eq v4, v5, :cond_0

    .line 177
    add-int/lit8 v1, v1, -0x1

    aput v4, v2, v1

    .line 174
    .end local v4    # "entry":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 180
    .end local v3    # "i":I
    :cond_1
    return-object v2
.end method

.method public getObject(I)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # I

    .line 61
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 62
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 63
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/UintMap;->findIndex(I)I

    move-result v0

    .line 64
    .local v0, "index":I
    if-ltz v0, :cond_1

    .line 65
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    aget-object v1, v1, v0

    return-object v1

    .line 68
    .end local v0    # "index":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public has(I)Z
    .locals 1
    .param p1, "key"    # I

    .line 51
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 52
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/UintMap;->findIndex(I)I

    move-result v0

    if-ltz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 43
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public put(II)V
    .locals 5
    .param p1, "key"    # I
    .param p2, "value"    # I

    .line 120
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 121
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/UintMap;->ensureIndex(IZ)I

    move-result v1

    .line 122
    .local v1, "index":I
    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    if-nez v2, :cond_2

    .line 123
    iget v2, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int/2addr v0, v2

    .line 125
    .local v0, "N":I
    iget-object v2, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    array-length v2, v2

    mul-int/lit8 v3, v0, 0x2

    if-eq v2, v3, :cond_1

    .line 126
    mul-int/lit8 v2, v0, 0x2

    new-array v2, v2, [I

    .line 127
    .local v2, "tmp":[I
    iget-object v3, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 128
    iput-object v2, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    .line 130
    .end local v2    # "tmp":[I
    :cond_1
    iput v0, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    .line 132
    .end local v0    # "N":I
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v2, v1

    aput p2, v0, v2

    .line 133
    return-void
.end method

.method public put(ILjava/lang/Object;)V
    .locals 3
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 110
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 111
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/UintMap;->ensureIndex(IZ)I

    move-result v0

    .line 112
    .local v0, "index":I
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    if-nez v1, :cond_1

    .line 113
    const/4 v1, 0x1

    iget v2, p0, Lorg/mozilla/javascript/UintMap;->power:I

    shl-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    .line 115
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    aput-object p2, v1, v0

    .line 116
    return-void
.end method

.method public remove(I)V
    .locals 4
    .param p1, "key"    # I

    .line 136
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 137
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/UintMap;->findIndex(I)I

    move-result v0

    .line 138
    .local v0, "index":I
    if-ltz v0, :cond_2

    .line 139
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    const/4 v2, -0x2

    aput v2, v1, v0

    .line 140
    iget v1, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    .line 143
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 144
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->values:[Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    .line 146
    :cond_1
    iget v1, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    if-eqz v1, :cond_2

    .line 147
    iget-object v1, p0, Lorg/mozilla/javascript/UintMap;->keys:[I

    iget v2, p0, Lorg/mozilla/javascript/UintMap;->ivaluesShift:I

    add-int/2addr v2, v0

    const/4 v3, 0x0

    aput v3, v1, v2

    .line 150
    :cond_2
    return-void
.end method

.method public size()I
    .locals 1

    .line 47
    iget v0, p0, Lorg/mozilla/javascript/UintMap;->keyCount:I

    return v0
.end method
