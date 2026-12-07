.class final Lorg/mozilla/javascript/NativeBigInt;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeBigInt.java"


# static fields
.field private static final BIG_INT_TAG:Ljava/lang/Object;

.field private static final ConstructorId_asIntN:I = -0x1

.field private static final ConstructorId_asUintN:I = -0x2

.field private static final Id_constructor:I = 0x1

.field private static final Id_toLocaleString:I = 0x3

.field private static final Id_toSource:I = 0x4

.field private static final Id_toString:I = 0x2

.field private static final Id_valueOf:I = 0x5

.field private static final MAX_PROTOTYPE_ID:I = 0x6

.field private static final SymbolId_toStringTag:I = 0x6

.field private static final serialVersionUID:J = 0x12890984fec5db99L


# instance fields
.field private bigIntValue:Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-string v0, "BigInt"

    sput-object v0, Lorg/mozilla/javascript/NativeBigInt;->BIG_INT_TAG:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Ljava/math/BigInteger;)V
    .locals 0
    .param p1, "bigInt"    # Ljava/math/BigInteger;

    .line 23
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 24
    iput-object p1, p0, Lorg/mozilla/javascript/NativeBigInt;->bigIntValue:Ljava/math/BigInteger;

    .line 25
    return-void
.end method

.method private static execConstructorCall(I[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p0, "id"    # I
    .param p1, "args"    # [Ljava/lang/Object;

    .line 127
    packed-switch p0, :pswitch_data_0

    .line 169
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :pswitch_0
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    aget-object v0, p1, v1

    .line 132
    :goto_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toIndex(Ljava/lang/Object;)I

    move-result v0

    .line 133
    .local v0, "bits":I
    array-length v3, p1

    const/4 v4, 0x2

    if-ge v3, v4, :cond_1

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1

    :cond_1
    aget-object v3, p1, v2

    .line 134
    :goto_1
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toBigInt(Ljava/lang/Object;)Ljava/math/BigInteger;

    move-result-object v3

    .line 136
    .local v3, "bigInt":Ljava/math/BigInteger;
    if-nez v0, :cond_2

    .line 137
    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object v1

    .line 140
    :cond_2
    invoke-virtual {v3}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v4

    .line 142
    .local v4, "bytes":[B
    div-int/lit8 v5, v0, 0x8

    add-int/2addr v5, v2

    .line 143
    .local v5, "newBytesLen":I
    array-length v6, v4

    if-le v5, v6, :cond_3

    .line 144
    return-object v3

    .line 147
    :cond_3
    array-length v6, v4

    sub-int/2addr v6, v5

    array-length v7, v4

    .line 148
    invoke-static {v4, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    .line 150
    .local v6, "newBytes":[B
    rem-int/lit8 v7, v0, 0x8

    .line 151
    .local v7, "mod":I
    packed-switch p0, :pswitch_data_1

    goto :goto_3

    .line 153
    :pswitch_1
    const/4 v8, -0x1

    if-nez v7, :cond_5

    .line 154
    aget-byte v2, v6, v2

    if-gez v2, :cond_4

    goto :goto_2

    :cond_4
    move v8, v1

    :goto_2
    aput-byte v8, v6, v1

    goto :goto_3

    .line 155
    :cond_5
    aget-byte v9, v6, v1

    add-int/lit8 v10, v7, -0x1

    shl-int v10, v2, v10

    and-int/2addr v9, v10

    if-eqz v9, :cond_6

    .line 156
    aget-byte v2, v6, v1

    shl-int/2addr v8, v7

    or-int/2addr v2, v8

    int-to-byte v2, v2

    aput-byte v2, v6, v1

    goto :goto_3

    .line 158
    :cond_6
    aget-byte v8, v6, v1

    shl-int v9, v2, v7

    sub-int/2addr v9, v2

    and-int v2, v8, v9

    int-to-byte v2, v2

    aput-byte v2, v6, v1

    .line 160
    goto :goto_3

    .line 162
    :pswitch_2
    aget-byte v8, v6, v1

    shl-int v9, v2, v7

    sub-int/2addr v9, v2

    and-int v2, v8, v9

    int-to-byte v2, v2

    aput-byte v2, v6, v1

    .line 165
    :goto_3
    new-instance v1, Ljava/math/BigInteger;

    invoke-direct {v1, v6}, Ljava/math/BigInteger;-><init>([B)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 19
    new-instance v0, Lorg/mozilla/javascript/NativeBigInt;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/NativeBigInt;-><init>(Ljava/math/BigInteger;)V

    .line 20
    .local v0, "obj":Lorg/mozilla/javascript/NativeBigInt;
    const/4 v1, 0x6

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeBigInt;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 21
    return-void
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 83
    sget-object v0, Lorg/mozilla/javascript/NativeBigInt;->BIG_INT_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 84
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 86
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 87
    .local v0, "id":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    .line 88
    if-eqz p4, :cond_2

    .line 92
    array-length v3, p5

    if-lt v3, v2, :cond_1

    aget-object v1, p5, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toBigInt(Ljava/lang/Object;)Ljava/math/BigInteger;

    move-result-object v1

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    .line 94
    .local v1, "val":Ljava/math/BigInteger;
    :goto_0
    return-object v1

    .line 90
    .end local v1    # "val":Ljava/math/BigInteger;
    :cond_2
    sget-object v1, Lorg/mozilla/javascript/NativeBigInt;->BIG_INT_TAG:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.not.ctor"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 96
    :cond_3
    if-ge v0, v2, :cond_4

    .line 97
    invoke-static {v0, p5}, Lorg/mozilla/javascript/NativeBigInt;->execConstructorCall(I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 101
    :cond_4
    const-class v2, Lorg/mozilla/javascript/NativeBigInt;

    invoke-static {p4, v2, p1}, Lorg/mozilla/javascript/NativeBigInt;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/NativeBigInt;

    iget-object v2, v2, Lorg/mozilla/javascript/NativeBigInt;->bigIntValue:Ljava/math/BigInteger;

    .line 103
    .local v2, "value":Ljava/math/BigInteger;
    packed-switch v0, :pswitch_data_0

    .line 122
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 119
    :pswitch_0
    return-object v2

    .line 116
    :pswitch_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(new BigInt("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "))"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 108
    :pswitch_2
    array-length v3, p5

    if-eqz v3, :cond_6

    aget-object v3, p5, v1

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v3, v4, :cond_5

    goto :goto_1

    :cond_5
    aget-object v1, p5, v1

    .line 111
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v1

    goto :goto_2

    .line 108
    :cond_6
    :goto_1
    const/16 v1, 0xa

    .line 111
    :goto_2
    nop

    .line 112
    .local v1, "base":I
    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bigIntToString(Ljava/math/BigInteger;I)Ljava/lang/String;

    move-result-object v3

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 34
    sget-object v2, Lorg/mozilla/javascript/NativeBigInt;->BIG_INT_TAG:Ljava/lang/Object;

    const-string v4, "asIntN"

    const/4 v5, 0x2

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeBigInt;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 35
    sget-object v8, Lorg/mozilla/javascript/NativeBigInt;->BIG_INT_TAG:Ljava/lang/Object;

    const-string v10, "asUintN"

    const/4 v11, 0x2

    const/4 v9, -0x2

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeBigInt;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 37
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 38
    return-void
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 189
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_4
    const-string v0, "toLocaleString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 206
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 203
    .end local v0    # "id":I
    :pswitch_0
    const/4 v0, 0x5

    .line 204
    .restart local v0    # "id":I
    goto :goto_2

    .line 200
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x4

    .line 201
    .restart local v0    # "id":I
    goto :goto_2

    .line 197
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x3

    .line 198
    .restart local v0    # "id":I
    goto :goto_2

    .line 194
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x2

    .line 195
    .restart local v0    # "id":I
    goto :goto_2

    .line 191
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x1

    .line 192
    .restart local v0    # "id":I
    nop

    .line 209
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7866ceda -> :sswitch_4
        -0x6a2ea58a -> :sswitch_3
        -0x69e9ad94 -> :sswitch_2
        -0x5ead2806 -> :sswitch_1
        0xdce0328 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

    .line 180
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->TO_STRING_TAG:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    const/4 v0, 0x6

    return v0

    .line 183
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 29
    const-string v0, "BigInt"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 4
    .param p1, "id"    # I

    .line 42
    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    .line 43
    sget-object v1, Lorg/mozilla/javascript/SymbolKey;->TO_STRING_TAG:Lorg/mozilla/javascript/SymbolKey;

    .line 46
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeBigInt;->getClassName()Ljava/lang/String;

    move-result-object v2

    .line 43
    const/4 v3, 0x3

    invoke-virtual {p0, v0, v1, v2, v3}, Lorg/mozilla/javascript/NativeBigInt;->initPrototypeValue(ILorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 48
    return-void

    .line 53
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :pswitch_0
    const/4 v0, 0x0

    .line 72
    .local v0, "arity":I
    const-string v1, "valueOf"

    .line 73
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 67
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x0

    .line 68
    .restart local v0    # "arity":I
    const-string v1, "toSource"

    .line 69
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 63
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x0

    .line 64
    .restart local v0    # "arity":I
    const-string v1, "toLocaleString"

    .line 65
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 59
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x0

    .line 60
    .restart local v0    # "arity":I
    const-string v1, "toString"

    .line 61
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 55
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x1

    .line 56
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 57
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 77
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/NativeBigInt;->BIG_INT_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/NativeBigInt;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 78
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 175
    iget-object v0, p0, Lorg/mozilla/javascript/NativeBigInt;->bigIntValue:Ljava/math/BigInteger;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bigIntToString(Ljava/math/BigInteger;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
