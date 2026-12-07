.class final Lorg/mozilla/classfile/ConstantPool;
.super Ljava/lang/Object;
.source "ConstantPool.java"


# static fields
.field static final CONSTANT_Class:B = 0x7t

.field static final CONSTANT_Double:B = 0x6t

.field static final CONSTANT_Fieldref:B = 0x9t

.field static final CONSTANT_Float:B = 0x4t

.field static final CONSTANT_Integer:B = 0x3t

.field static final CONSTANT_InterfaceMethodref:B = 0xbt

.field static final CONSTANT_InvokeDynamic:B = 0x12t

.field static final CONSTANT_Long:B = 0x5t

.field static final CONSTANT_MethodHandle:B = 0xft

.field static final CONSTANT_MethodType:B = 0x10t

.field static final CONSTANT_Methodref:B = 0xat

.field static final CONSTANT_NameAndType:B = 0xct

.field static final CONSTANT_String:B = 0x8t

.field static final CONSTANT_Utf8:B = 0x1t

.field private static final ConstantPoolSize:I = 0x100

.field private static final MAX_UTF_ENCODING_SIZE:I = 0xffff


# instance fields
.field private cfw:Lorg/mozilla/classfile/ClassFileWriter;

.field private itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

.field private itsConstantData:Lorg/mozilla/javascript/UintMap;

.field private itsConstantHash:Lorg/mozilla/javascript/ObjToIntMap;

.field private itsFieldRefHash:Lorg/mozilla/javascript/ObjToIntMap;

.field private itsMethodRefHash:Lorg/mozilla/javascript/ObjToIntMap;

