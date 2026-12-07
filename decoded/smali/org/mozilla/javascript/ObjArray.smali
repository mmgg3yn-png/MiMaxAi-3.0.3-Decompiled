.class public Lorg/mozilla/javascript/ObjArray;
.super Ljava/lang/Object;
.source "ObjArray.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final FIELDS_STORE_SIZE:I = 0x5

.field private static final serialVersionUID:J = 0x39f02f75d6f74578L


# instance fields
.field private transient data:[Ljava/lang/Object;

.field private transient f0:Ljava/lang/Object;

.field private transient f1:Ljava/lang/Object;

.field private transient f2:Ljava/lang/Object;

.field private transient f3:Ljava/lang/Object;

.field private transient f4:Ljava/lang/Object;

.field private sealed:Z

.field private size:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private ensureCapacity(I)V
    .locals 6
    .param p1, "minimalCapacity"    # I

    .line 337
    add-int/lit8 v0, p1, -0x5

    .line 338
    .local v0, "required":I
    if-lez v0, :cond_6

    .line 339
    iget-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    if-nez v1, :cond_1

    .line 340
    const/16 v1, 0xa

    .line 341
    .local v1, "alloc":I
    if-ge v1, v0, :cond_0

    .line 342
    move v1, v0

    .line 344
    :cond_0
    new-array v2, v1, [Ljava/lang/Object;

    iput-object v2, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    .line 345
    .end local v1    # "alloc":I
    goto :goto_1

    .line 346
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    array-length v1, v1

    .line 347
    .restart local v1    # "alloc":I
    if-ge v1, v0, :cond_5

    .line 348
    const/4 v2, 0x5

    if-gt v1, v2, :cond_2

    .line 349
    const/16 v1, 0xa

    goto :goto_0

    .line 351
    :cond_2
    mul-int/lit8 v1, v1, 0x2

    .line 353
    :goto_0
    if-ge v1, v0, :cond_3

    .line 354
    move v1, v0

    .line 356
    :cond_3
    new-array v3, v1, [Ljava/lang/Object;

    .line 357
    .local v3, "tmp":[Ljava/lang/Object;
    iget v4, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    if-le v4, v2, :cond_4

    .line 358
    iget-object v4, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    iget v5, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    sub-int/2addr v5, v2

    const/4 v2, 0x0

    invoke-static {v4, v2, v3, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 360
    :cond_4
    iput-object v3, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    .line 363
    .end local v1    # "alloc":I
    .end local v3    # "tmp":[Ljava/lang/Object;
    :cond_5
    :goto_1
    return-void

    .line 338
    :cond_6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1
.end method

.method private getImpl(I)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I

    .line 67
    packed-switch p1, :pswitch_data_0

    .line 79
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v1, p1, -0x5

    aget-object v0, v0, v1

    return-object v0

    .line 77
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    return-object v0

    .line 75
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    return-object v0

    .line 73
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    return-object v0

    .line 71
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    return-object v0

    .line 69
    :pswitch_4
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static onEmptyStackTopRead()Ljava/lang/RuntimeException;
    .locals 2

    .line 372
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Empty stack"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static onInvalidIndex(II)Ljava/lang/RuntimeException;
    .locals 2
    .param p0, "index"    # I
    .param p1, "upperBound"    # I

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2209 [0, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 368
    .local v0, "msg":Ljava/lang/String;
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static onSeledMutation()Ljava/lang/RuntimeException;
    .locals 2

    .line 376
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Attempt to modify sealed array"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 3
    .param p1, "is"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 389
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 390
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 391
    .local v0, "N":I
    const/4 v1, 0x5

    if-le v0, v1, :cond_0

    .line 392
    add-int/lit8 v1, v0, -0x5

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    .line 394
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_1

    .line 395
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    .line 396
    .local v2, "obj":Ljava/lang/Object;
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/ObjArray;->setImpl(ILjava/lang/Object;)V

    .line 394
    .end local v2    # "obj":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 398
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private setImpl(ILjava/lang/Object;)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 83
    packed-switch p1, :pswitch_data_0

    .line 100
    iget-object v0, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v1, p1, -0x5

    aput-object p2, v0, v1

    goto :goto_0

    .line 97
    :pswitch_0
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 98
    goto :goto_0

    .line 94
    :pswitch_1
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 95
    goto :goto_0

    .line 91
    :pswitch_2
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 92
    goto :goto_0

    .line 88
    :pswitch_3
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 89
    goto :goto_0

    .line 85
    :pswitch_4
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 86
    nop

    .line 102
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 3
    .param p1, "os"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 380
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 381
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 382
    .local v0, "N":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 383
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/ObjArray;->getImpl(I)Ljava/lang/Object;

    move-result-object v2

    .line 384
    .local v2, "obj":Ljava/lang/Object;
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 382
    .end local v2    # "obj":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 386
    .end local v1    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public final add(ILjava/lang/Object;)V
    .locals 6
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 183
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 184
    .local v0, "N":I
    if-ltz p1, :cond_7

    if-gt p1, v0, :cond_7

    .line 185
    iget-boolean v1, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v1, :cond_6

    .line 187
    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 189
    :pswitch_0
    if-nez v0, :cond_0

    .line 190
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 191
    goto :goto_1

    .line 193
    :cond_0
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 194
    .local v2, "tmp":Ljava/lang/Object;
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 195
    move-object p2, v2

    .line 197
    .end local v2    # "tmp":Ljava/lang/Object;
    :pswitch_1
    if-ne v0, v1, :cond_1

    .line 198
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 199
    goto :goto_1

    .line 201
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 202
    .restart local v2    # "tmp":Ljava/lang/Object;
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 203
    move-object p2, v2

    .line 205
    .end local v2    # "tmp":Ljava/lang/Object;
    :pswitch_2
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 206
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 207
    goto :goto_1

    .line 209
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 210
    .restart local v2    # "tmp":Ljava/lang/Object;
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 211
    move-object p2, v2

    .line 213
    .end local v2    # "tmp":Ljava/lang/Object;
    :pswitch_3
    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    .line 214
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 215
    goto :goto_1

    .line 217
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 218
    .restart local v2    # "tmp":Ljava/lang/Object;
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 219
    move-object p2, v2

    .line 221
    .end local v2    # "tmp":Ljava/lang/Object;
    :pswitch_4
    const/4 v2, 0x4

    if-ne v0, v2, :cond_4

    .line 222
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 223
    goto :goto_1

    .line 225
    :cond_4
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 226
    .restart local v2    # "tmp":Ljava/lang/Object;
    iput-object p2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 227
    move-object p2, v2

    .line 229
    const/4 p1, 0x5

    .line 231
    .end local v2    # "tmp":Ljava/lang/Object;
    :goto_0
    add-int/lit8 v2, v0, 0x1

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/ObjArray;->ensureCapacity(I)V

    .line 232
    if-eq p1, v0, :cond_5

    .line 233
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v3, p1, -0x5

    iget-object v4, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v5, p1, -0x5

    add-int/2addr v5, v1

    sub-int v1, v0, p1

    invoke-static {v2, v3, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 240
    :cond_5
    iget-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v2, p1, -0x5

    aput-object p2, v1, v2

    .line 242
    :goto_1
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 243
    return-void

    .line 185
    :cond_6
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 184
    :cond_7
    add-int/lit8 v1, v0, 0x1

    invoke-static {p1, v1}, Lorg/mozilla/javascript/ObjArray;->onInvalidIndex(II)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public final add(Ljava/lang/Object;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/Object;

    .line 173
    iget-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v0, :cond_1

    .line 174
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 175
    .local v0, "N":I
    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    .line 176
    add-int/lit8 v1, v0, 0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/ObjArray;->ensureCapacity(I)V

    .line 178
    :cond_0
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 179
    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ObjArray;->setImpl(ILjava/lang/Object;)V

    .line 180
    return-void

    .line 173
    .end local v0    # "N":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public final clear()V
    .locals 3

    .line 298
    iget-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v0, :cond_1

    .line 299
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 300
    .local v0, "N":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 301
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/ObjArray;->setImpl(ILjava/lang/Object;)V

    .line 300
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 303
    .end local v1    # "i":I
    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 304
    return-void

    .line 298
    .end local v0    # "N":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I

    .line 56
    if-ltz p1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    if-ge p1, v0, :cond_0

    .line 57
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjArray;->getImpl(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 56
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ObjArray;->onInvalidIndex(II)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .line 105
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 106
    .local v0, "N":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_2

    .line 107
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/ObjArray;->getImpl(I)Ljava/lang/Object;

    move-result-object v2

    .line 108
    .local v2, "current":Ljava/lang/Object;
    if-eq v2, p1, :cond_1

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 106
    .end local v2    # "current":Ljava/lang/Object;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 109
    .restart local v2    # "current":Ljava/lang/Object;
    :cond_1
    :goto_1
    return v1

    .line 112
    .end local v1    # "i":I
    .end local v2    # "current":Ljava/lang/Object;
    :cond_2
    const/4 v1, -0x1

    return v1
.end method

.method public final isEmpty()Z
    .locals 1

    .line 32
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isSealed()Z
    .locals 1

    .line 24
    iget-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    return v0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 3
    .param p1, "obj"    # Ljava/lang/Object;

    .line 116
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .local v0, "i":I
    :goto_0
    if-eqz v0, :cond_2

    .line 117
    add-int/lit8 v0, v0, -0x1

    .line 118
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/ObjArray;->getImpl(I)Ljava/lang/Object;

    move-result-object v1

    .line 119
    .local v1, "current":Ljava/lang/Object;
    if-eq v1, p1, :cond_1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 122
    .end local v1    # "current":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 120
    .restart local v1    # "current":Ljava/lang/Object;
    :cond_1
    :goto_1
    return v0

    .line 123
    .end local v0    # "i":I
    .end local v1    # "current":Ljava/lang/Object;
    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method public final peek()Ljava/lang/Object;
    .locals 2

    .line 127
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 128
    .local v0, "N":I
    if-eqz v0, :cond_0

    .line 129
    add-int/lit8 v1, v0, -0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/ObjArray;->getImpl(I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 128
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onEmptyStackTopRead()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public final pop()Ljava/lang/Object;
    .locals 5

    .line 133
    iget-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v0, :cond_0

    .line 134
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 135
    .local v0, "N":I
    add-int/lit8 v0, v0, -0x1

    .line 137
    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 161
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v3, v0, -0x5

    aget-object v2, v2, v3

    .line 162
    .local v2, "top":Ljava/lang/Object;
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v4, v0, -0x5

    aput-object v1, v3, v4

    goto :goto_0

    .line 157
    .end local v2    # "top":Ljava/lang/Object;
    :pswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 158
    .restart local v2    # "top":Ljava/lang/Object;
    iput-object v1, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 159
    goto :goto_0

    .line 153
    .end local v2    # "top":Ljava/lang/Object;
    :pswitch_1
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 154
    .restart local v2    # "top":Ljava/lang/Object;
    iput-object v1, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 155
    goto :goto_0

    .line 149
    .end local v2    # "top":Ljava/lang/Object;
    :pswitch_2
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 150
    .restart local v2    # "top":Ljava/lang/Object;
    iput-object v1, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 151
    goto :goto_0

    .line 145
    .end local v2    # "top":Ljava/lang/Object;
    :pswitch_3
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 146
    .restart local v2    # "top":Ljava/lang/Object;
    iput-object v1, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 147
    goto :goto_0

    .line 141
    .end local v2    # "top":Ljava/lang/Object;
    :pswitch_4
    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 142
    .restart local v2    # "top":Ljava/lang/Object;
    iput-object v1, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 143
    goto :goto_0

    .line 139
    .end local v2    # "top":Ljava/lang/Object;
    :pswitch_5
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onEmptyStackTopRead()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 164
    .restart local v2    # "top":Ljava/lang/Object;
    :goto_0
    iput v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 165
    return-object v2

    .line 133
    .end local v0    # "N":I
    .end local v2    # "top":Ljava/lang/Object;
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final push(Ljava/lang/Object;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/Object;

    .line 169
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 170
    return-void
.end method

.method public final remove(I)V
    .locals 7
    .param p1, "index"    # I

    .line 246
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 247
    .local v0, "N":I
    if-ltz p1, :cond_7

    if-ge p1, v0, :cond_7

    .line 248
    iget-boolean v1, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v1, :cond_6

    .line 249
    add-int/lit8 v0, v0, -0x1

    .line 250
    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 252
    :pswitch_0
    if-nez v0, :cond_0

    .line 253
    iput-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 254
    goto :goto_1

    .line 256
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    iput-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    .line 258
    :pswitch_1
    if-ne v0, v1, :cond_1

    .line 259
    iput-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 260
    goto :goto_1

    .line 262
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    iput-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    .line 264
    :pswitch_2
    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    .line 265
    iput-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 266
    goto :goto_1

    .line 268
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    iput-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    .line 270
    :pswitch_3
    const/4 v3, 0x3

    if-ne v0, v3, :cond_3

    .line 271
    iput-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 272
    goto :goto_1

    .line 274
    :cond_3
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    iput-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    .line 276
    :pswitch_4
    const/4 v3, 0x4

    if-ne v0, v3, :cond_4

    .line 277
    iput-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 278
    goto :goto_1

    .line 280
    :cond_4
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    iput-object v3, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    .line 282
    const/4 p1, 0x5

    .line 284
    :goto_0
    if-eq p1, v0, :cond_5

    .line 285
    iget-object v3, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v4, p1, -0x5

    add-int/2addr v4, v1

    iget-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v5, p1, -0x5

    sub-int v6, v0, p1

    invoke-static {v3, v4, v1, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 292
    :cond_5
    iget-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v3, v0, -0x5

    aput-object v2, v1, v3

    .line 294
    :goto_1
    iput v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 295
    return-void

    .line 248
    :cond_6
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 247
    :cond_7
    invoke-static {p1, v0}, Lorg/mozilla/javascript/ObjArray;->onInvalidIndex(II)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public final seal()V
    .locals 1

    .line 28
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    .line 29
    return-void
.end method

.method public final set(ILjava/lang/Object;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 61
    if-ltz p1, :cond_1

    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    if-ge p1, v0, :cond_1

    .line 62
    iget-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v0, :cond_0

    .line 63
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ObjArray;->setImpl(ILjava/lang/Object;)V

    .line 64
    return-void

    .line 62
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 61
    :cond_1
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ObjArray;->onInvalidIndex(II)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public final setSize(I)V
    .locals 3
    .param p1, "newSize"    # I

    .line 40
    if-ltz p1, :cond_4

    .line 41
    iget-boolean v0, p0, Lorg/mozilla/javascript/ObjArray;->sealed:Z

    if-nez v0, :cond_3

    .line 42
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 43
    .local v0, "N":I
    if-ge p1, v0, :cond_1

    .line 44
    move v1, p1

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 45
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/ObjArray;->setImpl(ILjava/lang/Object;)V

    .line 44
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .end local v1    # "i":I
    :cond_0
    goto :goto_1

    .line 47
    :cond_1
    if-le p1, v0, :cond_2

    .line 48
    const/4 v1, 0x5

    if-le p1, v1, :cond_2

    .line 49
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ObjArray;->ensureCapacity(I)V

    .line 52
    :cond_2
    :goto_1
    iput p1, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 53
    return-void

    .line 41
    .end local v0    # "N":I
    :cond_3
    invoke-static {}, Lorg/mozilla/javascript/ObjArray;->onSeledMutation()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 40
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public final size()I
    .locals 1

    .line 36
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    return v0
.end method

.method public final toArray([Ljava/lang/Object;)V
    .locals 1
    .param p1, "array"    # [Ljava/lang/Object;

    .line 313
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/ObjArray;->toArray([Ljava/lang/Object;I)V

    .line 314
    return-void
.end method

.method public final toArray([Ljava/lang/Object;I)V
    .locals 5
    .param p1, "array"    # [Ljava/lang/Object;
    .param p2, "offset"    # I

    .line 317
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    .line 318
    .local v0, "N":I
    packed-switch v0, :pswitch_data_0

    .line 320
    iget-object v1, p0, Lorg/mozilla/javascript/ObjArray;->data:[Ljava/lang/Object;

    add-int/lit8 v2, p2, 0x5

    add-int/lit8 v3, v0, -0x5

    const/4 v4, 0x0

    invoke-static {v1, v4, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 322
    :pswitch_0
    add-int/lit8 v1, p2, 0x4

    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f4:Ljava/lang/Object;

    aput-object v2, p1, v1

    .line 324
    :pswitch_1
    add-int/lit8 v1, p2, 0x3

    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f3:Ljava/lang/Object;

    aput-object v2, p1, v1

    .line 326
    :pswitch_2
    add-int/lit8 v1, p2, 0x2

    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f2:Ljava/lang/Object;

    aput-object v2, p1, v1

    .line 328
    :pswitch_3
    add-int/lit8 v1, p2, 0x1

    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f1:Ljava/lang/Object;

    aput-object v2, p1, v1

    .line 330
    :pswitch_4
    add-int/lit8 v1, p2, 0x0

    iget-object v2, p0, Lorg/mozilla/javascript/ObjArray;->f0:Ljava/lang/Object;

    aput-object v2, p1, v1

    .line 334
    :pswitch_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 2

    .line 307
    iget v0, p0, Lorg/mozilla/javascript/ObjArray;->size:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 308
    .local v0, "array":[Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/ObjArray;->toArray([Ljava/lang/Object;I)V

    .line 309
    return-object v0
.end method
