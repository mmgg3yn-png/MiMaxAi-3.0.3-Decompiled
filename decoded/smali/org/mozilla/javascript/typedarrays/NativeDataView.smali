.class public Lorg/mozilla/javascript/typedarrays/NativeDataView;
.super Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;
.source "NativeDataView.java"


# static fields
.field public static final CLASS_NAME:Ljava/lang/String; = "DataView"

.field private static final Id_constructor:I = 0x1

.field private static final Id_getFloat32:I = 0x8

.field private static final Id_getFloat64:I = 0x9

.field private static final Id_getInt16:I = 0x4

.field private static final Id_getInt32:I = 0x6

.field private static final Id_getInt8:I = 0x2

.field private static final Id_getUint16:I = 0x5

.field private static final Id_getUint32:I = 0x7

.field private static final Id_getUint8:I = 0x3

.field private static final Id_setFloat32:I = 0x10

.field private static final Id_setFloat64:I = 0x11

.field private static final Id_setInt16:I = 0xc

.field private static final Id_setInt32:I = 0xe

.field private static final Id_setInt8:I = 0xa

.field private static final Id_setUint16:I = 0xd

.field private static final Id_setUint32:I = 0xf

.field private static final Id_setUint8:I = 0xb

.field private static final MAX_PROTOTYPE_ID:I = 0x11

.field private static final serialVersionUID:J = 0x13d128f92f39bdf8L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>()V

    .line 28
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V
    .locals 0
    .param p1, "ab"    # Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    .line 32
    return-void
.end method