.field private itsPool:[B

.field private itsPoolTypes:Lorg/mozilla/javascript/UintMap;

.field private itsStringConstHash:Lorg/mozilla/javascript/UintMap;

.field private itsTop:I

.field private itsTopIndex:I

.field private itsUtf8Hash:Lorg/mozilla/javascript/ObjToIntMap;


# direct methods
.method constructor <init>(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 1
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    new-instance v0, Lorg/mozilla/javascript/UintMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/UintMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsStringConstHash:Lorg/mozilla/javascript/UintMap;

    .line 376
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsUtf8Hash:Lorg/mozilla/javascript/ObjToIntMap;

    .line 377
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsFieldRefHash:Lorg/mozilla/javascript/ObjToIntMap;

    .line 378
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsMethodRefHash:Lorg/mozilla/javascript/ObjToIntMap;

    .line 379
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

    .line 380
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Lorg/mozilla/javascript/ObjToIntMap;

    .line 384
    new-instance v0, Lorg/mozilla/javascript/UintMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/UintMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantData:Lorg/mozilla/javascript/UintMap;

    .line 385
    new-instance v0, Lorg/mozilla/javascript/UintMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/UintMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    .line 14
    iput-object p1, p0, Lorg/mozilla/classfile/ConstantPool;->cfw:Lorg/mozilla/classfile/ClassFileWriter;

    .line 15
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 16
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    .line 17
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 18
    return-void
.end method

.method private addNameAndType(Ljava/lang/String;Ljava/lang/String;)S
    .locals 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;

    .line 215
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 216
    .local v0, "nameIndex":S
    invoke-virtual {p0, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 217
    .local v1, "typeIndex":S
    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 218
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/16 v4, 0xc

    aput-byte v4, v2, v3

    .line 219
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 220
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 221
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 222
    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v2, v2

    return v2
.end method

.method private ensure(I)V
    .locals 5
    .param p1, "howMuch"    # I

    .line 360
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v0, p1

    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    array-length v1, v1

    if-le v0, v1, :cond_1

    .line 361
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    .line 362
    .local v0, "newCapacity":I
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v1, p1

    if-le v1, v0, :cond_0

    .line 363
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int v0, v1, p1

    .line 365
    :cond_0
    new-array v1, v0, [B

    .line 366
    .local v1, "tmp":[B
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 367
    iput-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    .line 369
    .end local v0    # "newCapacity":I
    .end local v1    # "tmp":[B
    :cond_1
    return-void
.end method


# virtual methods
.method addClass(Ljava/lang/String;)S
    .locals 7
    .param p1, "className"    # Ljava/lang/String;

    .line 226
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v0

    .line 227
    .local v0, "theIndex":I
    const/4 v2, 0x7

    if-ne v0, v1, :cond_1

    .line 228
    move-object v3, p1

    .line 229
    .local v3, "slashed":Ljava/lang/String;
    const/16 v4, 0x2e

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_0

    .line 230
    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getSlashedForm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 231
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v4, v3, v1}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v0

    .line 232
    if-eq v0, v1, :cond_0

    .line 233
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v4, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 236
    :cond_0
    if-ne v0, v1, :cond_1

    .line 237
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 238
    .local v1, "utf8Index":I
    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 239
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v2, v4, v5

    .line 240
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v4

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 241
    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v0, v4

    .line 242
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v4, v3, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 243
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 244
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsClassHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v4, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 248
    .end local v1    # "utf8Index":I
    .end local v3    # "slashed":Ljava/lang/String;
    :cond_1
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 249
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 250
    int-to-short v1, v0

    return v1
.end method

.method addConstant(D)I
    .locals 5
    .param p1, "k"    # D

    .line 75
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 76
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x6

    aput-byte v2, v0, v1

    .line 77
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 78
    .local v0, "bits":J
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->putInt64(J[BI)I

    move-result v3

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 79
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 80
    .local v3, "index":I
    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v4, v4, 0x2

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 81
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 82
    return v3
.end method

.method addConstant(F)I
    .locals 4
    .param p1, "k"    # F

    .line 66
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 67
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x4

    aput-byte v2, v0, v1

    .line 68
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    .line 69
    .local v0, "bits":I
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v1

    iput v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 70
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-virtual {v1, v3, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 71
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    return v1
.end method

.method addConstant(I)I
    .locals 3
    .param p1, "k"    # I

    .line 48
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 49
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 50
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {p1, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v0

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 51
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 52
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v0, v0

    return v0
.end method

.method addConstant(J)I
    .locals 3
    .param p1, "k"    # J

    .line 56
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 57
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/4 v2, 0x5

    aput-byte v2, v0, v1

    .line 58
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {p1, p2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt64(J[BI)I

    move-result v0

    iput v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 59
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 60
    .local v0, "index":I
    iget v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    .line 61
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 62
    return v0
.end method

.method addConstant(Ljava/lang/Object;)I
    .locals 3
    .param p1, "value"    # Ljava/lang/Object;

    .line 100
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_8

    instance-of v0, p1, Ljava/lang/Byte;

    if-nez v0, :cond_8

    instance-of v0, p1, Ljava/lang/Short;

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 102
    :cond_0
    instance-of v0, p1, Ljava/lang/Character;

    if-eqz v0, :cond_1

    .line 103
    move-object v0, p1

    check-cast v0, Ljava/lang/Character;

    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    return v0

    .line 104
    :cond_1
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    .line 105
    move-object v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    return v0

    .line 106
    :cond_2
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_3

    .line 107
    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(F)I

    move-result v0

    return v0

    .line 108
    :cond_3
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_4

    .line 109
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(J)I

    move-result v0

    return v0

    .line 110
    :cond_4
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_5

    .line 111
    move-object v0, p1

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(D)I

    move-result v0

    return v0

    .line 112
    :cond_5
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 113
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 116
    :cond_6
    instance-of v0, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;

    if-eqz v0, :cond_7

    .line 117
    move-object v0, p1

    check-cast v0, Lorg/mozilla/classfile/ClassFileWriter$MHandle;

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addMethodHandle(Lorg/mozilla/classfile/ClassFileWriter$MHandle;)S

    move-result v0

    return v0

    .line 119
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_8
    :goto_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    return v0
.end method

.method addConstant(Ljava/lang/String;)I
    .locals 6
    .param p1, "k"    # Ljava/lang/String;

    .line 86
    const v0, 0xffff

    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    and-int/2addr v0, v1

    .line 87
    .local v0, "utf8Index":I
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsStringConstHash:Lorg/mozilla/javascript/UintMap;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/UintMap;->getInt(II)I

    move-result v1

    .line 88
    .local v1, "theIndex":I
    const/16 v3, 0x8

    if-ne v1, v2, :cond_0

    .line 89
    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v1, v2

    .line 90
    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 91
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v3, v2, v4

    .line 92
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 93
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsStringConstHash:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 95
    :cond_0
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v2, v1, v3}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 96
    return v1
.end method

.method addFieldRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S
    .locals 8
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "fieldName"    # Ljava/lang/String;
    .param p3, "fieldType"    # Ljava/lang/String;

    .line 254
    new-instance v0, Lorg/mozilla/classfile/FieldOrMethodRef;

    invoke-direct {v0, p1, p2, p3}, Lorg/mozilla/classfile/FieldOrMethodRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    .local v0, "ref":Lorg/mozilla/classfile/FieldOrMethodRef;
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsFieldRefHash:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v1

    .line 257
    .local v1, "theIndex":I
    const/16 v3, 0x9

    if-ne v1, v2, :cond_0

    .line 258
    invoke-direct {p0, p2, p3}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v2

    .line 259
    .local v2, "ntIndex":S
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v4

    .line 260
    .local v4, "classIndex":S
    const/4 v5, 0x5

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 261
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v3, v5, v6

    .line 262
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 263
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v2, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 264
    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v1, v5

    .line 265
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsFieldRefHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v5, v0, v1}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 267
    .end local v2    # "ntIndex":S
    .end local v4    # "classIndex":S
    :cond_0
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 268
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v2, v1, v3}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 269
    int-to-short v2, v1

    return v2
.end method

.method addInterfaceMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S
    .locals 6
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "methodType"    # Ljava/lang/String;

    .line 292
    invoke-direct {p0, p2, p3}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v0

    .line 293
    .local v0, "ntIndex":S
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v1

    .line 294
    .local v1, "classIndex":S
    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 295
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/16 v4, 0xb

    aput-byte v4, v2, v3

    .line 296
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 297
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 298
    new-instance v2, Lorg/mozilla/classfile/FieldOrMethodRef;

    invoke-direct {v2, p1, p2, p3}, Lorg/mozilla/classfile/FieldOrMethodRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    .local v2, "r":Lorg/mozilla/classfile/FieldOrMethodRef;
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 300
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    invoke-virtual {v3, v5, v4}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 301
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v3, v3

    return v3
.end method

.method addInvokeDynamic(Ljava/lang/String;Ljava/lang/String;I)S
    .locals 7
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "methodType"    # Ljava/lang/String;
    .param p3, "bootstrapIndex"    # I

    .line 305
    new-instance v0, Lorg/mozilla/classfile/ConstantEntry;

    const/16 v1, 0x12

    invoke-direct {v0, v1, p3, p1, p2}, Lorg/mozilla/classfile/ConstantEntry;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 307
    .local v0, "entry":Lorg/mozilla/classfile/ConstantEntry;
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v3, -0x1

    invoke-virtual {v2, v0, v3}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v2

    .line 309
    .local v2, "theIndex":I
    if-ne v2, v3, :cond_0

    .line 310
    invoke-direct {p0, p1, p2}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v3

    .line 311
    .local v3, "nameTypeIndex":S
    const/4 v4, 0x5

    invoke-direct {p0, v4}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 312
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v1, v4, v5

    .line 313
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {p3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v4

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 314
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v4

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 315
    iget v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v2, v4

    .line 316
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v4, v0, v2}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 317
    invoke-virtual {p0, v2, p2}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 318
    iget-object v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v4, v2, v1}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 320
    .end local v3    # "nameTypeIndex":S
    :cond_0
    int-to-short v1, v2

    return v1
.end method

.method addMethodHandle(Lorg/mozilla/classfile/ClassFileWriter$MHandle;)S
    .locals 6
    .param p1, "mh"    # Lorg/mozilla/classfile/ClassFileWriter$MHandle;

    .line 324
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v0

    .line 326
    .local v0, "theIndex":I
    if-ne v0, v1, :cond_2

    .line 328
    iget-byte v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->tag:B

    const/4 v2, 0x4

    if-gt v1, v2, :cond_0

    .line 329
    iget-object v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->owner:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->name:Ljava/lang/String;

    iget-object v4, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->desc:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addFieldRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v1

    .local v1, "ref":S
    goto :goto_0

    .line 330
    .end local v1    # "ref":S
    :cond_0
    iget-byte v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->tag:B

    const/16 v3, 0x9

    if-ne v1, v3, :cond_1

    .line 331
    iget-object v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->owner:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->name:Ljava/lang/String;

    iget-object v4, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->desc:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addInterfaceMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v1

    .restart local v1    # "ref":S
    goto :goto_0

    .line 333
    .end local v1    # "ref":S
    :cond_1
    iget-object v1, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->owner:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->name:Ljava/lang/String;

    iget-object v4, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->desc:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v1

    .line 336
    .restart local v1    # "ref":S
    :goto_0
    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 337
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    const/16 v4, 0xf

    aput-byte v4, v2, v3

    .line 338
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    iget-byte v5, p1, Lorg/mozilla/classfile/ClassFileWriter$MHandle;->tag:B

    aput-byte v5, v2, v3

    .line 339
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v1, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v2

    iput v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 340
    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v0, v2

    .line 341
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v2, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 342
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v2, v0, v4}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 344
    .end local v1    # "ref":S
    :cond_2
    int-to-short v1, v0

    return v1
.end method

.method addMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S
    .locals 8
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "methodType"    # Ljava/lang/String;

    .line 273
    new-instance v0, Lorg/mozilla/classfile/FieldOrMethodRef;

    invoke-direct {v0, p1, p2, p3}, Lorg/mozilla/classfile/FieldOrMethodRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    .local v0, "ref":Lorg/mozilla/classfile/FieldOrMethodRef;
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsMethodRefHash:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v1

    .line 276
    .local v1, "theIndex":I
    const/16 v3, 0xa

    if-ne v1, v2, :cond_0

    .line 277
    invoke-direct {p0, p2, p3}, Lorg/mozilla/classfile/ConstantPool;->addNameAndType(Ljava/lang/String;Ljava/lang/String;)S

    move-result v2

    .line 278
    .local v2, "ntIndex":S
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v4

    .line 279
    .local v4, "classIndex":S
    const/4 v5, 0x5

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 280
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    aput-byte v3, v5, v6

    .line 281
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 282
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v2, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v5

    iput v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 283
    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v1, v5

    .line 284
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsMethodRefHash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v5, v0, v1}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 286
    .end local v2    # "ntIndex":S
    .end local v4    # "classIndex":S
    :cond_0
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 287
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v2, v1, v3}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 288
    int-to-short v2, v1

    return v2
.end method

.method addUtf8(Ljava/lang/String;)S
    .locals 12
    .param p1, "k"    # Ljava/lang/String;

    .line 159
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsUtf8Hash:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v0

    .line 160
    .local v0, "theIndex":I
    const/4 v2, 0x1

    if-ne v0, v1, :cond_6

    .line 161
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 163
    .local v1, "strLen":I
    const v3, 0xffff

    if-le v1, v3, :cond_0

    .line 164
    const/4 v3, 0x1

    .local v3, "tooBigString":Z
    goto/16 :goto_2

    .line 166
    .end local v3    # "tooBigString":Z
    :cond_0
    const/4 v4, 0x0

    .line 169
    .local v4, "tooBigString":Z
    mul-int/lit8 v5, v1, 0x3

    add-int/lit8 v5, v5, 0x3

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ConstantPool;->ensure(I)V

    .line 170
    iget v5, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 172
    .local v5, "top":I
    iget-object v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v7, v5, 0x1

    .end local v5    # "top":I
    .local v7, "top":I
    aput-byte v2, v6, v5

    .line 173
    add-int/lit8 v7, v7, 0x2

    .line 175
    iget-object v5, p0, Lorg/mozilla/classfile/ConstantPool;->cfw:Lorg/mozilla/classfile/ClassFileWriter;

    invoke-virtual {v5, v1}, Lorg/mozilla/classfile/ClassFileWriter;->getCharBuffer(I)[C

    move-result-object v5

    .line 176
    .local v5, "chars":[C
    const/4 v6, 0x0

    invoke-virtual {p1, v6, v1, v5, v6}, Ljava/lang/String;->getChars(II[CI)V

    .line 178
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-eq v6, v1, :cond_3

    .line 179
    aget-char v8, v5, v6

    .line 180
    .local v8, "c":I
    if-eqz v8, :cond_1

    const/16 v9, 0x7f

    if-gt v8, v9, :cond_1

    .line 181
    iget-object v9, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v7, 0x1

    .end local v7    # "top":I
    .local v10, "top":I
    int-to-byte v11, v8

    aput-byte v11, v9, v7

    move v7, v10

    goto :goto_1

    .line 182
    .end local v10    # "top":I
    .restart local v7    # "top":I
    :cond_1
    const/16 v9, 0x7ff

    if-le v8, v9, :cond_2

    .line 183
    iget-object v9, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v7, 0x1

    .end local v7    # "top":I
    .restart local v10    # "top":I
    shr-int/lit8 v11, v8, 0xc

    or-int/lit16 v11, v11, 0xe0

    int-to-byte v11, v11

    aput-byte v11, v9, v7

    .line 184
    iget-object v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v9, v10, 0x1

    .end local v10    # "top":I
    .local v9, "top":I
    shr-int/lit8 v11, v8, 0x6

    and-int/lit8 v11, v11, 0x3f

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    aput-byte v11, v7, v10

    .line 185
    iget-object v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v9, 0x1

    .end local v9    # "top":I
    .restart local v10    # "top":I
    and-int/lit8 v11, v8, 0x3f

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    aput-byte v11, v7, v9

    move v7, v10

    goto :goto_1

    .line 187
    .end local v10    # "top":I
    .restart local v7    # "top":I
    :cond_2
    iget-object v9, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v10, v7, 0x1

    .end local v7    # "top":I
    .restart local v10    # "top":I
    shr-int/lit8 v11, v8, 0x6

    or-int/lit16 v11, v11, 0xc0

    int-to-byte v11, v11

    aput-byte v11, v9, v7

    .line 188
    iget-object v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    add-int/lit8 v9, v10, 0x1

    .end local v10    # "top":I
    .restart local v9    # "top":I
    and-int/lit8 v11, v8, 0x3f

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    aput-byte v11, v7, v10

    move v7, v9

    .line 178
    .end local v8    # "c":I
    .end local v9    # "top":I
    .restart local v7    # "top":I
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 192
    .end local v6    # "i":I
    :cond_3
    iget v6, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v6, v2

    add-int/lit8 v6, v6, 0x2

    sub-int v6, v7, v6

    .line 193
    .local v6, "utfLen":I
    if-le v6, v3, :cond_4

    .line 194
    const/4 v3, 0x1

    .end local v4    # "tooBigString":Z
    .restart local v3    # "tooBigString":Z
    goto :goto_2

    .line 197
    .end local v3    # "tooBigString":Z
    .restart local v4    # "tooBigString":Z
    :cond_4
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v8, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr v8, v2

    ushr-int/lit8 v9, v6, 0x8

    int-to-byte v9, v9

    aput-byte v9, v3, v8

    .line 198
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    iget v8, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v8, v8, 0x2

    int-to-byte v9, v6

    aput-byte v9, v3, v8

    .line 200
    iput v7, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    .line 201
    iget v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    add-int/lit8 v8, v3, 0x1

    iput v8, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    move v0, v3

    .line 202
    iget-object v3, p0, Lorg/mozilla/classfile/ConstantPool;->itsUtf8Hash:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v3, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    move v3, v4

    .line 205
    .end local v4    # "tooBigString":Z
    .end local v5    # "chars":[C
    .end local v6    # "utfLen":I
    .end local v7    # "top":I
    .restart local v3    # "tooBigString":Z
    :goto_2
    if-nez v3, :cond_5

    goto :goto_3

    .line 206
    :cond_5
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Too big string"

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 209
    .end local v1    # "strLen":I
    .end local v3    # "tooBigString":Z
    :cond_6
    :goto_3
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/classfile/ConstantPool;->setConstantData(ILjava/lang/Object;)V

    .line 210
    iget-object v1, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 211
    int-to-short v1, v0

    return v1
.end method

.method getConstantData(I)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I

    .line 348
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantData:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/UintMap;->getObject(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getConstantType(I)B
    .locals 2
    .param p1, "index"    # I

    .line 356
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPoolTypes:Lorg/mozilla/javascript/UintMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/UintMap;->getInt(II)I

    move-result v0

    int-to-byte v0, v0

    return v0
.end method

.method getUtfEncodingLimit(Ljava/lang/String;II)I
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .line 138
    sub-int v0, p3, p2

    mul-int/lit8 v0, v0, 0x3

    const v1, 0xffff

    if-gt v0, v1, :cond_0

    .line 139
    return p3

    .line 141
    :cond_0
    const v0, 0xffff

    .line 142
    .local v0, "limit":I
    move v1, p2

    .local v1, "i":I
    :goto_0
    if-eq v1, p3, :cond_4

    .line 143
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 144
    .local v2, "c":I
    if-eqz v2, :cond_1

    const/16 v3, 0x7f

    if-gt v2, v3, :cond_1

    .line 145
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 146
    :cond_1
    const/16 v3, 0x7ff

    if-ge v2, v3, :cond_2

    .line 147
    add-int/lit8 v0, v0, -0x2

    goto :goto_1

    .line 149
    :cond_2
    add-int/lit8 v0, v0, -0x3

    .line 151
    :goto_1
    if-gez v0, :cond_3

    .line 152
    return v1

    .line 142
    .end local v2    # "c":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 155
    .end local v1    # "i":I
    :cond_4
    return p3
.end method

.method getWriteSize()I
    .locals 1

    .line 44
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/lit8 v0, v0, 0x2

    return v0
.end method

.method isUnderUtfEncodingLimit(Ljava/lang/String;)Z
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .line 124
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 125
    .local v0, "strLen":I
    mul-int/lit8 v1, v0, 0x3

    const/4 v2, 0x1

    const v3, 0xffff

    if-gt v1, v3, :cond_0

    .line 126
    return v2

    .line 127
    :cond_0
    const/4 v1, 0x0

    if-le v0, v3, :cond_1

    .line 128
    return v1

    .line 130
    :cond_1
    invoke-virtual {p0, p1, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->getUtfEncodingLimit(Ljava/lang/String;II)I

    move-result v3

    if-ne v0, v3, :cond_2

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    return v2
.end method

.method setConstantData(ILjava/lang/Object;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "data"    # Ljava/lang/Object;

    .line 352
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsConstantData:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/UintMap;->put(ILjava/lang/Object;)V

    .line 353
    return-void
.end method

.method write([BI)I
    .locals 3
    .param p1, "data"    # [B
    .param p2, "offset"    # I

    .line 37
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTopIndex:I

    int-to-short v0, v0

    invoke-static {v0, p1, p2}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result p2

    .line 38
    iget-object v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsPool:[B

    const/4 v1, 0x0

    iget v2, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 39
    iget v0, p0, Lorg/mozilla/classfile/ConstantPool;->itsTop:I

    add-int/2addr p2, v0

    .line 40
    return p2
.end method
