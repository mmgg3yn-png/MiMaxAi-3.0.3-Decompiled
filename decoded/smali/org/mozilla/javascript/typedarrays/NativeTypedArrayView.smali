.class public abstract Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
.super Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;
.source "NativeTypedArrayView.java"

# interfaces
.implements Ljava/util/List;
.implements Ljava/util/RandomAccess;
.implements Lorg/mozilla/javascript/ExternalArrayData;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;",
        "Ljava/util/List<",
        "TT;>;",
        "Ljava/util/RandomAccess;",
        "Lorg/mozilla/javascript/ExternalArrayData;"
    }
.end annotation


# static fields
.field private static final Id_BYTES_PER_ELEMENT:I = 0x5

.field private static final Id_at:I = 0x6

.field private static final Id_constructor:I = 0x1

.field private static final Id_get:I = 0x3

.field private static final Id_length:I = 0x4

.field private static final Id_set:I = 0x4

.field private static final Id_subarray:I = 0x5

.field private static final Id_toString:I = 0x2

.field private static final MAX_INSTANCE_ID:I = 0x5

.field protected static final MAX_PROTOTYPE_ID:I = 0x7

.field private static final SymbolId_iterator:I = 0x7

.field private static final serialVersionUID:J = -0x44e04f1c7de6ed8aL


# instance fields
.field protected final length:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 41
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-direct {p0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>()V

    .line 42
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 43
    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;III)V
    .locals 0
    .param p1, "ab"    # Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .param p2, "off"    # I
    .param p3, "len"    # I
    .param p4, "byteLen"    # I

    .line 46
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-direct {p0, p1, p2, p4}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    .line 47
    iput p3, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 48
    return-void
.end method