.method private static determinePos([Ljava/lang/Object;)I
    .locals 3
    .param p0, "args"    # [Ljava/lang/Object;

    .line 45
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    aget-object v0, p0, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 47
    .local v0, "doublePos":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_0

    .line 50
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v2

    return v2

    .line 48
    :cond_0
    const-string v2, "offset out of range"

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 52
    .end local v0    # "doublePos":D
    :cond_1
    return v0
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 40
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    invoke-direct {v0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;-><init>()V

    .line 41
    .local v0, "dv":Lorg/mozilla/javascript/typedarrays/NativeDataView;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 42
    return-void
.end method

.method private static js_constructor([Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeDataView;
    .locals 6
    .param p0, "args"    # [Ljava/lang/Object;

    .line 66
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_6

    aget-object v1, p0, v0

    instance-of v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-eqz v1, :cond_6

    .line 70
    aget-object v0, p0, v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 73
    .local v0, "ab":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    const-string v3, "offset out of range"

    if-eqz v2, :cond_1

    .line 74
    aget-object v1, p0, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v1

    .line 75
    .local v1, "doublePos":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v4

    if-nez v4, :cond_0

    .line 78
    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    .line 79
    .local v1, "pos":I
    goto :goto_0

    .line 76
    .local v1, "doublePos":D
    :cond_0
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 80
    .end local v1    # "doublePos":D
    :cond_1
    const/4 v1, 0x0

    .line 84
    .local v1, "pos":I
    :goto_0
    const/4 v2, 0x2

    invoke-static {p0, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 85
    aget-object v2, p0, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    .line 86
    .local v4, "doublePos":D
    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_2

    .line 89
    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v2

    .line 90
    .end local v4    # "doublePos":D
    .local v2, "len":I
    goto :goto_1

    .line 87
    .end local v2    # "len":I
    .restart local v4    # "doublePos":D
    :cond_2
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 91
    .end local v4    # "doublePos":D
    :cond_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v2

    sub-int/2addr v2, v1

    .line 94
    .restart local v2    # "len":I
    :goto_1
    if-ltz v2, :cond_5

    .line 97
    if-ltz v1, :cond_4

    add-int v4, v1, v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v5

    if-gt v4, v5, :cond_4

    .line 100
    new-instance v3, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    invoke-direct {v3, v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    return-object v3

    .line 98
    :cond_4
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 95
    :cond_5
    const-string v3, "length out of range"

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 67
    .end local v0    # "ab":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .end local v1    # "pos":I
    .end local v2    # "len":I
    :cond_6
    const-string v0, "TypeError"

    const-string v1, "Missing parameters"

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private js_getFloat(I[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "bytes"    # I
    .param p2, "args"    # [Ljava/lang/Object;

    .line 132
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 133
    .local v0, "pos":I
    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->rangeCheck(II)V

    .line 135
    const/4 v1, 0x1

    invoke-static {p2, v1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    if-le p1, v1, :cond_0

    aget-object v2, p2, v1

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 137
    .local v1, "littleEndian":Z
    :goto_0
    sparse-switch p1, :sswitch_data_0

    .line 143
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 141
    :sswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readFloat64([BIZ)Ljava/lang/Double;

    move-result-object v2

    return-object v2

    .line 139
    :sswitch_1
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readFloat32([BIZ)Ljava/lang/Float;

    move-result-object v2

    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method private js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "bytes"    # I
    .param p2, "signed"    # Z
    .param p3, "args"    # [Ljava/lang/Object;

    .line 104
    invoke-static {p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 105
    .local v0, "pos":I
    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->rangeCheck(II)V

    .line 107
    const/4 v1, 0x1

    invoke-static {p3, v1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    if-le p1, v1, :cond_0

    aget-object v2, p3, v1

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 109
    .local v1, "littleEndian":Z
    :goto_0
    packed-switch p1, :pswitch_data_0

    .line 127
    :pswitch_0
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 123
    :pswitch_1
    if-eqz p2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    .line 124
    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readInt32([BIZ)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    .line 125
    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint32([BIZ)Ljava/lang/Object;

    move-result-object v2

    .line 123
    :goto_1
    return-object v2

    .line 117
    :pswitch_2
    if-eqz p2, :cond_2

    .line 118
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readInt16([BIZ)Ljava/lang/Short;

    move-result-object v2

    return-object v2

    .line 120
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint16([BIZ)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 111
    :pswitch_3
    if-eqz p2, :cond_3

    .line 112
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readInt8([BI)Ljava/lang/Byte;

    move-result-object v2

    return-object v2

    .line 114
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint8([BI)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private js_setFloat(I[Ljava/lang/Object;)V
    .locals 7
    .param p1, "bytes"    # I
    .param p2, "args"    # [Ljava/lang/Object;

    .line 212
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 213
    .local v0, "pos":I
    const-string v1, "offset out of range"

    if-ltz v0, :cond_3

    .line 217
    const/4 v2, 0x2

    invoke-static {p2, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    if-le p1, v4, :cond_0

    aget-object v2, p2, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 219
    .local v2, "littleEndian":Z
    :goto_0
    const-wide/high16 v5, 0x7ff8000000000000L    # Double.NaN

    .line 220
    .local v5, "val":D
    array-length v3, p2

    if-le v3, v4, :cond_1

    .line 221
    aget-object v3, p2, v4

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v5

    .line 224
    :cond_1
    add-int v3, v0, p1

    iget v4, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v3, v4, :cond_2

    .line 228
    sparse-switch p1, :sswitch_data_0

    .line 236
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 233
    :sswitch_0
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v1, v3, v5, v6, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeFloat64([BIDZ)V

    .line 234
    goto :goto_1

    .line 230
    :sswitch_1
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v1, v3, v5, v6, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeFloat32([BIDZ)V

    .line 231
    nop

    .line 238
    :goto_1
    return-void

    .line 225
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 214
    .end local v2    # "littleEndian":Z
    .end local v5    # "val":D
    :cond_3
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method private js_setInt(IZ[Ljava/lang/Object;)V
    .locals 8
    .param p1, "bytes"    # I
    .param p2, "signed"    # Z
    .param p3, "args"    # [Ljava/lang/Object;

    .line 148
    invoke-static {p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 149
    .local v0, "pos":I
    const-string v1, "offset out of range"

    if-ltz v0, :cond_b

    .line 153
    const/4 v2, 0x2

    invoke-static {p3, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    if-le p1, v4, :cond_0

    aget-object v2, p3, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 155
    .local v2, "littleEndian":Z
    :goto_0
    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    .line 156
    .local v3, "val":Ljava/lang/Object;
    array-length v5, p3

    if-le v5, v4, :cond_1

    .line 157
    aget-object v3, p3, v4

    .line 160
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 207
    :pswitch_0
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 192
    :pswitch_1
    if-eqz p2, :cond_3

    .line 193
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toInt32(Ljava/lang/Object;)I

    move-result v4

    .line 194
    .local v4, "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_2

    .line 197
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeInt32([BIIZ)V

    .line 198
    .end local v4    # "value":I
    goto/16 :goto_1

    .line 195
    .restart local v4    # "value":I
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 199
    .end local v4    # "value":I
    :cond_3
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toUint32(Ljava/lang/Object;)J

    move-result-wide v4

    .line 200
    .local v4, "value":J
    add-int v6, v0, p1

    iget v7, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v6, v7, :cond_4

    .line 203
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v6, v0

    invoke-static {v1, v6, v4, v5, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint32([BIJZ)V

    .line 205
    .end local v4    # "value":J
    goto :goto_1

    .line 201
    .restart local v4    # "value":J
    :cond_4
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 177
    .end local v4    # "value":J
    :pswitch_2
    if-eqz p2, :cond_6

    .line 178
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toInt16(Ljava/lang/Object;)I

    move-result v4

    .line 179
    .local v4, "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_5

    .line 182
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeInt16([BIIZ)V

    .line 183
    .end local v4    # "value":I
    goto :goto_1

    .line 180
    .restart local v4    # "value":I
    :cond_5
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 184
    .end local v4    # "value":I
    :cond_6
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toUint16(Ljava/lang/Object;)I

    move-result v4

    .line 185
    .restart local v4    # "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_7

    .line 188
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint16([BIIZ)V

    .line 190
    .end local v4    # "value":I
    goto :goto_1

    .line 186
    .restart local v4    # "value":I
    :cond_7
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 162
    .end local v4    # "value":I
    :pswitch_3
    if-eqz p2, :cond_9

    .line 163
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toInt8(Ljava/lang/Object;)I

    move-result v4

    .line 164
    .restart local v4    # "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_8

    .line 167
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeInt8([BII)V

    .line 168
    .end local v4    # "value":I
    goto :goto_1

    .line 165
    .restart local v4    # "value":I
    :cond_8
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 169
    .end local v4    # "value":I
    :cond_9
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toUint8(Ljava/lang/Object;)I

    move-result v4

    .line 170
    .restart local v4    # "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_a

    .line 173
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint8([BII)V

    .line 175
    .end local v4    # "value":I
    nop

    .line 209
    :goto_1
    return-void

    .line 171
    .restart local v4    # "value":I
    :cond_a
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 150
    .end local v2    # "littleEndian":Z
    .end local v3    # "val":Ljava/lang/Object;
    .end local v4    # "value":I
    :cond_b
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private rangeCheck(II)V
    .locals 2
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 56
    if-ltz p1, :cond_0

    add-int v0, p1, p2

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v0, v1, :cond_0

    .line 59
    return-void

    .line 57
    :cond_0
    const-string v0, "offset out of range"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 62
    const-class v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    invoke-static {p0, v0, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    return-object v0
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 245
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 246
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 248
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 249
    .local v0, "id":I
    const/16 v1, 0x8

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_0

    .line 293
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 290
    :pswitch_0
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v2

    invoke-direct {v2, v1, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setFloat(I[Ljava/lang/Object;)V

    .line 291
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 287
    :pswitch_1
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v3, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setFloat(I[Ljava/lang/Object;)V

    .line 288
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 284
    :pswitch_2
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v3, v4, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 285
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 281
    :pswitch_3
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v3, v5, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 282
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 278
    :pswitch_4
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v2, v4, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 279
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 275
    :pswitch_5
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v2, v5, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 276
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 272
    :pswitch_6
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v5, v4, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 273
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 269
    :pswitch_7
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v5, v5, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 270
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 267
    :pswitch_8
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v2

    invoke-direct {v2, v1, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getFloat(I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 265
    :pswitch_9
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v3, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getFloat(I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 263
    :pswitch_a
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v3, v4, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 261
    :pswitch_b
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v3, v5, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 259
    :pswitch_c
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v2, v4, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 257
    :pswitch_d
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v2, v5, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 255
    :pswitch_e
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v5, v4, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 253
    :pswitch_f
    invoke-static {p4, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    invoke-direct {v1, v5, v5, p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 251
    :pswitch_10
    invoke-static {p5}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_constructor([Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 378
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "setInt8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "getUint8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "getInt32"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "getInt16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "setUint8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "setInt32"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "setInt16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "getUint32"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_8
    const-string v0, "getUint16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_9
    const-string v0, "setUint32"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_a
    const-string v0, "setUint16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto :goto_1

    :sswitch_b
    const-string v0, "getFloat64"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_c
    const-string v0, "getFloat32"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_d
    const-string v0, "getInt8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_e
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_f
    const-string v0, "setFloat64"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto :goto_1

    :sswitch_10
    const-string v0, "setFloat32"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 431
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 428
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x11

    .line 429
    .restart local v0    # "id":I
    goto :goto_2

    .line 425
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x10

    .line 426
    .restart local v0    # "id":I
    goto :goto_2

    .line 422
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0xf

    .line 423
    .restart local v0    # "id":I
    goto :goto_2

    .line 419
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0xe

    .line 420
    .restart local v0    # "id":I
    goto :goto_2

    .line 416
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0xd

    .line 417
    .restart local v0    # "id":I
    goto :goto_2

    .line 413
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0xc

    .line 414
    .restart local v0    # "id":I
    goto :goto_2

    .line 410
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0xb

    .line 411
    .restart local v0    # "id":I
    goto :goto_2

    .line 407
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0xa

    .line 408
    .restart local v0    # "id":I
    goto :goto_2

    .line 404
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x9

    .line 405
    .restart local v0    # "id":I
    goto :goto_2

    .line 401
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x8

    .line 402
    .restart local v0    # "id":I
    goto :goto_2

    .line 398
    .end local v0    # "id":I
    :pswitch_a
    const/4 v0, 0x7

    .line 399
    .restart local v0    # "id":I
    goto :goto_2

    .line 395
    .end local v0    # "id":I
    :pswitch_b
    const/4 v0, 0x6

    .line 396
    .restart local v0    # "id":I
    goto :goto_2

    .line 392
    .end local v0    # "id":I
    :pswitch_c
    const/4 v0, 0x5

    .line 393
    .restart local v0    # "id":I
    goto :goto_2

    .line 389
    .end local v0    # "id":I
    :pswitch_d
    const/4 v0, 0x4

    .line 390
    .restart local v0    # "id":I
    goto :goto_2

    .line 386
    .end local v0    # "id":I
    :pswitch_e
    const/4 v0, 0x3

    .line 387
    .restart local v0    # "id":I
    goto :goto_2

    .line 383
    .end local v0    # "id":I
    :pswitch_f
    const/4 v0, 0x2

    .line 384
    .restart local v0    # "id":I
    goto :goto_2

    .line 380
    .end local v0    # "id":I
    :pswitch_10
    const/4 v0, 0x1

    .line 381
    .restart local v0    # "id":I
    nop

    .line 434
    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x7c707507 -> :sswitch_10
        -0x7c7074a8 -> :sswitch_f
        -0x5ead2806 -> :sswitch_e
        -0x47f3161 -> :sswitch_d
        0x101e3d85 -> :sswitch_c
        0x101e3de4 -> :sswitch_b
        0x25eeb601 -> :sswitch_a
        0x25eeb63b -> :sswitch_9
        0x32b981f5 -> :sswitch_8
        0x32b9822f -> :sswitch_7
        0x53271f12 -> :sswitch_6
        0x53271f4c -> :sswitch_5
        0x53cde4dc -> :sswitch_4
        0x7499049e -> :sswitch_3
        0x749904d8 -> :sswitch_2
        0x753fca68 -> :sswitch_1
        0x764b95ab -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 36
    const-string v0, "DataView"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 3
    .param p1, "id"    # I

    .line 300
    packed-switch p1, :pswitch_data_0

    .line 370
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 366
    :pswitch_0
    const/4 v0, 0x2

    .line 367
    .local v0, "arity":I
    const-string v1, "setFloat64"

    .line 368
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 362
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x2

    .line 363
    .restart local v0    # "arity":I
    const-string v1, "setFloat32"

    .line 364
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 358
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x2

    .line 359
    .restart local v0    # "arity":I
    const-string v1, "setUint32"

    .line 360
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 354
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x2

    .line 355
    .restart local v0    # "arity":I
    const-string v1, "setInt32"

    .line 356
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 350
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x2

    .line 351
    .restart local v0    # "arity":I
    const-string v1, "setUint16"

    .line 352
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 346
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x2

    .line 347
    .restart local v0    # "arity":I
    const-string v1, "setInt16"

    .line 348
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 342
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x2

    .line 343
    .restart local v0    # "arity":I
    const-string v1, "setUint8"

    .line 344
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 338
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x2

    .line 339
    .restart local v0    # "arity":I
    const-string v1, "setInt8"

    .line 340
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 334
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x1

    .line 335
    .restart local v0    # "arity":I
    const-string v1, "getFloat64"

    .line 336
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 330
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x1

    .line 331
    .restart local v0    # "arity":I
    const-string v1, "getFloat32"

    .line 332
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 326
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x1

    .line 327
    .restart local v0    # "arity":I
    const-string v1, "getUint32"

    .line 328
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 322
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x1

    .line 323
    .restart local v0    # "arity":I
    const-string v1, "getInt32"

    .line 324
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 318
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_c
    const/4 v0, 0x1

    .line 319
    .restart local v0    # "arity":I
    const-string v1, "getUint16"

    .line 320
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 314
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_d
    const/4 v0, 0x1

    .line 315
    .restart local v0    # "arity":I
    const-string v1, "getInt16"

    .line 316
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 310
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_e
    const/4 v0, 0x1

    .line 311
    .restart local v0    # "arity":I
    const-string v1, "getUint8"

    .line 312
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 306
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_f
    const/4 v0, 0x1

    .line 307
    .restart local v0    # "arity":I
    const-string v1, "getInt8"

    .line 308
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 302
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_10
    const/4 v0, 0x1

    .line 303
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 304
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 372
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 373
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