.method private js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 322
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const-wide/16 v0, 0x0

    .line 323
    .local v0, "relativeIndex":J
    array-length v2, p4

    const/4 v3, 0x1

    if-lt v2, v3, :cond_0

    .line 324
    const/4 v2, 0x0

    aget-object v2, p4, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v2

    double-to-long v0, v2

    .line 327
    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    move-wide v4, v0

    goto :goto_0

    :cond_1
    iget v4, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v4, v4

    add-long/2addr v4, v0

    .line 329
    .local v4, "k":J
    :goto_0
    cmp-long v2, v4, v2

    if-ltz v2, :cond_3

    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v2, v2

    cmp-long v2, v4, v2

    if-ltz v2, :cond_2

    goto :goto_1

    .line 333
    :cond_2
    long-to-int v2, v4

    invoke-static {p3, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 330
    :cond_3
    :goto_1
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v2
.end method

.method private js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "TT;>;"
        }
    .end annotation

    .line 171
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    invoke-static {p3, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 172
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-direct {v1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>()V

    invoke-virtual {p0, v1, v0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0

    .line 175
    :cond_0
    aget-object v1, p3, v0

    .line 176
    .local v1, "arg0":Ljava/lang/Object;
    if-nez v1, :cond_1

    .line 177
    new-instance v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-direct {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>()V

    invoke-virtual {p0, v2, v0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0

    .line 180
    :cond_1
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_13

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_2

    goto/16 :goto_6

    .line 187
    :cond_2
    instance-of v2, v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    if-eqz v2, :cond_4

    .line 190
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    .line 191
    .local v2, "src":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v3, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-direct {p0, p1, p2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 192
    .local v3, "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    iget v4, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-virtual {p0, v3, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 194
    .local v0, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget v5, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v4, v5, :cond_3

    .line 195
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 194
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 197
    .end local v4    # "i":I
    :cond_3
    return-object v0

    .line 200
    .end local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .end local v2    # "src":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .end local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_4
    instance-of v2, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-eqz v2, :cond_b

    .line 202
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 203
    .local v2, "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const/4 v3, 0x1

    invoke-static {p3, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_5

    aget-object v0, p3, v3

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v0

    .line 206
    .local v0, "byteOff":I
    :cond_5
    const/4 v3, 0x2

    invoke-static {p3, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 207
    aget-object v3, p3, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v4

    mul-int/2addr v3, v4

    .local v3, "byteLen":I
    goto :goto_1

    .line 209
    .end local v3    # "byteLen":I
    :cond_6
    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v3

    sub-int/2addr v3, v0

    .line 212
    .restart local v3    # "byteLen":I
    :goto_1
    if-ltz v0, :cond_a

    iget-object v4, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    array-length v4, v4

    if-gt v0, v4, :cond_a

    .line 215
    if-ltz v3, :cond_9

    add-int v4, v0, v3

    iget-object v5, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    array-length v5, v5

    if-gt v4, v5, :cond_9

    .line 218
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v4

    rem-int v4, v0, v4

    if-nez v4, :cond_8

    .line 221
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v4

    rem-int v4, v3, v4

    if-nez v4, :cond_7

    .line 226
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v4

    div-int v4, v3, v4

    invoke-virtual {p0, v2, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v4

    return-object v4

    .line 222
    :cond_7
    const-string v4, "offset and buffer must be a multiple of the byte size"

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 219
    :cond_8
    const-string v4, "offset must be a multiple of the byte size"

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 216
    :cond_9
    const-string v4, "length out of range"

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 213
    :cond_a
    const-string v4, "offset out of range"

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 229
    .end local v0    # "byteOff":I
    .end local v2    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .end local v3    # "byteLen":I
    :cond_b
    instance-of v2, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v2, :cond_10

    .line 231
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    .line 233
    .local v2, "array":Lorg/mozilla/javascript/NativeArray;
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v3

    invoke-direct {p0, p1, p2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 234
    .local v3, "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v4

    invoke-virtual {p0, v3, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 235
    .local v0, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_f

    .line 238
    invoke-virtual {v2, v4, v2}, Lorg/mozilla/javascript/NativeArray;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 239
    .local v5, "value":Ljava/lang/Object;
    sget-object v6, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v5, v6, :cond_e

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v6, :cond_c

    goto :goto_3

    .line 241
    :cond_c
    instance-of v6, v5, Lorg/mozilla/javascript/Wrapper;

    if-eqz v6, :cond_d

    .line 242
    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v6}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 244
    :cond_d
    invoke-virtual {v0, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 240
    :cond_e
    :goto_3
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    invoke-virtual {v0, v4, v6}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 235
    .end local v5    # "value":Ljava/lang/Object;
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 247
    .end local v4    # "i":I
    :cond_f
    return-object v0

    .line 250
    .end local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .end local v2    # "array":Lorg/mozilla/javascript/NativeArray;
    .end local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_10
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->isArrayObject(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 252
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->getArrayElements(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v2

    .line 254
    .local v2, "arrayElements":[Ljava/lang/Object;
    array-length v3, v2

    invoke-direct {p0, p1, p2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 255
    .restart local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    array-length v4, v2

    invoke-virtual {p0, v3, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 256
    .restart local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_5
    array-length v5, v2

    if-ge v4, v5, :cond_11

    .line 257
    aget-object v5, v2, v4

    invoke-virtual {v0, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 256
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 259
    .end local v4    # "i":I
    :cond_11
    return-object v0

    .line 261
    .end local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .end local v2    # "arrayElements":[Ljava/lang/Object;
    .end local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_12
    const-string v0, "Error"

    const-string v2, "invalid argument"

    invoke-static {v0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 182
    :cond_13
    :goto_6
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    .line 183
    .local v2, "length":I
    invoke-direct {p0, p1, p2, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 184
    .local v3, "buffer":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    invoke-virtual {p0, v3, v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0
.end method

.method private js_subarray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Ljava/lang/Object;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "s"    # I
    .param p4, "e"    # I

    .line 305
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    if-gez p3, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 306
    .local v0, "start":I
    :goto_0
    if-gez p4, :cond_1

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 309
    .local v1, "end":I
    :goto_1
    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 310
    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 311
    sub-int v3, v1, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 312
    .local v2, "len":I
    nop

    .line 313
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getByteOffset()I

    move-result v3

    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v4

    mul-int/2addr v4, v0

    add-int/2addr v3, v4

    iget-object v4, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-virtual {v4}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 315
    .local v3, "byteOff":I
    nop

    .line 317
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 318
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 315
    invoke-virtual {p1, p2, v4, v5}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    return-object v4
.end method

.method private makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "length"    # I

    .line 163
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    int-to-double v0, p3

    .line 167
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 164
    const-string v1, "ArrayBuffer"

    invoke-virtual {p1, p2, v1, v0}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 163
    return-object v0
.end method

.method private setRange(Lorg/mozilla/javascript/NativeArray;I)V
    .locals 3
    .param p1, "a"    # Lorg/mozilla/javascript/NativeArray;
    .param p2, "off"    # I

    .line 290
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-gt p2, v0, :cond_2

    .line 293
    invoke-virtual {p1}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    add-int/2addr v0, p2

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-gt v0, v1, :cond_1

    .line 297
    move v0, p2

    .line 298
    .local v0, "pos":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/NativeArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 299
    .local v2, "val":Ljava/lang/Object;
    invoke-virtual {p0, v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 300
    nop

    .end local v2    # "val":Ljava/lang/Object;
    add-int/lit8 v0, v0, 0x1

    .line 301
    goto :goto_0

    .line 302
    :cond_0
    return-void

    .line 294
    .end local v0    # "pos":I
    :cond_1
    const-string v0, "offset + length out of range"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 291
    :cond_2
    const-string v0, "offset out of range"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private setRange(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V
    .locals 4
    .param p2, "off"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "TT;>;I)V"
        }
    .end annotation

    .line 265
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge p2, v0, :cond_5

    .line 269
    iget v0, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v1, p2

    if-gt v0, v1, :cond_4

    .line 273
    iget-object v0, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-ne v0, v1, :cond_2

    .line 275
    iget v0, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 276
    .local v0, "tmp":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 277
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    .line 276
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 279
    .end local v1    # "i":I
    :cond_0
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    iget v2, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_1

    .line 280
    add-int v2, v1, p2

    aget-object v3, v0, v1

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 279
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 282
    .end local v0    # "tmp":[Ljava/lang/Object;
    .end local v1    # "i":I
    :cond_1
    goto :goto_3

    .line 283
    :cond_2
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    iget v1, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v0, v1, :cond_3

    .line 284
    add-int v1, v0, p2

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 283
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 287
    .end local v0    # "i":I
    :cond_3
    :goto_3
    return-void

    .line 270
    :cond_4
    const-string v0, "source array too long"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 266
    :cond_5
    const-string v0, "offset out of range"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static toIndex(D)I
    .locals 3
    .param p0, "num"    # D

    .line 135
    double-to-int v0, p0

    .line 136
    .local v0, "ix":I
    int-to-double v1, v0

    cmpl-double v1, v1, p0

    if-nez v1, :cond_0

    if-ltz v0, :cond_0

    .line 137
    return v0

    .line 139
    :cond_0
    const/4 v1, -0x1

    return v1
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 747
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p2, "aByte":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 741
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "aByte":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    .line 759
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p2, "bytes":Ljava/util/Collection;, "Ljava/util/Collection<+TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    .line 753
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "bytes":Ljava/util/Collection;, "Ljava/util/Collection<+TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method protected checkIndex(I)Z
    .locals 1
    .param p1, "index"    # I

    .line 145
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    if-ltz p1, :cond_1

    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public clear()V
    .locals 1

    .line 765
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method protected abstract construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;",
            "II)",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "TT;>;"
        }
    .end annotation
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 677
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 601
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "objects":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 602
    .local v1, "o":Ljava/lang/Object;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 603
    const/4 v0, 0x0

    return v0

    .line 605
    .end local v1    # "o":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 606
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public delete(I)V
    .locals 0
    .param p1, "index"    # I

    .line 110
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 114
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 115
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-nez v1, :cond_0

    .line 117
    invoke-super {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->delete(Ljava/lang/String;)V

    .line 119
    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 683
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 684
    return v0

    .line 687
    :cond_0
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    .line 688
    .local v1, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    iget v3, v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-eq v2, v3, :cond_1

    .line 689
    return v0

    .line 691
    :cond_1
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v2, v3, :cond_3

    .line 692
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_2

    .line 693
    return v0

    .line 691
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 696
    .end local v2    # "i":I
    :cond_3
    const/4 v0, 0x1

    return v0

    .line 697
    .end local v1    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    :catch_0
    move-exception v1

    .line 698
    .local v1, "cce":Ljava/lang/ClassCastException;
    return v0
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 341
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 342
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 344
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 345
    .local v0, "id":I
    const/16 v1, 0xc8

    const-string v2, "invalid arguments"

    const-string v3, "Error"

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    .line 415
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 413
    :pswitch_0
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->VALUES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p3, p4, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1

    .line 406
    :pswitch_1
    invoke-virtual {p0, p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v4

    .line 407
    .local v4, "atSelf":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-ge v5, v1, :cond_2

    array-length v1, p5

    if-lez v1, :cond_1

    goto :goto_0

    .line 410
    :cond_1
    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 408
    :cond_2
    :goto_0
    invoke-direct {v4, p2, p3, p4, p5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 397
    .end local v4    # "atSelf":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    :pswitch_2
    invoke-virtual {p0, p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v6

    .line 398
    .local v6, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p5, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v7

    if-eqz v7, :cond_3

    aget-object v5, p5, v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v5

    .line 399
    .local v5, "start":I
    :cond_3
    invoke-static {p5, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v7

    if-eqz v7, :cond_4

    aget-object v4, p5, v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v4

    goto :goto_1

    :cond_4
    iget v4, v6, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 400
    .local v4, "end":I
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v7

    if-ge v7, v1, :cond_6

    array-length v1, p5

    if-lez v1, :cond_5

    goto :goto_2

    .line 403
    :cond_5
    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 401
    :cond_6
    :goto_2
    invoke-direct {v6, p2, p3, v5, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_subarray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 372
    .end local v4    # "end":I
    .end local v5    # "start":I
    .end local v6    # "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    :pswitch_3
    array-length v1, p5

    if-lez v1, :cond_c

    .line 373
    invoke-virtual {p0, p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v1

    .line 374
    .local v1, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    aget-object v6, p5, v5

    instance-of v6, v6, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    if-eqz v6, :cond_8

    .line 375
    invoke-static {p5, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_7

    aget-object v2, p5, v4

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    goto :goto_3

    :cond_7
    move v2, v5

    .line 377
    .local v2, "offset":I
    :goto_3
    aget-object v3, p5, v5

    check-cast v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    .line 378
    .local v3, "nativeView":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-direct {v1, v3, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->setRange(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    .line 379
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v4

    .line 381
    .end local v2    # "offset":I
    .end local v3    # "nativeView":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    :cond_8
    aget-object v6, p5, v5

    instance-of v6, v6, Lorg/mozilla/javascript/NativeArray;

    if-eqz v6, :cond_a

    .line 382
    invoke-static {p5, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_9

    aget-object v2, p5, v4

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    goto :goto_4

    :cond_9
    move v2, v5

    .line 383
    .restart local v2    # "offset":I
    :goto_4
    aget-object v3, p5, v5

    check-cast v3, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v1, v3, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->setRange(Lorg/mozilla/javascript/NativeArray;I)V

    .line 384
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v3

    .line 386
    .end local v2    # "offset":I
    :cond_a
    aget-object v6, p5, v5

    instance-of v6, v6, Lorg/mozilla/javascript/Scriptable;

    if-eqz v6, :cond_b

    .line 388
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v2

    .line 390
    :cond_b
    const/4 v6, 0x2

    invoke-static {p5, v6}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 391
    aget-object v2, p5, v5

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    aget-object v3, p5, v4

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 394
    .end local v1    # "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    :cond_c
    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 366
    :pswitch_4
    array-length v1, p5

    if-lez v1, :cond_d

    .line 367
    invoke-virtual {p0, p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v1

    aget-object v2, p5, v5

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 369
    :cond_d
    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 353
    :pswitch_5
    invoke-virtual {p0, p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v1

    .line 354
    .local v1, "realThis":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getArrayLength()I

    move-result v2

    .line 355
    .local v2, "arrayLength":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 356
    .local v3, "builder":Ljava/lang/StringBuilder;
    if-lez v2, :cond_e

    .line 357
    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 359
    :cond_e
    const/4 v4, 0x1

    .local v4, "i":I
    :goto_5
    if-ge v4, v2, :cond_f

    .line 360
    const/16 v5, 0x2c

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 359
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 363
    .end local v4    # "i":I
    :cond_f
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 347
    .end local v1    # "realThis":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .end local v2    # "arrayLength":I
    .end local v3    # "builder":Ljava/lang/StringBuilder;
    :pswitch_6
    if-eqz p4, :cond_11

    invoke-virtual {p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    if-ge v2, v1, :cond_10

    goto :goto_6

    .line 348
    :cond_10
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.only.from.new"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 350
    :cond_11
    :goto_6
    invoke-direct {p0, p2, p3, p5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 3
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 510
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    nop

    .line 512
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v0

    .line 510
    const-string v1, "BYTES_PER_ELEMENT"

    const/4 v2, 0x7

    invoke-virtual {p1, v1, v0, v2}, Lorg/mozilla/javascript/IdFunctionObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 515
    invoke-super {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 516
    return-void
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 552
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "BYTES_PER_ELEMENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_1
    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 560
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 557
    .end local v0    # "id":I
    :pswitch_0
    const/4 v0, 0x5

    .line 558
    .restart local v0    # "id":I
    goto :goto_2

    .line 554
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x4

    .line 555
    .restart local v0    # "id":I
    nop

    .line 563
    :goto_2
    if-nez v0, :cond_1

    .line 564
    invoke-super {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 566
    :cond_1
    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 567
    const/4 v1, 0x7

    invoke-static {v1, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->instanceIdInfo(II)I

    move-result v1

    return v1

    .line 569
    :cond_2
    invoke-static {v1, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->instanceIdInfo(II)I

    move-result v1

    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41f1c51a -> :sswitch_1
        -0xae3b85a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 469
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "set"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v0, "get"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "at"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string v0, "subarray"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 489
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 486
    .end local v0    # "id":I
    :pswitch_0
    const/4 v0, 0x6

    .line 487
    .restart local v0    # "id":I
    goto :goto_2

    .line 483
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x5

    .line 484
    .restart local v0    # "id":I
    goto :goto_2

    .line 480
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x4

    .line 481
    .restart local v0    # "id":I
    goto :goto_2

    .line 477
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x3

    .line 478
    .restart local v0    # "id":I
    goto :goto_2

    .line 474
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x2

    .line 475
    .restart local v0    # "id":I
    goto :goto_2

    .line 471
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x1

    .line 472
    .restart local v0    # "id":I
    nop

    .line 492
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7bd863e7 -> :sswitch_5
        -0x69e9ad94 -> :sswitch_4
        -0x5ead2806 -> :sswitch_3
        0xc33 -> :sswitch_2
        0x18f56 -> :sswitch_1
        0x1bc62 -> :sswitch_0
    .end sparse-switch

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

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 460
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 461
    const/4 v0, 0x7

    return v0

    .line 463
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 58
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 63
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 64
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 66
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toIndex(D)I

    move-result v1

    .line 67
    .local v1, "ix":I
    if-ltz v1, :cond_0

    .line 68
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 71
    .end local v1    # "ix":I
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getArrayElement(I)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I

    .line 583
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getArrayLength()I
    .locals 1

    .line 593
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    return v0
.end method

.method public abstract getBytesPerElement()I
.end method

.method public getIds()[Ljava/lang/Object;
    .locals 3

    .line 123
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 124
    .local v0, "ret":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 125
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 124
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 127
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 527
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    packed-switch p1, :pswitch_data_0

    .line 533
    invoke-super {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 531
    :pswitch_0
    const-string v0, "BYTES_PER_ELEMENT"

    return-object v0

    .line 529
    :pswitch_1
    const-string v0, "length"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 1
    .param p1, "id"    # I

    .line 539
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    packed-switch p1, :pswitch_data_0

    .line 545
    invoke-super {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 543
    :pswitch_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 541
    :pswitch_1
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 522
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x5

    return v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 76
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->checkIndex(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 81
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 82
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toIndex(D)I

    move-result v1

    .line 84
    .local v1, "ix":I
    if-ltz v1, :cond_0

    .line 85
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->checkIndex(I)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    return v2

    .line 88
    .end local v1    # "ix":I
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 704
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    .line 705
    .local v0, "hc":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 706
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 705
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 708
    .end local v1    # "i":I
    :cond_0
    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 612
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v0, v1, :cond_1

    .line 613
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 614
    return v0

    .line 612
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 617
    .end local v0    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method protected initPrototypeId(I)V
    .locals 13
    .param p1, "id"    # I

    .line 420
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 421
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.iterator]"

    const/4 v6, 0x0

    move-object v1, p0

    move v3, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 422
    return-void

    .line 425
    :cond_0
    const/4 v0, 0x0

    .line 427
    .local v0, "fnName":Ljava/lang/String;
    packed-switch p1, :pswitch_data_0

    .line 453
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 449
    :pswitch_0
    const/4 v1, 0x1

    .line 450
    .local v1, "arity":I
    const-string v2, "at"

    .line 451
    .local v2, "s":Ljava/lang/String;
    goto :goto_0

    .line 445
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v1, 0x2

    .line 446
    .restart local v1    # "arity":I
    const-string v2, "subarray"

    .line 447
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 441
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v1, 0x2

    .line 442
    .restart local v1    # "arity":I
    const-string v2, "set"

    .line 443
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 437
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v1, 0x1

    .line 438
    .restart local v1    # "arity":I
    const-string v2, "get"

    .line 439
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 433
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v1, 0x0

    .line 434
    .restart local v1    # "arity":I
    const-string v2, "toString"

    .line 435
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 429
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v1, 0x3

    .line 430
    .restart local v1    # "arity":I
    const-string v2, "constructor"

    .line 431
    .restart local v2    # "s":Ljava/lang/String;
    nop

    .line 455
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v8

    move-object v7, p0

    move v9, p1

    move-object v10, v2

    move-object v11, v0

    move v12, v1

    invoke-virtual/range {v7 .. v12}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 456
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isEmpty()Z
    .locals 1

    .line 671
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 714
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    return-object v0
.end method

.method protected abstract js_get(I)Ljava/lang/Object;
.end method

.method protected abstract js_set(ILjava/lang/Object;)Ljava/lang/Object;
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 623
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_1

    .line 624
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 625
    return v0

    .line 623
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 628
    .end local v0    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    .line 720
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 1
    .param p1, "start"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    .line 726
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->checkIndex(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 729
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    return-object v0

    .line 727
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "val"    # Ljava/lang/Object;

    .line 93
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 94
    return-void
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "val"    # Ljava/lang/Object;

    .line 98
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 99
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 100
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toIndex(D)I

    move-result v1

    .line 101
    .local v1, "ix":I
    if-ltz v1, :cond_0

    .line 102
    invoke-virtual {p0, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 104
    .end local v1    # "ix":I
    :cond_0
    goto :goto_0

    .line 105
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 107
    :goto_0
    return-void
.end method

.method protected abstract realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Lorg/mozilla/javascript/IdFunctionObject;",
            ")",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "TT;>;"
        }
    .end annotation
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 771
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 777
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 783
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "objects":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 789
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "objects":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public setArrayElement(ILjava/lang/Object;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 588
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 589
    return-void
.end method

.method public size()I
    .locals 1

    .line 665
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    return v0
.end method

.method public subList(II)Ljava/util/List;
    .locals 1
    .param p1, "i"    # I
    .param p2, "i2"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 735
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 3

    .line 634
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 635
    .local v0, "a":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 636
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    .line 635
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 638
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">([TU;)[TU;"
        }
    .end annotation

    .line 646
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "ts":[Ljava/lang/Object;, "[TU;"
    array-length v0, p1

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-lt v0, v1, :cond_0

    .line 647
    move-object v0, p1

    .local v0, "a":[Ljava/lang/Object;, "[TU;"
    goto :goto_0

    .line 649
    .end local v0    # "a":[Ljava/lang/Object;, "[TU;"
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 652
    .restart local v0    # "a":[Ljava/lang/Object;, "[TU;"
    :goto_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_1

    .line 654
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 657
    nop

    .line 652
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 655
    :catch_0
    move-exception v2

    .line 656
    .local v2, "cce":Ljava/lang/ClassCastException;
    new-instance v3, Ljava/lang/ArrayStoreException;

    invoke-direct {v3}, Ljava/lang/ArrayStoreException;-><init>()V

    throw v3

    .line 659
    .end local v1    # "i":I
    .end local v2    # "cce":Ljava/lang/ClassCastException;
    :cond_1
    return-object v0
.end method
