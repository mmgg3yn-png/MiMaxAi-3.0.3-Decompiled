.class public Lorg/mozilla/classfile/ClassFileWriter;
.super Ljava/lang/Object;
.source "ClassFileWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/classfile/ClassFileWriter$MHandle;,
        Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;,
        Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;,
        Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;
    }
.end annotation


# static fields
.field public static final ACC_ABSTRACT:S = 0x400s

.field public static final ACC_FINAL:S = 0x10s

.field public static final ACC_NATIVE:S = 0x100s

.field public static final ACC_PRIVATE:S = 0x2s

.field public static final ACC_PROTECTED:S = 0x4s

.field public static final ACC_PUBLIC:S = 0x1s

.field public static final ACC_STATIC:S = 0x8s

.field public static final ACC_SUPER:S = 0x20s

.field public static final ACC_SYNCHRONIZED:S = 0x20s

.field public static final ACC_TRANSIENT:S = 0x80s

.field public static final ACC_VOLATILE:S = 0x40s

.field private static final DEBUGCODE:Z = false

.field private static final DEBUGLABELS:Z = false

.field private static final DEBUGSTACK:Z = false

.field private static final ExceptionTableSize:I = 0x4

.field private static final FileHeaderConstant:I = -0x35014542

.field private static final GenerateStackMap:Z

.field private static final LineNumberTableSize:I = 0x10

.field private static final MIN_FIXUP_TABLE_SIZE:I = 0x28

.field private static final MIN_LABEL_TABLE_SIZE:I = 0x20

.field private static final MajorVersion:I

.field private static final MinorVersion:I

.field private static final SuperBlockStartsSize:I = 0x4


# instance fields
.field private generatedClassName:Ljava/lang/String;

.field private itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

.field private itsBootstrapMethodsLength:I

.field private itsCodeBuffer:[B

.field private itsCodeBufferTop:I

.field private itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

.field private itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

.field private itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

.field private itsExceptionTableTop:I

.field private itsFields:Lorg/mozilla/javascript/ObjArray;

.field private itsFixupTable:[J

.field private itsFixupTableTop:I

.field private itsFlags:S

.field private itsInterfaces:Lorg/mozilla/javascript/ObjArray;

.field private itsJumpFroms:Lorg/mozilla/javascript/UintMap;

.field private itsLabelTable:[I

.field private itsLabelTableTop:I

.field private itsLineNumberTable:[I

.field private itsLineNumberTableTop:I

.field private itsMaxLocals:S

.field private itsMaxStack:S

.field private itsMethods:Lorg/mozilla/javascript/ObjArray;

.field private itsSourceFileNameIndex:S

.field private itsStackTop:S

.field private itsSuperBlockStarts:[I

.field private itsSuperBlockStartsTop:I

.field private itsSuperClassIndex:S

.field private itsThisClassIndex:S

.field private itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

.field private tmpCharBuffer:[C


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 4370
    const/4 v0, 0x0

    .line 4371
    .local v0, "is":Ljava/io/InputStream;
    const/16 v1, 0x30

    .local v1, "major":I
    const/4 v2, 0x0

    .line 4373
    .local v2, "minor":I
    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x32

    :try_start_0
    const-class v6, Lorg/mozilla/classfile/ClassFileWriter;

    const-string v7, "ClassFileWriter.class"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    move-object v0, v6

    .line 4374
    if-nez v0, :cond_0

    .line 4375
    const-string v6, "org/mozilla/classfile/ClassFileWriter.class"

    .line 4376
    invoke-static {v6}, Ljava/lang/ClassLoader;->getSystemResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    move-object v0, v6

    .line 4379
    :cond_0
    const/16 v6, 0x8

    new-array v7, v6, [B

    .line 4382
    .local v7, "header":[B
    const/4 v8, 0x0

    .line 4383
    .local v8, "read":I
    :goto_0
    if-ge v8, v6, :cond_2

    .line 4384
    rsub-int/lit8 v9, v8, 0x8

    invoke-virtual {v0, v7, v8, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    .line 4385
    .local v9, "c":I
    if-ltz v9, :cond_1

    .line 4386
    add-int/2addr v8, v9

    .line 4387
    .end local v9    # "c":I
    goto :goto_0

    .line 4385
    .restart local v9    # "c":I
    :cond_1
    new-instance v6, Ljava/io/IOException;

    invoke-direct {v6}, Ljava/io/IOException;-><init>()V

    .end local v0    # "is":Ljava/io/InputStream;
    .end local v1    # "major":I
    .end local v2    # "minor":I
    throw v6

    .line 4388
    .end local v9    # "c":I
    .restart local v0    # "is":Ljava/io/InputStream;
    .restart local v1    # "major":I
    .restart local v2    # "minor":I
    :cond_2
    const/4 v9, 0x4

    aget-byte v9, v7, v9

    shl-int/2addr v9, v6

    const/4 v10, 0x5

    aget-byte v10, v7, v10

    and-int/lit16 v10, v10, 0xff

    or-int v2, v9, v10

    .line 4389
    const/4 v9, 0x6

    aget-byte v9, v7, v9

    shl-int/lit8 v6, v9, 0x8

    const/4 v9, 0x7

    aget-byte v9, v7, v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v9, v9, 0xff

    or-int v1, v6, v9

    .line 4393
    .end local v7    # "header":[B
    .end local v8    # "read":I
    sput v2, Lorg/mozilla/classfile/ClassFileWriter;->MinorVersion:I

    .line 4394
    sput v1, Lorg/mozilla/classfile/ClassFileWriter;->MajorVersion:I

    .line 4395
    if-lt v1, v5, :cond_3

    goto :goto_1

    :cond_3
    move v3, v4

    :goto_1
    sput-boolean v3, Lorg/mozilla/classfile/ClassFileWriter;->GenerateStackMap:Z

    .line 4396
    if-eqz v0, :cond_7

    .line 4398
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_5

    .line 4393
    :catchall_0
    move-exception v6

    sput v2, Lorg/mozilla/classfile/ClassFileWriter;->MinorVersion:I

    .line 4394
    sput v1, Lorg/mozilla/classfile/ClassFileWriter;->MajorVersion:I

    .line 4395
    if-lt v1, v5, :cond_4

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    sput-boolean v3, Lorg/mozilla/classfile/ClassFileWriter;->GenerateStackMap:Z

    .line 4396
    if-eqz v0, :cond_5

    .line 4398
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 4400
    goto :goto_3

    .line 4399
    :catch_0
    move-exception v3

    .line 4402
    :cond_5
    :goto_3
    throw v6

    .line 4390
    :catch_1
    move-exception v6

    .line 4393
    sput v2, Lorg/mozilla/classfile/ClassFileWriter;->MinorVersion:I

    .line 4394
    sput v1, Lorg/mozilla/classfile/ClassFileWriter;->MajorVersion:I

    .line 4395
    if-lt v1, v5, :cond_6

    goto :goto_4

    :cond_6
    move v3, v4

    :goto_4
    sput-boolean v3, Lorg/mozilla/classfile/ClassFileWriter;->GenerateStackMap:Z

    .line 4396
    if-eqz v0, :cond_7

    .line 4398
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 4400
    :goto_5
    goto :goto_6

    .line 4399
    :catch_2
    move-exception v3

    goto :goto_5

    .line 4403
    .end local v0    # "is":Ljava/io/InputStream;
    .end local v1    # "major":I
    .end local v2    # "minor":I
    :cond_7
    :goto_6
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "superClassName"    # Ljava/lang/String;
    .param p3, "sourceFileName"    # Ljava/lang/String;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4342
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    .line 4343
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    .line 4350
    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    .line 4486
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    .line 4497
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    .line 4498
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    .line 4499
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsInterfaces:Lorg/mozilla/javascript/ObjArray;

    .line 4516
    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethodsLength:I

    .line 4518
    const/16 v0, 0x40

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->tmpCharBuffer:[C

    .line 50
    iput-object p1, p0, Lorg/mozilla/classfile/ClassFileWriter;->generatedClassName:Ljava/lang/String;

    .line 51
    new-instance v0, Lorg/mozilla/classfile/ConstantPool;

    invoke-direct {v0, p0}, Lorg/mozilla/classfile/ConstantPool;-><init>(Lorg/mozilla/classfile/ClassFileWriter;)V

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 52
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v0

    iput-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsThisClassIndex:S

    .line 53
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p2}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v0

    iput-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperClassIndex:S

    .line 54
    if-eqz p3, :cond_0

    .line 55
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p3}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    iput-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSourceFileNameIndex:S

    .line 59
    :cond_0
    const/16 v0, 0x21

    iput-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFlags:S

    .line 60
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/classfile/ClassFileWriter;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    return v0
.end method

.method static synthetic access$100(Lorg/mozilla/classfile/ClassFileWriter;)[I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    invoke-direct {p0}, Lorg/mozilla/classfile/ClassFileWriter;->createInitialLocals()[I

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000(Lorg/mozilla/classfile/ClassFileWriter;)S
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsThisClassIndex:S

    return v0
.end method

.method static synthetic access$1100(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;

    .line 25
    invoke-static {p0}, Lorg/mozilla/classfile/ClassFileWriter;->descriptorToInternalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1200(IZ)I
    .locals 1
    .param p0, "x0"    # I
    .param p1, "x1"    # Z

    .line 25
    invoke-static {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->opcodeLength(IZ)I

    move-result v0

    return v0
.end method

.method static synthetic access$1300(Lorg/mozilla/classfile/ClassFileWriter;)S
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxLocals:S

    return v0
.end method

.method static synthetic access$1400(Lorg/mozilla/classfile/ClassFileWriter;)S
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    return v0
.end method

.method static synthetic access$200(Lorg/mozilla/classfile/ClassFileWriter;)[I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    return-object v0
.end method

.method static synthetic access$300(Lorg/mozilla/classfile/ClassFileWriter;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    return v0
.end method

.method static synthetic access$400(Lorg/mozilla/classfile/ClassFileWriter;)[B
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    return-object v0
.end method

.method static synthetic access$500(Lorg/mozilla/classfile/ClassFileWriter;)Lorg/mozilla/classfile/ConstantPool;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    return-object v0
.end method

.method static synthetic access$600(Lorg/mozilla/classfile/ClassFileWriter;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    return v0
.end method

.method static synthetic access$610(Lorg/mozilla/classfile/ClassFileWriter;)I
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    return v0
.end method

.method static synthetic access$700(Lorg/mozilla/classfile/ClassFileWriter;)[Lorg/mozilla/classfile/ExceptionTableEntry;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 25
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    return-object v0
.end method

.method static synthetic access$800(I)C
    .locals 1
    .param p0, "x0"    # I

    .line 25
    invoke-static {p0}, Lorg/mozilla/classfile/ClassFileWriter;->arrayTypeToName(I)C

    move-result v0

    return v0
.end method

.method static synthetic access$900(Ljava/lang/String;)I
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;

    .line 25
    invoke-static {p0}, Lorg/mozilla/classfile/ClassFileWriter;->sizeOfParameters(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private addLabelFixup(II)V
    .locals 6
    .param p1, "label"    # I
    .param p2, "fixupSite"    # I

    .line 1245
    if-gez p1, :cond_4

    .line 1246
    const v0, 0x7fffffff

    and-int/2addr p1, v0

    .line 1247
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTableTop:I

    if-ge p1, v0, :cond_3

    .line 1248
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTableTop:I

    .line 1249
    .local v0, "top":I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    array-length v1, v1

    if-ne v0, v1, :cond_2

    .line 1250
    :cond_0
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    if-nez v1, :cond_1

    .line 1251
    const/16 v1, 0x28

    new-array v1, v1, [J

    iput-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    goto :goto_0

    .line 1253
    :cond_1
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [J

    .line 1254
    .local v1, "tmp":[J
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1255
    iput-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    .line 1258
    .end local v1    # "tmp":[J
    :cond_2
    :goto_0
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTableTop:I

    .line 1259
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    int-to-long v2, p1

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    int-to-long v4, p2

    or-long/2addr v2, v4

    aput-wide v2, v1, v0

    .line 1260
    return-void

    .line 1247
    .end local v0    # "top":I
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad label"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1245
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad label, no biscuit"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private addReservedCodeSpace(I)I
    .locals 6
    .param p1, "size"    # I

    .line 1325
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    if-eqz v0, :cond_2

    .line 1326
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    .line 1327
    .local v0, "oldTop":I
    add-int v1, v0, p1

    .line 1328
    .local v1, "newTop":I
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    array-length v2, v2

    if-le v1, v2, :cond_1

    .line 1329
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    .line 1330
    .local v2, "newSize":I
    if-le v1, v2, :cond_0

    .line 1331
    move v2, v1

    .line 1333
    :cond_0
    new-array v3, v2, [B

    .line 1334
    .local v3, "tmp":[B
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    const/4 v5, 0x0

    invoke-static {v4, v5, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1335
    iput-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    .line 1337
    .end local v2    # "newSize":I
    .end local v3    # "tmp":[B
    :cond_1
    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    .line 1338
    return v0

    .line 1325
    .end local v0    # "oldTop":I
    .end local v1    # "newTop":I
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No method to add to"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private addSuperBlockStart(I)V
    .locals 4
    .param p1, "pc"    # I

    .line 4297
    sget-boolean v0, Lorg/mozilla/classfile/ClassFileWriter;->GenerateStackMap:Z

    if-eqz v0, :cond_2

    .line 4298
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    if-nez v0, :cond_0

    .line 4299
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    goto :goto_0

    .line 4300
    :cond_0
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    array-length v0, v0

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    if-ne v0, v1, :cond_1

    .line 4301
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    .line 4302
    .local v0, "tmp":[I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4303
    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    .line 4305
    .end local v0    # "tmp":[I
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    aput p1, v0, v1

    .line 4307
    :cond_2
    return-void
.end method

.method private addToCodeBuffer(I)V
    .locals 3
    .param p1, "b"    # I

    .line 1315
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addReservedCodeSpace(I)I

    move-result v0

    .line 1316
    .local v0, "N":I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    int-to-byte v2, p1

    aput-byte v2, v1, v0

    .line 1317
    return-void
.end method

.method private addToCodeInt16(I)V
    .locals 2
    .param p1, "value"    # I

    .line 1320
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addReservedCodeSpace(I)I

    move-result v0

    .line 1321
    .local v0, "N":I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    invoke-static {p1, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    .line 1322
    return-void
.end method

.method private static arrayTypeToName(I)C
    .locals 2
    .param p0, "type"    # I

    .line 2573
    packed-switch p0, :pswitch_data_0

    .line 2591
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bad operand"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2589
    :pswitch_0
    const/16 v0, 0x4a

    return v0

    .line 2587
    :pswitch_1
    const/16 v0, 0x49

    return v0

    .line 2585
    :pswitch_2
    const/16 v0, 0x53

    return v0

    .line 2583
    :pswitch_3
    const/16 v0, 0x42

    return v0

    .line 2581
    :pswitch_4
    const/16 v0, 0x44

    return v0

    .line 2579
    :pswitch_5
    const/16 v0, 0x46

    return v0

    .line 2577
    :pswitch_6
    const/16 v0, 0x43

    return v0

    .line 2575
    :pswitch_7
    const/16 v0, 0x5a

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x4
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

.method private static badStack(I)V
    .locals 2
    .param p0, "value"    # I

    .line 2822
    if-gez p0, :cond_0

    .line 2823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Stack underflow: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    goto :goto_0

    .line 2825
    .end local v0    # "s":Ljava/lang/String;
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Too big stack: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2827
    .restart local v0    # "s":Ljava/lang/String;
    :goto_0
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static bytecodeStr(I)Ljava/lang/String;
    .locals 1
    .param p0, "code"    # I

    .line 4275
    const-string v0, ""

    return-object v0
.end method

.method private static classDescriptorToInternalName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "descriptor"    # Ljava/lang/String;

    .line 2601
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static classNameToSignature(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "name"    # Ljava/lang/String;

    .line 112
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 113
    .local v0, "nameLength":I
    add-int/lit8 v1, v0, 0x1

    .line 114
    .local v1, "colonPos":I
    add-int/lit8 v2, v1, 0x1

    new-array v2, v2, [C

    .line 115
    .local v2, "buf":[C
    const/16 v3, 0x4c

    const/4 v4, 0x0

    aput-char v3, v2, v4

    .line 116
    const/16 v3, 0x3b

    aput-char v3, v2, v1

    .line 117
    const/4 v3, 0x1

    invoke-virtual {p0, v4, v0, v2, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 118
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_0
    if-eq v3, v1, :cond_1

    .line 119
    aget-char v5, v2, v3

    const/16 v6, 0x2e

    if-ne v5, v6, :cond_0

    .line 120
    const/16 v5, 0x2f

    aput-char v5, v2, v3

    .line 118
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 123
    .end local v3    # "i":I
    :cond_1
    new-instance v3, Ljava/lang/String;

    add-int/lit8 v5, v1, 0x1

    invoke-direct {v3, v2, v4, v5}, Ljava/lang/String;-><init>([CII)V

    return-object v3
.end method

.method private createInitialLocals()[I
    .locals 10

    .line 2636
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxLocals:S

    new-array v0, v0, [I

    .line 2637
    .local v0, "initialLocals":[I
    const/4 v1, 0x0

    .line 2642
    .local v1, "localsTop":I
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileMethod;->getFlags()S

    move-result v2

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_1

    .line 2643
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileMethod;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "<init>"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2644
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "localsTop":I
    .local v2, "localsTop":I
    const/4 v3, 0x6

    aput v3, v0, v1

    move v1, v2

    goto :goto_0

    .line 2646
    .end local v2    # "localsTop":I
    .restart local v1    # "localsTop":I
    :cond_0
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "localsTop":I
    .restart local v2    # "localsTop":I
    iget-short v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsThisClassIndex:S

    invoke-static {v3}, Lorg/mozilla/classfile/TypeInfo;->OBJECT(I)I

    move-result v3

    aput v3, v0, v1

    move v1, v2

    .line 2651
    .end local v2    # "localsTop":I
    .restart local v1    # "localsTop":I
    :cond_1
    :goto_0
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileMethod;->getType()Ljava/lang/String;

    move-result-object v2

    .line 2652
    .local v2, "type":Ljava/lang/String;
    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 2653
    .local v3, "lParenIndex":I
    const/16 v4, 0x29

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 2654
    .local v4, "rParenIndex":I
    if-nez v3, :cond_4

    if-ltz v4, :cond_4

    .line 2657
    add-int/lit8 v5, v3, 0x1

    .line 2658
    .local v5, "start":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 2659
    .local v6, "paramType":Ljava/lang/StringBuilder;
    :goto_1
    if-ge v5, v4, :cond_3

    .line 2660
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sparse-switch v7, :sswitch_data_0

    goto :goto_2

    .line 2679
    :sswitch_0
    const/16 v7, 0x5b

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2680
    add-int/lit8 v5, v5, 0x1

    .line 2681
    goto :goto_1

    .line 2673
    :sswitch_1
    const/16 v7, 0x3b

    invoke-virtual {v2, v7, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    .line 2674
    .local v7, "end":I
    invoke-virtual {v2, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 2675
    .local v8, "name":Ljava/lang/String;
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2676
    move v5, v7

    .line 2677
    goto :goto_2

    .line 2669
    .end local v7    # "end":I
    .end local v8    # "name":Ljava/lang/String;
    :sswitch_2
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2670
    add-int/lit8 v5, v5, 0x1

    .line 2671
    nop

    .line 2683
    :goto_2
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/mozilla/classfile/ClassFileWriter;->descriptorToInternalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2684
    .local v7, "internalType":Ljava/lang/String;
    iget-object v8, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-static {v7, v8}, Lorg/mozilla/classfile/TypeInfo;->fromType(Ljava/lang/String;Lorg/mozilla/classfile/ConstantPool;)I

    move-result v8

    .line 2685
    .local v8, "typeInfo":I
    add-int/lit8 v9, v1, 0x1

    .end local v1    # "localsTop":I
    .local v9, "localsTop":I
    aput v8, v0, v1

    .line 2686
    invoke-static {v8}, Lorg/mozilla/classfile/TypeInfo;->isTwoWords(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2687
    add-int/lit8 v9, v9, 0x1

    move v1, v9

    goto :goto_3

    .line 2686
    :cond_2
    move v1, v9

    .line 2689
    .end local v9    # "localsTop":I
    .restart local v1    # "localsTop":I
    :goto_3
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2690
    .end local v7    # "internalType":Ljava/lang/String;
    .end local v8    # "typeInfo":I
    goto :goto_1

    .line 2691
    :cond_3
    return-object v0

    .line 2655
    .end local v5    # "start":I
    .end local v6    # "paramType":Ljava/lang/StringBuilder;
    :cond_4
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "bad method type"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    :sswitch_data_0
    .sparse-switch
        0x42 -> :sswitch_2
        0x43 -> :sswitch_2
        0x44 -> :sswitch_2
        0x46 -> :sswitch_2
        0x49 -> :sswitch_2
        0x4a -> :sswitch_2
        0x4c -> :sswitch_1
        0x53 -> :sswitch_2
        0x5a -> :sswitch_2
        0x5b -> :sswitch_0
    .end sparse-switch
.end method

.method private static descriptorToInternalName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "descriptor"    # Ljava/lang/String;

    .line 2610
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 2625
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad descriptor:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2623
    :sswitch_0
    invoke-static {p0}, Lorg/mozilla/classfile/ClassFileWriter;->classDescriptorToInternalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2621
    :sswitch_1
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x42 -> :sswitch_1
        0x43 -> :sswitch_1
        0x44 -> :sswitch_1
        0x46 -> :sswitch_1
        0x49 -> :sswitch_1
        0x4a -> :sswitch_1
        0x4c -> :sswitch_0
        0x53 -> :sswitch_1
        0x56 -> :sswitch_1
        0x5a -> :sswitch_1
        0x5b -> :sswitch_1
    .end sparse-switch
.end method

.method private finalizeSuperBlockStarts()V
    .locals 5

    .line 4316
    sget-boolean v0, Lorg/mozilla/classfile/ClassFileWriter;->GenerateStackMap:Z

    if-eqz v0, :cond_4

    .line 4317
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    if-ge v0, v1, :cond_0

    .line 4318
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    aget-object v1, v1, v0

    .line 4319
    .local v1, "ete":Lorg/mozilla/classfile/ExceptionTableEntry;
    iget v2, v1, Lorg/mozilla/classfile/ExceptionTableEntry;->itsHandlerLabel:I

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->getLabelPC(I)I

    move-result v2

    .line 4320
    .local v2, "handlerPC":I
    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 4317
    .end local v1    # "ete":Lorg/mozilla/classfile/ExceptionTableEntry;
    .end local v2    # "handlerPC":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 4322
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/util/Arrays;->sort([III)V

    .line 4323
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    aget v0, v0, v2

    .line 4324
    .local v0, "prev":I
    const/4 v1, 0x1

    .line 4325
    .local v1, "copyTo":I
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_1
    iget v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    if-ge v2, v3, :cond_3

    .line 4326
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    aget v3, v3, v2

    .line 4327
    .local v3, "curr":I
    if-eq v0, v3, :cond_2

    .line 4328
    if-eq v1, v2, :cond_1

    .line 4329
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    aput v3, v4, v1

    .line 4331
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 4332
    move v0, v3

    .line 4325
    .end local v3    # "curr":I
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 4335
    .end local v2    # "i":I
    :cond_3
    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    .line 4336
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    add-int/lit8 v3, v1, -0x1

    aget v2, v2, v3

    iget v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    if-ne v2, v3, :cond_4

    .line 4337
    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    .line 4340
    .end local v0    # "prev":I
    .end local v1    # "copyTo":I
    :cond_4
    return-void
.end method

.method private fixLabelGotos()V
    .locals 10

    .line 1263
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    .line 1264
    .local v0, "codeBuffer":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTableTop:I

    if-ge v1, v2, :cond_2

    .line 1265
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTable:[J

    aget-wide v3, v2, v1

    .line 1266
    .local v3, "fixup":J
    const/16 v2, 0x20

    shr-long v5, v3, v2

    long-to-int v2, v5

    .line 1267
    .local v2, "label":I
    long-to-int v5, v3

    .line 1268
    .local v5, "fixupSite":I
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    aget v6, v6, v2

    .line 1269
    .local v6, "pc":I
    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    .line 1274
    invoke-direct {p0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 1275
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    add-int/lit8 v8, v5, -0x1

    invoke-virtual {v7, v6, v8}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 1276
    add-int/lit8 v7, v5, -0x1

    sub-int v7, v6, v7

    .line 1277
    .local v7, "offset":I
    int-to-short v8, v7

    if-ne v8, v7, :cond_0

    .line 1280
    shr-int/lit8 v8, v7, 0x8

    int-to-byte v8, v8

    aput-byte v8, v0, v5

    .line 1281
    add-int/lit8 v8, v5, 0x1

    int-to-byte v9, v7

    aput-byte v9, v0, v8

    .line 1264
    .end local v2    # "label":I
    .end local v3    # "fixup":J
    .end local v5    # "fixupSite":I
    .end local v6    # "pc":I
    .end local v7    # "offset":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1278
    .restart local v2    # "label":I
    .restart local v3    # "fixup":J
    .restart local v5    # "fixupSite":I
    .restart local v6    # "pc":I
    .restart local v7    # "offset":I
    :cond_0
    new-instance v8, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    const-string v9, "Program too complex: too big jump offset"

    invoke-direct {v8, v9}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 1271
    .end local v7    # "offset":I
    :cond_1
    new-instance v7, Ljava/lang/RuntimeException;

    const-string v8, "unlocated label"

    invoke-direct {v7, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 1283
    .end local v1    # "i":I
    .end local v2    # "label":I
    .end local v3    # "fixup":J
    .end local v5    # "fixupSite":I
    .end local v6    # "pc":I
    :cond_2
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTableTop:I

    .line 1284
    return-void
.end method

.method static getSlashedForm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 104
    const/16 v0, 0x2e

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getWriteSize()I
    .locals 4

    .line 2706
    const/4 v0, 0x0

    .line 2708
    .local v0, "size":I
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSourceFileNameIndex:S

    if-eqz v1, :cond_0

    .line 2709
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v2, "SourceFile"

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    .line 2712
    :cond_0
    add-int/lit8 v0, v0, 0x8

    .line 2713
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1}, Lorg/mozilla/classfile/ConstantPool;->getWriteSize()I

    move-result v1

    add-int/2addr v0, v1

    .line 2714
    add-int/lit8 v0, v0, 0x2

    .line 2715
    add-int/lit8 v0, v0, 0x2

    .line 2716
    add-int/lit8 v0, v0, 0x2

    .line 2717
    add-int/lit8 v0, v0, 0x2

    .line 2718
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsInterfaces:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 2720
    add-int/lit8 v0, v0, 0x2

    .line 2721
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2722
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/classfile/ClassFileField;

    move-object v3, v2

    check-cast v3, Lorg/mozilla/classfile/ClassFileField;

    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileField;->getWriteSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 2721
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2725
    .end local v1    # "i":I
    :cond_1
    add-int/lit8 v0, v0, 0x2

    .line 2726
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2727
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/classfile/ClassFileMethod;

    move-object v3, v2

    check-cast v3, Lorg/mozilla/classfile/ClassFileMethod;

    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileMethod;->getWriteSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 2726
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 2730
    .end local v1    # "i":I
    :cond_2
    add-int/lit8 v0, v0, 0x2

    .line 2731
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSourceFileNameIndex:S

    if-eqz v1, :cond_3

    .line 2732
    add-int/lit8 v0, v0, 0x2

    .line 2733
    add-int/lit8 v0, v0, 0x4

    .line 2734
    add-int/lit8 v0, v0, 0x2

    .line 2736
    :cond_3
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    if-eqz v1, :cond_4

    .line 2737
    add-int/lit8 v0, v0, 0x2

    .line 2738
    add-int/lit8 v0, v0, 0x4

    .line 2739
    add-int/lit8 v0, v0, 0x2

    .line 2740
    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethodsLength:I

    add-int/2addr v0, v1

    .line 2743
    :cond_4
    return v0
.end method

.method private static opcodeCount(I)I
    .locals 3
    .param p0, "opcode"    # I

    .line 3188
    packed-switch p0, :pswitch_data_0

    .line 3400
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad opcode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3398
    :pswitch_1
    const/4 v0, -0x1

    return v0

    .line 3394
    :pswitch_2
    const/4 v0, 0x2

    return v0

    .line 3390
    :pswitch_3
    const/4 v0, 0x1

    return v0

    .line 3340
    :pswitch_4
    const/4 v0, 0x0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_1
        :pswitch_1
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method private static opcodeLength(IZ)I
    .locals 3
    .param p0, "opcode"    # I
    .param p1, "wide"    # Z

    .line 2961
    const/4 v0, 0x5

    const/4 v1, 0x2

    const/4 v2, 0x3

    packed-switch p0, :pswitch_data_0

    .line 3183
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad opcode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3169
    :pswitch_1
    const/4 v0, 0x4

    return v0

    .line 3175
    :pswitch_2
    return v0

    .line 3166
    :pswitch_3
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    return v0

    .line 3129
    :pswitch_4
    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 3163
    :pswitch_5
    return v2

    .line 3117
    :pswitch_6
    return v1

    .line 3113
    :pswitch_7
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_2
        :pswitch_2
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_7
        :pswitch_7
        :pswitch_5
        :pswitch_5
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_1
        :pswitch_5
        :pswitch_5
        :pswitch_2
        :pswitch_2
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method static putInt16(I[BI)I
    .locals 2
    .param p0, "value"    # I
    .param p1, "array"    # [B
    .param p2, "offset"    # I

    .line 2942
    add-int/lit8 v0, p2, 0x0

    ushr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 2943
    add-int/lit8 v0, p2, 0x1

    int-to-byte v1, p0

    aput-byte v1, p1, v0

    .line 2944
    add-int/lit8 v0, p2, 0x2

    return v0
.end method

.method static putInt32(I[BI)I
    .locals 2
    .param p0, "value"    # I
    .param p1, "array"    # [B
    .param p2, "offset"    # I

    .line 2948
    add-int/lit8 v0, p2, 0x0

    ushr-int/lit8 v1, p0, 0x18

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 2949
    add-int/lit8 v0, p2, 0x1

    ushr-int/lit8 v1, p0, 0x10

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 2950
    add-int/lit8 v0, p2, 0x2

    ushr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 2951
    add-int/lit8 v0, p2, 0x3

    int-to-byte v1, p0

    aput-byte v1, p1, v0

    .line 2952
    add-int/lit8 v0, p2, 0x4

    return v0
.end method

.method static putInt64(J[BI)I
    .locals 2
    .param p0, "value"    # J
    .param p2, "array"    # [B
    .param p3, "offset"    # I

    .line 2816
    const/16 v0, 0x20

    ushr-long v0, p0, v0

    long-to-int v0, v0

    invoke-static {v0, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result p3

    .line 2817
    long-to-int v0, p0

    invoke-static {v0, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v0

    return v0
.end method

.method private static sizeOfParameters(Ljava/lang/String;)I
    .locals 9
    .param p0, "pString"    # Ljava/lang/String;

    .line 2839
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 2840
    .local v0, "length":I
    const/16 v1, 0x29

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 2841
    .local v1, "rightParenthesis":I
    const/4 v2, 0x3

    if-gt v2, v0, :cond_4

    .line 2842
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x28

    if-ne v2, v3, :cond_4

    const/4 v2, 0x1

    if-gt v2, v1, :cond_4

    add-int/lit8 v3, v1, 0x1

    if-ge v3, v0, :cond_4

    .line 2845
    const/4 v3, 0x1

    .line 2846
    .local v3, "ok":Z
    const/4 v4, 0x1

    .line 2847
    .local v4, "index":I
    const/4 v5, 0x0

    .line 2848
    .local v5, "stackDiff":I
    const/4 v6, 0x0

    .line 2850
    .local v6, "count":I
    :goto_0
    if-eq v4, v1, :cond_3

    .line 2851
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sparse-switch v7, :sswitch_data_0

    .line 2853
    const/4 v3, 0x0

    .line 2854
    goto :goto_3

    .line 2870
    :sswitch_0
    add-int/lit8 v4, v4, 0x1

    .line 2871
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 2872
    .local v7, "c":I
    :goto_1
    const/16 v8, 0x5b

    if-ne v7, v8, :cond_0

    .line 2873
    add-int/lit8 v4, v4, 0x1

    .line 2874
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    goto :goto_1

    .line 2876
    :cond_0
    sparse-switch v7, :sswitch_data_1

    .line 2878
    const/4 v3, 0x0

    .line 2879
    goto :goto_3

    .line 2888
    :sswitch_1
    add-int/lit8 v5, v5, -0x1

    .line 2889
    add-int/lit8 v6, v6, 0x1

    .line 2890
    add-int/lit8 v4, v4, 0x1

    .line 2891
    goto :goto_0

    .line 2898
    .end local v7    # "c":I
    :sswitch_2
    add-int/lit8 v5, v5, -0x1

    .line 2899
    add-int/lit8 v6, v6, 0x1

    .line 2900
    add-int/2addr v4, v2

    .line 2901
    const/16 v7, 0x3b

    invoke-virtual {p0, v7, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 2902
    .local v7, "semicolon":I
    add-int/lit8 v8, v4, 0x1

    if-gt v8, v7, :cond_2

    if-lt v7, v1, :cond_1

    goto :goto_2

    .line 2906
    :cond_1
    add-int/lit8 v4, v7, 0x1

    .line 2907
    goto :goto_0

    .line 2903
    :cond_2
    :goto_2
    const/4 v3, 0x0

    .line 2904
    goto :goto_3

    .line 2857
    .end local v7    # "semicolon":I
    :sswitch_3
    add-int/lit8 v5, v5, -0x1

    .line 2865
    :sswitch_4
    add-int/lit8 v5, v5, -0x1

    .line 2866
    add-int/lit8 v6, v6, 0x1

    .line 2867
    add-int/lit8 v4, v4, 0x1

    .line 2868
    goto :goto_0

    .line 2911
    :cond_3
    :goto_3
    if-eqz v3, :cond_4

    .line 2912
    add-int/lit8 v7, v1, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sparse-switch v7, :sswitch_data_2

    .line 2914
    const/4 v3, 0x0

    .line 2915
    goto :goto_4

    .line 2918
    :sswitch_5
    add-int/lit8 v5, v5, 0x1

    .line 2928
    :sswitch_6
    add-int/2addr v5, v2

    .line 2933
    :goto_4
    :sswitch_7
    if-eqz v3, :cond_4

    .line 2934
    shl-int/lit8 v2, v6, 0x10

    const v7, 0xffff

    and-int/2addr v7, v5

    or-int/2addr v2, v7

    return v2

    .line 2938
    .end local v3    # "ok":Z
    .end local v4    # "index":I
    .end local v5    # "stackDiff":I
    .end local v6    # "count":I
    :cond_4
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bad parameter signature: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :sswitch_data_0
    .sparse-switch
        0x42 -> :sswitch_4
        0x43 -> :sswitch_4
        0x44 -> :sswitch_3
        0x46 -> :sswitch_4
        0x49 -> :sswitch_4
        0x4a -> :sswitch_3
        0x4c -> :sswitch_2
        0x53 -> :sswitch_4
        0x5a -> :sswitch_4
        0x5b -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x42 -> :sswitch_1
        0x43 -> :sswitch_1
        0x44 -> :sswitch_1
        0x46 -> :sswitch_1
        0x49 -> :sswitch_1
        0x4a -> :sswitch_1
        0x4c -> :sswitch_2
        0x53 -> :sswitch_1
        0x5a -> :sswitch_1
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x42 -> :sswitch_6
        0x43 -> :sswitch_6
        0x44 -> :sswitch_5
        0x46 -> :sswitch_6
        0x49 -> :sswitch_6
        0x4a -> :sswitch_5
        0x4c -> :sswitch_6
        0x53 -> :sswitch_6
        0x56 -> :sswitch_7
        0x5a -> :sswitch_6
        0x5b -> :sswitch_6
    .end sparse-switch
.end method

.method private static stackChange(I)I
    .locals 3
    .param p0, "opcode"    # I

    .line 3407
    packed-switch p0, :pswitch_data_0

    .line 3627
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad opcode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3410
    :pswitch_1
    const/4 v0, -0x4

    return v0

    .line 3421
    :pswitch_2
    const/4 v0, -0x3

    return v0

    .line 3457
    :pswitch_3
    const/4 v0, -0x2

    return v0

    .line 3527
    :pswitch_4
    const/4 v0, -0x1

    return v0

    .line 3625
    :pswitch_5
    const/4 v0, 0x2

    return v0

    .line 3605
    :pswitch_6
    const/4 v0, 0x1

    return v0

    .line 3562
    :pswitch_7
    const/4 v0, 0x0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_7
        :pswitch_4
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_7
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_6
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_7
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_2
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_2
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_4
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_6
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method private xop(III)V
    .locals 1
    .param p1, "shortOp"    # I
    .param p2, "op"    # I
    .param p3, "local"    # I

    .line 1090
    packed-switch p3, :pswitch_data_0

    .line 1104
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    goto :goto_0

    .line 1101
    :pswitch_0
    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1102
    goto :goto_0

    .line 1098
    :pswitch_1
    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1099
    goto :goto_0

    .line 1095
    :pswitch_2
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1096
    goto :goto_0

    .line 1092
    :pswitch_3
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1093
    nop

    .line 1106
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public acquireLabel()I
    .locals 4

    .line 1199
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTableTop:I

    .line 1200
    .local v0, "top":I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    array-length v1, v1

    if-ne v0, v1, :cond_2

    .line 1201
    :cond_0
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    if-nez v1, :cond_1

    .line 1202
    const/16 v1, 0x20

    new-array v1, v1, [I

    iput-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    goto :goto_0

    .line 1204
    :cond_1
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [I

    .line 1205
    .local v1, "tmp":[I
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1206
    iput-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    .line 1209
    .end local v1    # "tmp":[I
    :cond_2
    :goto_0
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTableTop:I

    .line 1210
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    .line 1211
    const/high16 v1, -0x80000000

    or-int/2addr v1, v0

    return v1
.end method

.method public add(I)V
    .locals 2
    .param p1, "theOpCode"    # I

    .line 419
    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->opcodeCount(I)I

    move-result v0

    if-nez v0, :cond_4

    .line 420
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 421
    .local v0, "newStack":I
    if-ltz v0, :cond_0

    const/16 v1, 0x7fff

    if-ge v1, v0, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 423
    :cond_1
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 424
    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 425
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v1, :cond_2

    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 429
    :cond_2
    const/16 v1, 0xbf

    if-ne p1, v1, :cond_3

    .line 430
    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 432
    :cond_3
    return-void

    .line 419
    .end local v0    # "newStack":I
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unexpected operands"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public add(II)V
    .locals 5
    .param p1, "theOpCode"    # I
    .param p2, "theOperand"    # I

    .line 445
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 446
    .local v0, "newStack":I
    if-ltz v0, :cond_0

    const/16 v1, 0x7fff

    if-ge v1, v0, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 448
    :cond_1
    const-string v1, "out of range index"

    const/16 v2, 0x100

    const/high16 v3, 0x10000

    sparse-switch p1, :sswitch_data_0

    .line 583
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unexpected opcode for 1 operand"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 525
    :sswitch_0
    if-ltz p2, :cond_2

    if-ge p2, v2, :cond_2

    .line 527
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 528
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 529
    goto/16 :goto_4

    .line 526
    :cond_2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 533
    :sswitch_1
    if-ltz p2, :cond_3

    if-ge p2, v3, :cond_3

    .line 535
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 536
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 537
    goto/16 :goto_4

    .line 534
    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "out of range field"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 453
    :sswitch_2
    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    add-int/lit8 v1, v1, 0x3

    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 473
    :sswitch_3
    const/high16 v1, -0x80000000

    and-int v2, p2, v1

    if-eq v2, v1, :cond_5

    .line 474
    if-ltz p2, :cond_4

    const v2, 0xffff

    if-gt p2, v2, :cond_4

    goto :goto_0

    .line 475
    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Bad label for branch"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 477
    :cond_5
    :goto_0
    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    .line 478
    .local v2, "branchPC":I
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 479
    and-int v3, p2, v1

    if-eq v3, v1, :cond_6

    .line 481
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 482
    add-int v1, p2, v2

    .line 483
    .local v1, "target":I
    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 484
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v3, v1, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 485
    .end local v1    # "target":I
    goto :goto_1

    .line 486
    :cond_6
    invoke-virtual {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->getLabelPC(I)I

    move-result v1

    .line 497
    .local v1, "targetPC":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_7

    .line 498
    sub-int v3, v1, v2

    .line 499
    .local v3, "offset":I
    invoke-direct {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 500
    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 501
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v4, v1, v2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 502
    .end local v3    # "offset":I
    goto :goto_1

    .line 503
    :cond_7
    add-int/lit8 v3, v2, 0x1

    invoke-direct {p0, p2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addLabelFixup(II)V

    .line 504
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 508
    .end local v1    # "targetPC":I
    .end local v2    # "branchPC":I
    :goto_1
    goto/16 :goto_4

    .line 570
    :sswitch_4
    if-ltz p2, :cond_9

    if-le v3, p2, :cond_9

    .line 572
    if-lt p2, v2, :cond_8

    .line 573
    const/16 v1, 0xc4

    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 574
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 575
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    goto :goto_4

    .line 577
    :cond_8
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 578
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 580
    goto :goto_4

    .line 571
    :cond_9
    new-instance v1, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    const-string v2, "out of range variable"

    invoke-direct {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 542
    :sswitch_5
    if-ltz p2, :cond_d

    if-ge p2, v3, :cond_d

    .line 544
    const/16 v1, 0x13

    if-ge p2, v2, :cond_b

    if-eq p1, v1, :cond_b

    const/16 v2, 0x14

    if-ne p1, v2, :cond_a

    goto :goto_2

    .line 554
    :cond_a
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 555
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 557
    goto :goto_4

    .line 547
    :cond_b
    :goto_2
    const/16 v2, 0x12

    if-ne p1, v2, :cond_c

    .line 548
    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    goto :goto_3

    .line 550
    :cond_c
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 552
    :goto_3
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    goto :goto_4

    .line 543
    :cond_d
    new-instance v2, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    invoke-direct {v2, v1}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 518
    :sswitch_6
    int-to-short v1, p2

    if-ne v1, p2, :cond_e

    .line 520
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 521
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 522
    goto :goto_4

    .line 519
    :cond_e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "out of range short"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 511
    :sswitch_7
    int-to-byte v1, p2

    if-ne v1, p2, :cond_10

    .line 513
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 514
    int-to-byte v1, p2

    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 515
    nop

    .line 586
    :goto_4
    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 587
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v1, :cond_f

    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 591
    :cond_f
    return-void

    .line 512
    :cond_10
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "out of range byte"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_7
        0x11 -> :sswitch_6
        0x12 -> :sswitch_5
        0x13 -> :sswitch_5
        0x14 -> :sswitch_5
        0x15 -> :sswitch_4
        0x16 -> :sswitch_4
        0x17 -> :sswitch_4
        0x18 -> :sswitch_4
        0x19 -> :sswitch_4
        0x36 -> :sswitch_4
        0x37 -> :sswitch_4
        0x38 -> :sswitch_4
        0x39 -> :sswitch_4
        0x3a -> :sswitch_4
        0x99 -> :sswitch_3
        0x9a -> :sswitch_3
        0x9b -> :sswitch_3
        0x9c -> :sswitch_3
        0x9d -> :sswitch_3
        0x9e -> :sswitch_3
        0x9f -> :sswitch_3
        0xa0 -> :sswitch_3
        0xa1 -> :sswitch_3
        0xa2 -> :sswitch_3
        0xa3 -> :sswitch_3
        0xa4 -> :sswitch_3
        0xa5 -> :sswitch_3
        0xa6 -> :sswitch_3
        0xa7 -> :sswitch_2
        0xa8 -> :sswitch_3
        0xa9 -> :sswitch_4
        0xb4 -> :sswitch_1
        0xb5 -> :sswitch_1
        0xbc -> :sswitch_0
        0xc6 -> :sswitch_3
        0xc7 -> :sswitch_3
    .end sparse-switch
.end method

.method public add(III)V
    .locals 3
    .param p1, "theOpCode"    # I
    .param p2, "theOperand1"    # I
    .param p3, "theOperand2"    # I

    .line 677
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 678
    .local v0, "newStack":I
    if-ltz v0, :cond_0

    const/16 v1, 0x7fff

    if-ge v1, v0, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 680
    :cond_1
    const/high16 v1, 0x10000

    const/16 v2, 0x84

    if-ne p1, v2, :cond_6

    .line 681
    if-ltz p2, :cond_5

    if-le v1, p2, :cond_5

    .line 683
    if-ltz p3, :cond_4

    if-le v1, p3, :cond_4

    .line 686
    const/16 v1, 0xff

    if-gt p2, v1, :cond_3

    const/16 v1, 0x7f

    if-le p3, v1, :cond_2

    goto :goto_0

    .line 692
    :cond_2
    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 693
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 694
    invoke-direct {p0, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    goto :goto_1

    .line 687
    :cond_3
    :goto_0
    const/16 v1, 0xc4

    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 688
    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 689
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 690
    invoke-direct {p0, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    goto :goto_1

    .line 684
    :cond_4
    new-instance v1, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    const-string v2, "out of range increment"

    invoke-direct {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 682
    :cond_5
    new-instance v1, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    const-string v2, "out of range variable"

    invoke-direct {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 696
    :cond_6
    const/16 v2, 0xc5

    if-ne p1, v2, :cond_a

    .line 697
    if-ltz p2, :cond_9

    if-ge p2, v1, :cond_9

    .line 699
    if-ltz p3, :cond_8

    const/16 v1, 0x100

    if-ge p3, v1, :cond_8

    .line 702
    invoke-direct {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 703
    invoke-direct {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 704
    invoke-direct {p0, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 708
    :goto_1
    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 709
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v1, :cond_7

    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 713
    :cond_7
    return-void

    .line 700
    :cond_8
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "out of range dimensions"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 698
    :cond_9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "out of range index"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 706
    :cond_a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unexpected opcode for 2 operands"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public add(ILjava/lang/String;)V
    .locals 3
    .param p1, "theOpCode"    # I
    .param p2, "className"    # Ljava/lang/String;

    .line 719
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 720
    .local v0, "newStack":I
    if-ltz v0, :cond_0

    const/16 v1, 0x7fff

    if-ge v1, v0, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 721
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 734
    :pswitch_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "bad opcode for class reference"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 727
    :pswitch_1
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v1

    .line 728
    .local v1, "classIndex":S
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 729
    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 731
    .end local v1    # "classIndex":S
    nop

    .line 736
    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 737
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v1, :cond_2

    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 741
    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xbb
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "theOpCode"    # I
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "fieldName"    # Ljava/lang/String;
    .param p4, "fieldType"    # Ljava/lang/String;

    .line 755
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 756
    .local v0, "newStack":I
    const/4 v1, 0x0

    invoke-virtual {p4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 757
    .local v1, "fieldTypeChar":C
    const/16 v2, 0x4a

    if-eq v1, v2, :cond_1

    const/16 v2, 0x44

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x2

    .line 758
    .local v2, "fieldSize":I
    :goto_1
    packed-switch p1, :pswitch_data_0

    .line 768
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "bad opcode for field reference"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 765
    :pswitch_0
    sub-int/2addr v0, v2

    .line 766
    goto :goto_2

    .line 761
    :pswitch_1
    add-int/2addr v0, v2

    .line 762
    nop

    .line 770
    :goto_2
    if-ltz v0, :cond_2

    const/16 v3, 0x7fff

    if-ge v3, v0, :cond_3

    :cond_2
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 771
    :cond_3
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v3, p2, p3, p4}, Lorg/mozilla/classfile/ConstantPool;->addFieldRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v3

    .line 772
    .local v3, "fieldRefIndex":S
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 773
    invoke-direct {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 775
    int-to-short v4, v0

    iput-short v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 776
    iget-short v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v4, :cond_4

    int-to-short v4, v0

    iput-short v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 780
    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xb2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public addALoad(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1081
    const/16 v0, 0x2a

    const/16 v1, 0x19

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1082
    return-void
.end method

.method public addAStore(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1036
    const/16 v0, 0x4b

    const/16 v1, 0x3a

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1037
    return-void
.end method

.method public addDLoad(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1072
    const/16 v0, 0x26

    const/16 v1, 0x18

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1073
    return-void
.end method

.method public addDStore(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1027
    const/16 v0, 0x47

    const/16 v1, 0x39

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1028
    return-void
.end method

.method public addExceptionHandler(IIILjava/lang/String;)V
    .locals 6
    .param p1, "startLabel"    # I
    .param p2, "endLabel"    # I
    .param p3, "handlerLabel"    # I
    .param p4, "catchClassName"    # Ljava/lang/String;

    .line 1343
    const/high16 v0, -0x80000000

    and-int v1, p1, v0

    if-ne v1, v0, :cond_5

    .line 1345
    and-int v1, p2, v0

    if-ne v1, v0, :cond_4

    .line 1347
    and-int v1, p3, v0

    if-ne v1, v0, :cond_3

    .line 1355
    const/4 v0, 0x0

    if-nez p4, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 1356
    invoke-virtual {v1, p4}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v1

    :goto_0
    nop

    .line 1357
    .local v1, "catch_type_index":S
    new-instance v2, Lorg/mozilla/classfile/ExceptionTableEntry;

    invoke-direct {v2, p1, p2, p3, v1}, Lorg/mozilla/classfile/ExceptionTableEntry;-><init>(IIIS)V

    .line 1359
    .local v2, "newEntry":Lorg/mozilla/classfile/ExceptionTableEntry;
    iget v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    .line 1360
    .local v3, "N":I
    if-nez v3, :cond_1

    .line 1361
    const/4 v0, 0x4

    new-array v0, v0, [Lorg/mozilla/classfile/ExceptionTableEntry;

    iput-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    goto :goto_1

    .line 1362
    :cond_1
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    array-length v4, v4

    if-ne v3, v4, :cond_2

    .line 1363
    mul-int/lit8 v4, v3, 0x2

    new-array v4, v4, [Lorg/mozilla/classfile/ExceptionTableEntry;

    .line 1364
    .local v4, "tmp":[Lorg/mozilla/classfile/ExceptionTableEntry;
    iget-object v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    invoke-static {v5, v0, v4, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1365
    iput-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    .line 1367
    .end local v4    # "tmp":[Lorg/mozilla/classfile/ExceptionTableEntry;
    :cond_2
    :goto_1
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    aput-object v2, v0, v3

    .line 1368
    add-int/lit8 v0, v3, 0x1

    iput v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    .line 1369
    return-void

    .line 1348
    .end local v1    # "catch_type_index":S
    .end local v2    # "newEntry":Lorg/mozilla/classfile/ExceptionTableEntry;
    .end local v3    # "N":I
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad handlerLabel"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1346
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad endLabel"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1344
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad startLabel"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addFLoad(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1063
    const/16 v0, 0x22

    const/16 v1, 0x17

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1064
    return-void
.end method

.method public addFStore(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1018
    const/16 v0, 0x43

    const/16 v1, 0x38

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1019
    return-void
.end method

.method public addField(Ljava/lang/String;Ljava/lang/String;S)V
    .locals 4
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "flags"    # S

    .line 134
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 135
    .local v0, "fieldNameIndex":S
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 136
    .local v1, "typeIndex":S
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    new-instance v3, Lorg/mozilla/classfile/ClassFileField;

    invoke-direct {v3, v0, v1, p3}, Lorg/mozilla/classfile/ClassFileField;-><init>(SSS)V

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 137
    return-void
.end method

.method public addField(Ljava/lang/String;Ljava/lang/String;SD)V
    .locals 7
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "flags"    # S
    .param p4, "value"    # D

    .line 188
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 189
    .local v0, "fieldNameIndex":S
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 190
    .local v1, "typeIndex":S
    new-instance v2, Lorg/mozilla/classfile/ClassFileField;

    invoke-direct {v2, v0, v1, p3}, Lorg/mozilla/classfile/ClassFileField;-><init>(SSS)V

    .line 191
    .local v2, "field":Lorg/mozilla/classfile/ClassFileField;
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 192
    const-string v4, "ConstantValue"

    invoke-virtual {v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v3

    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 195
    invoke-virtual {v4, p4, p5}, Lorg/mozilla/classfile/ConstantPool;->addConstant(D)I

    move-result v4

    .line 191
    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-virtual {v2, v3, v5, v6, v4}, Lorg/mozilla/classfile/ClassFileField;->setAttributes(SSSI)V

    .line 196
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 197
    return-void
.end method

.method public addField(Ljava/lang/String;Ljava/lang/String;SI)V
    .locals 6
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "flags"    # S
    .param p4, "value"    # I

    .line 148
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 149
    .local v0, "fieldNameIndex":S
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 150
    .local v1, "typeIndex":S
    new-instance v2, Lorg/mozilla/classfile/ClassFileField;

    invoke-direct {v2, v0, v1, p3}, Lorg/mozilla/classfile/ClassFileField;-><init>(SSS)V

    .line 151
    .local v2, "field":Lorg/mozilla/classfile/ClassFileField;
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 152
    const-string v4, "ConstantValue"

    invoke-virtual {v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v3

    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 155
    invoke-virtual {v4, p4}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v4

    .line 151
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v5, v4}, Lorg/mozilla/classfile/ClassFileField;->setAttributes(SSSI)V

    .line 156
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 157
    return-void
.end method

.method public addField(Ljava/lang/String;Ljava/lang/String;SJ)V
    .locals 7
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "flags"    # S
    .param p4, "value"    # J

    .line 168
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 169
    .local v0, "fieldNameIndex":S
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 170
    .local v1, "typeIndex":S
    new-instance v2, Lorg/mozilla/classfile/ClassFileField;

    invoke-direct {v2, v0, v1, p3}, Lorg/mozilla/classfile/ClassFileField;-><init>(SSS)V

    .line 171
    .local v2, "field":Lorg/mozilla/classfile/ClassFileField;
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 172
    const-string v4, "ConstantValue"

    invoke-virtual {v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v3

    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 175
    invoke-virtual {v4, p4, p5}, Lorg/mozilla/classfile/ConstantPool;->addConstant(J)I

    move-result v4

    .line 171
    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-virtual {v2, v3, v5, v6, v4}, Lorg/mozilla/classfile/ClassFileField;->setAttributes(SSSI)V

    .line 176
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 177
    return-void
.end method

.method public addILoad(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1045
    const/16 v0, 0x1a

    const/16 v1, 0x15

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1046
    return-void
.end method

.method public addIStore(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1000
    const/16 v0, 0x3b

    const/16 v1, 0x36

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1001
    return-void
.end method

.method public addInterface(Ljava/lang/String;)V
    .locals 3
    .param p1, "interfaceName"    # Ljava/lang/String;

    .line 75
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addClass(Ljava/lang/String;)S

    move-result v0

    .line 76
    .local v0, "interfaceIndex":S
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsInterfaces:Lorg/mozilla/javascript/ObjArray;

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 77
    return-void
.end method

.method public addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "theOpCode"    # I
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "methodType"    # Ljava/lang/String;

    .line 794
    invoke-static {p4}, Lorg/mozilla/classfile/ClassFileWriter;->sizeOfParameters(Ljava/lang/String;)I

    move-result v0

    .line 795
    .local v0, "parameterInfo":I
    ushr-int/lit8 v1, v0, 0x10

    .line 796
    .local v1, "parameterCount":I
    int-to-short v2, v0

    .line 798
    .local v2, "stackDiff":I
    iget-short v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    add-int/2addr v3, v2

    .line 799
    .local v3, "newStack":I
    invoke-static {p1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v4

    add-int/2addr v3, v4

    .line 800
    if-ltz v3, :cond_0

    const/16 v4, 0x7fff

    if-ge v4, v3, :cond_1

    :cond_0
    invoke-static {v3}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 802
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 825
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "bad opcode for method reference"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 808
    :pswitch_0
    invoke-direct {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 809
    const/16 v4, 0xb9

    if-ne p1, v4, :cond_2

    .line 810
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 811
    invoke-virtual {v4, p2, p3, p4}, Lorg/mozilla/classfile/ConstantPool;->addInterfaceMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v4

    .line 813
    .local v4, "ifMethodRefIndex":S
    invoke-direct {p0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 814
    add-int/lit8 v5, v1, 0x1

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 815
    const/4 v5, 0x0

    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 816
    .end local v4    # "ifMethodRefIndex":S
    goto :goto_0

    .line 817
    :cond_2
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 818
    invoke-virtual {v4, p2, p3, p4}, Lorg/mozilla/classfile/ConstantPool;->addMethodRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)S

    move-result v4

    .line 819
    .local v4, "methodRefIndex":S
    invoke-direct {p0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 822
    .end local v4    # "methodRefIndex":S
    nop

    .line 827
    :goto_0
    int-to-short v4, v3

    iput-short v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 828
    iget-short v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v3, v4, :cond_3

    int-to-short v4, v3

    iput-short v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 832
    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0xb6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public varargs addInvokeDynamic(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/classfile/ClassFileWriter$MHandle;[Ljava/lang/Object;)V
    .locals 7
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "methodType"    # Ljava/lang/String;
    .param p3, "bsm"    # Lorg/mozilla/classfile/ClassFileWriter$MHandle;
    .param p4, "bsmArgs"    # [Ljava/lang/Object;

    .line 840
    sget v0, Lorg/mozilla/classfile/ClassFileWriter;->MajorVersion:I

    const/16 v1, 0x33

    if-lt v0, v1, :cond_5

    .line 845
    invoke-static {p2}, Lorg/mozilla/classfile/ClassFileWriter;->sizeOfParameters(Ljava/lang/String;)I

    move-result v0

    .line 847
    .local v0, "parameterInfo":I
    int-to-short v1, v0

    .line 849
    .local v1, "stackDiff":I
    iget-short v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    add-int/2addr v2, v1

    .line 850
    .local v2, "newStack":I
    if-ltz v2, :cond_0

    const/16 v3, 0x7fff

    if-ge v3, v2, :cond_1

    :cond_0
    invoke-static {v2}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 852
    :cond_1
    new-instance v3, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;

    invoke-direct {v3, p0, p3, p4}, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;-><init>(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/classfile/ClassFileWriter$MHandle;[Ljava/lang/Object;)V

    .line 854
    .local v3, "bsmEntry":Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    if-nez v4, :cond_2

    .line 855
    new-instance v4, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v4}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    .line 857
    :cond_2
    iget-object v4, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ObjArray;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 858
    .local v4, "bootstrapIndex":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_3

    .line 859
    iget-object v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v4

    .line 860
    iget-object v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 861
    iget v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethodsLength:I

    iget-object v6, v3, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;->code:[B

    array-length v6, v6

    add-int/2addr v5, v6

    iput v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethodsLength:I

    .line 864
    :cond_3
    iget-object v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    .line 865
    invoke-virtual {v5, p1, p2, v4}, Lorg/mozilla/classfile/ConstantPool;->addInvokeDynamic(Ljava/lang/String;Ljava/lang/String;I)S

    move-result v5

    .line 867
    .local v5, "invokedynamicIndex":S
    const/16 v6, 0xba

    invoke-direct {p0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeBuffer(I)V

    .line 868
    invoke-direct {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 869
    const/4 v6, 0x0

    invoke-direct {p0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addToCodeInt16(I)V

    .line 871
    int-to-short v6, v2

    iput-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 872
    iget-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v2, v6, :cond_4

    int-to-short v6, v2

    iput-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 876
    :cond_4
    return-void

    .line 841
    .end local v0    # "parameterInfo":I
    .end local v1    # "stackDiff":I
    .end local v2    # "newStack":I
    .end local v3    # "bsmEntry":Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;
    .end local v4    # "bootstrapIndex":I
    .end local v5    # "invokedynamicIndex":S
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Please build and run with JDK 1.7 for invokedynamic support"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addLLoad(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1054
    const/16 v0, 0x1e

    const/16 v1, 0x16

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1055
    return-void
.end method

.method public addLStore(I)V
    .locals 2
    .param p1, "local"    # I

    .line 1009
    const/16 v0, 0x3f

    const/16 v1, 0x37

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->xop(III)V

    .line 1010
    return-void
.end method

.method public addLineNumberEntry(S)V
    .locals 5
    .param p1, "lineNumber"    # S

    .line 1372
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    if-eqz v0, :cond_2

    .line 1373
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    .line 1374
    .local v0, "N":I
    const/16 v1, 0x10

    if-nez v0, :cond_0

    .line 1375
    new-array v2, v1, [I

    iput-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    goto :goto_0

    .line 1376
    :cond_0
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    array-length v2, v2

    if-ne v0, v2, :cond_1

    .line 1377
    mul-int/lit8 v2, v0, 0x2

    new-array v2, v2, [I

    .line 1378
    .local v2, "tmp":[I
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1379
    iput-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    .line 1381
    .end local v2    # "tmp":[I
    :cond_1
    :goto_0
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    iget v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    shl-int/lit8 v1, v3, 0x10

    add-int/2addr v1, p1

    aput v1, v2, v0

    .line 1382
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    .line 1383
    return-void

    .line 1372
    .end local v0    # "N":I
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No method to stop"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addLoadConstant(D)V
    .locals 2
    .param p1, "k"    # D

    .line 648
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/classfile/ConstantPool;->addConstant(D)I

    move-result v0

    const/16 v1, 0x14

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 649
    return-void
.end method

.method public addLoadConstant(F)V
    .locals 2
    .param p1, "k"    # F

    .line 639
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(F)I

    move-result v0

    const/16 v1, 0x12

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 640
    return-void
.end method

.method public addLoadConstant(I)V
    .locals 2
    .param p1, "k"    # I

    .line 599
    packed-switch p1, :pswitch_data_0

    .line 619
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(I)I

    move-result v0

    const/16 v1, 0x12

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    goto :goto_0

    .line 616
    :pswitch_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 617
    goto :goto_0

    .line 613
    :pswitch_1
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 614
    goto :goto_0

    .line 610
    :pswitch_2
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 611
    goto :goto_0

    .line 607
    :pswitch_3
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 608
    goto :goto_0

    .line 604
    :pswitch_4
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 605
    goto :goto_0

    .line 601
    :pswitch_5
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 602
    nop

    .line 622
    :goto_0
    return-void

    nop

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

.method public addLoadConstant(J)V
    .locals 2
    .param p1, "k"    # J

    .line 630
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/classfile/ConstantPool;->addConstant(J)I

    move-result v0

    const/16 v1, 0x14

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 631
    return-void
.end method

.method public addLoadConstant(Ljava/lang/String;)V
    .locals 2
    .param p1, "k"    # Ljava/lang/String;

    .line 657
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addConstant(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x12

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 658
    return-void
.end method

.method public addLoadThis()V
    .locals 1

    .line 1086
    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1087
    return-void
.end method

.method public addPush(D)V
    .locals 6
    .param p1, "k"    # D

    .line 924
    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    const/16 v3, 0x77

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    if-nez v2, :cond_0

    .line 926
    const/16 v2, 0xe

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 927
    div-double/2addr v4, p1

    cmpg-double v0, v4, v0

    if-gez v0, :cond_3

    .line 929
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_1

    .line 931
    :cond_0
    cmpl-double v2, p1, v4

    if-eqz v2, :cond_2

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double v2, p1, v4

    if-nez v2, :cond_1

    goto :goto_0

    .line 937
    :cond_1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(D)V

    goto :goto_1

    .line 932
    :cond_2
    :goto_0
    const/16 v2, 0xf

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 933
    cmpg-double v0, p1, v0

    if-gez v0, :cond_3

    .line 934
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 939
    :cond_3
    :goto_1
    return-void
.end method

.method public addPush(I)V
    .locals 2
    .param p1, "k"    # I

    .line 884
    int-to-byte v0, p1

    if-ne v0, p1, :cond_2

    .line 885
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 886
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_0

    .line 887
    :cond_0
    if-ltz p1, :cond_1

    const/4 v0, 0x5

    if-gt p1, v0, :cond_1

    .line 888
    add-int/lit8 v0, p1, 0x3

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_0

    .line 890
    :cond_1
    const/16 v0, 0x10

    int-to-byte v1, p1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    goto :goto_0

    .line 892
    :cond_2
    int-to-short v0, p1

    if-ne v0, p1, :cond_3

    .line 893
    const/16 v0, 0x11

    int-to-short v1, p1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    goto :goto_0

    .line 895
    :cond_3
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(I)V

    .line 897
    :goto_0
    return-void
.end method

.method public addPush(J)V
    .locals 3
    .param p1, "k"    # J

    .line 909
    long-to-int v0, p1

    .line 910
    .local v0, "ik":I
    int-to-long v1, v0

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    .line 911
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 912
    const/16 v1, 0x85

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_0

    .line 914
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(J)V

    .line 916
    :goto_0
    return-void
.end method

.method public addPush(Ljava/lang/String;)V
    .locals 10
    .param p1, "k"    # Ljava/lang/String;

    .line 948
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 949
    .local v0, "length":I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0}, Lorg/mozilla/classfile/ConstantPool;->getUtfEncodingLimit(Ljava/lang/String;II)I

    move-result v1

    .line 950
    .local v1, "limit":I
    if-ne v1, v0, :cond_0

    .line 951
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(Ljava/lang/String;)V

    .line 952
    return-void

    .line 960
    :cond_0
    const-string v2, "java/lang/StringBuilder"

    .line 961
    .local v2, "SB":Ljava/lang/String;
    const/16 v3, 0xbb

    const-string v4, "java/lang/StringBuilder"

    invoke-virtual {p0, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 962
    const/16 v3, 0x59

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 963
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 964
    const-string v5, "<init>"

    const-string v6, "(I)V"

    const/16 v7, 0xb7

    invoke-virtual {p0, v7, v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 965
    const/4 v5, 0x0

    .line 967
    .local v5, "cursor":I
    :goto_0
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 968
    invoke-virtual {p1, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 969
    .local v6, "s":Ljava/lang/String;
    invoke-virtual {p0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(Ljava/lang/String;)V

    .line 970
    const-string v7, "append"

    const-string v8, "(Ljava/lang/String;)Ljava/lang/StringBuilder;"

    const/16 v9, 0xb6

    invoke-virtual {p0, v9, v4, v7, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 975
    const/16 v7, 0x57

    invoke-virtual {p0, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 976
    if-ne v1, v0, :cond_1

    .line 977
    nop

    .line 982
    .end local v6    # "s":Ljava/lang/String;
    const-string v3, "toString"

    const-string v6, "()Ljava/lang/String;"

    invoke-virtual {p0, v9, v4, v3, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 983
    return-void

    .line 979
    .restart local v6    # "s":Ljava/lang/String;
    :cond_1
    move v5, v1

    .line 980
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v7, p1, v1, v0}, Lorg/mozilla/classfile/ConstantPool;->getUtfEncodingLimit(Ljava/lang/String;II)I

    move-result v1

    .line 981
    .end local v6    # "s":Ljava/lang/String;
    goto :goto_0
.end method

.method public addPush(Z)V
    .locals 1
    .param p1, "k"    # Z

    .line 900
    if-eqz p1, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 901
    return-void
.end method

.method public addTableSwitch(II)I
    .locals 8
    .param p1, "low"    # I
    .param p2, "high"    # I

    .line 1112
    if-gt p1, p2, :cond_4

    .line 1114
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    const/16 v1, 0xaa

    invoke-static {v1}, Lorg/mozilla/classfile/ClassFileWriter;->stackChange(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 1115
    .local v0, "newStack":I
    if-ltz v0, :cond_0

    const/16 v1, 0x7fff

    if-ge v1, v0, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 1117
    :cond_1
    sub-int v1, p2, p1

    add-int/lit8 v1, v1, 0x1

    .line 1118
    .local v1, "entryCount":I
    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    not-int v2, v2

    and-int/lit8 v2, v2, 0x3

    .line 1120
    .local v2, "padSize":I
    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v4, v1, 0x3

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    invoke-direct {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addReservedCodeSpace(I)I

    move-result v3

    .line 1121
    .local v3, "N":I
    move v4, v3

    .line 1122
    .local v4, "switchStart":I
    iget-object v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "N":I
    .local v6, "N":I
    const/16 v7, -0x56

    aput-byte v7, v5, v3

    .line 1123
    :goto_0
    if-eqz v2, :cond_2

    .line 1124
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    add-int/lit8 v5, v6, 0x1

    .end local v6    # "N":I
    .local v5, "N":I
    const/4 v7, 0x0

    aput-byte v7, v3, v6

    .line 1125
    add-int/lit8 v2, v2, -0x1

    move v6, v5

    goto :goto_0

    .line 1127
    .end local v5    # "N":I
    .restart local v6    # "N":I
    :cond_2
    add-int/lit8 v6, v6, 0x4

    .line 1128
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    invoke-static {p1, v3, v6}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 1129
    .end local v6    # "N":I
    .restart local v3    # "N":I
    iget-object v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    invoke-static {p2, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    .line 1131
    int-to-short v5, v0

    iput-short v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 1132
    iget-short v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v5, :cond_3

    int-to-short v5, v0

    iput-short v5, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 1138
    :cond_3
    return v4

    .line 1112
    .end local v0    # "newStack":I
    .end local v1    # "entryCount":I
    .end local v2    # "padSize":I
    .end local v3    # "N":I
    .end local v4    # "switchStart":I
    :cond_4
    new-instance v0, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad bounds: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addVariableDescriptor(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "startPC"    # I
    .param p4, "register"    # I

    .line 210
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 211
    .local v0, "nameIndex":I
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 212
    .local v1, "descriptorIndex":I
    filled-new-array {v0, v1, p3, p4}, [I

    move-result-object v2

    .line 213
    .local v2, "chunk":[I
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    if-nez v3, :cond_0

    .line 214
    new-instance v3, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v3}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    .line 216
    :cond_0
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 217
    return-void
.end method

.method public adjustStackTop(I)V
    .locals 2
    .param p1, "delta"    # I

    .line 1304
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    add-int/2addr v0, p1

    .line 1305
    .local v0, "newStack":I
    if-ltz v0, :cond_0

    const/16 v1, 0x7fff

    if-ge v1, v0, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/classfile/ClassFileWriter;->badStack(I)V

    .line 1306
    :cond_1
    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 1307
    iget-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-le v0, v1, :cond_2

    int-to-short v1, v0

    iput-short v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 1312
    :cond_2
    return-void
.end method

.method final getCharBuffer(I)[C
    .locals 2
    .param p1, "minimalSize"    # I

    .line 4279
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->tmpCharBuffer:[C

    array-length v0, v0

    if-le p1, v0, :cond_1

    .line 4280
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->tmpCharBuffer:[C

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    .line 4281
    .local v0, "newSize":I
    if-le p1, v0, :cond_0

    .line 4282
    move v0, p1

    .line 4284
    :cond_0
    new-array v1, v0, [C

    iput-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->tmpCharBuffer:[C

    .line 4286
    .end local v0    # "newSize":I
    :cond_1
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->tmpCharBuffer:[C

    return-object v0
.end method

.method public final getClassName()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->generatedClassName:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentCodeOffset()I
    .locals 1

    .line 1292
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    return v0
.end method

.method public getLabelPC(I)I
    .locals 2
    .param p1, "label"    # I

    .line 1238
    if-gez p1, :cond_1

    .line 1239
    const v0, 0x7fffffff

    and-int/2addr p1, v0

    .line 1240
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTableTop:I

    if-ge p1, v0, :cond_0

    .line 1241
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    aget v0, v0, p1

    return v0

    .line 1240
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad label"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1238
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad label, no biscuit"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getStackTop()S
    .locals 1

    .line 1296
    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    return v0
.end method

.method public isUnderStringSizeLimit(Ljava/lang/String;)Z
    .locals 1
    .param p1, "k"    # Ljava/lang/String;

    .line 991
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->isUnderUtfEncodingLimit(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public markHandler(I)V
    .locals 1
    .param p1, "theLabel"    # I

    .line 1233
    const/4 v0, 0x1

    iput-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 1234
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 1235
    return-void
.end method

.method public markLabel(I)V
    .locals 2
    .param p1, "label"    # I

    .line 1215
    if-gez p1, :cond_2

    .line 1217
    const v0, 0x7fffffff

    and-int/2addr p1, v0

    .line 1218
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTableTop:I

    if-gt p1, v0, :cond_1

    .line 1220
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    aget v0, v0, p1

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 1224
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTable:[I

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    aput v1, v0, p1

    .line 1225
    return-void

    .line 1221
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can only mark label once"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1218
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad label"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1215
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bad label, no biscuit"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public markLabel(IS)V
    .locals 0
    .param p1, "label"    # I
    .param p2, "stackTop"    # S

    .line 1228
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 1229
    iput-short p2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 1230
    return-void
.end method

.method public final markTableSwitchCase(II)V
    .locals 2
    .param p1, "switchStart"    # I
    .param p2, "caseIndex"    # I

    .line 1148
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 1149
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 1150
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/classfile/ClassFileWriter;->setTableSwitchJump(III)V

    .line 1151
    return-void
.end method

.method public final markTableSwitchCase(III)V
    .locals 3
    .param p1, "switchStart"    # I
    .param p2, "caseIndex"    # I
    .param p3, "stackTop"    # I

    .line 1154
    if-ltz p3, :cond_0

    iget-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    if-gt p3, v0, :cond_0

    .line 1156
    int-to-short v0, p3

    iput-short v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 1157
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 1158
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 1159
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/classfile/ClassFileWriter;->setTableSwitchJump(III)V

    .line 1160
    return-void

    .line 1155
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad stack index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final markTableSwitchDefault(I)V
    .locals 2
    .param p1, "switchStart"    # I

    .line 1142
    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-direct {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 1143
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 1144
    const/4 v0, -0x1

    iget v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->setTableSwitchJump(III)V

    .line 1145
    return-void
.end method

.method public setFlags(S)V
    .locals 0
    .param p1, "flags"    # S

    .line 100
    iput-short p1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFlags:S

    .line 101
    return-void
.end method

.method public setStackTop(S)V
    .locals 0
    .param p1, "n"    # S

    .line 1300
    iput-short p1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 1301
    return-void
.end method

.method public setTableSwitchJump(III)V
    .locals 5
    .param p1, "switchStart"    # I
    .param p2, "caseIndex"    # I
    .param p3, "jumpTarget"    # I

    .line 1167
    if-ltz p3, :cond_5

    iget v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    if-lt v0, p3, :cond_5

    .line 1169
    const/4 v0, -0x1

    if-lt p2, v0, :cond_4

    .line 1171
    not-int v0, p1

    and-int/lit8 v0, v0, 0x3

    .line 1173
    .local v0, "padSize":I
    if-gez p2, :cond_0

    .line 1175
    add-int/lit8 v1, p1, 0x1

    add-int/2addr v1, v0

    .local v1, "caseOffset":I
    goto :goto_0

    .line 1177
    .end local v1    # "caseOffset":I
    :cond_0
    add-int/lit8 v1, p1, 0x1

    add-int/2addr v1, v0

    add-int/lit8 v2, p2, 0x3

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    .line 1179
    .restart local v1    # "caseOffset":I
    :goto_0
    if-ltz p1, :cond_3

    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    add-int/lit8 v2, v2, -0x10

    sub-int/2addr v2, v0

    add-int/lit8 v2, v2, -0x1

    if-lt v2, p1, :cond_3

    .line 1185
    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    aget-byte v2, v2, p1

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0xaa

    if-ne v2, v3, :cond_2

    .line 1189
    if-ltz v1, :cond_1

    iget v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    add-int/lit8 v3, v1, 0x4

    if-lt v2, v3, :cond_1

    .line 1195
    sub-int v2, p3, p1

    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    invoke-static {v2, v3, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    .line 1196
    return-void

    .line 1192
    :cond_1
    new-instance v2, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Too big case index: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1186
    :cond_2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is not offset of tableswitch statement"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1180
    :cond_3
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is outside a possible range of tableswitch in already generated code"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1169
    .end local v0    # "padSize":I
    .end local v1    # "caseOffset":I
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad case index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1168
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad jump target: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public startMethod(Ljava/lang/String;Ljava/lang/String;S)V
    .locals 9
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "flags"    # S

    .line 230
    iget-object v0, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v0, p1}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 231
    .local v0, "methodNameIndex":S
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v1, p2}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v7

    .line 232
    .local v7, "typeIndex":S
    new-instance v8, Lorg/mozilla/classfile/ClassFileMethod;

    move-object v1, v8

    move-object v2, p1

    move v3, v0

    move-object v4, p2

    move v5, v7

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/classfile/ClassFileMethod;-><init>(Ljava/lang/String;SLjava/lang/String;SS)V

    iput-object v8, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    .line 233
    new-instance v1, Lorg/mozilla/javascript/UintMap;

    invoke-direct {v1}, Lorg/mozilla/javascript/UintMap;-><init>()V

    iput-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    .line 234
    iget-object v1, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    iget-object v2, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 235
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addSuperBlockStart(I)V

    .line 236
    return-void
.end method

.method public stopMethod(S)V
    .locals 21
    .param p1, "maxLocals"    # S

    .line 248
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    if-eqz v1, :cond_11

    .line 250
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/classfile/ClassFileWriter;->fixLabelGotos()V

    .line 252
    move/from16 v1, p1

    iput-short v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxLocals:S

    .line 254
    const/4 v2, 0x0

    .line 255
    .local v2, "stackMap":Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;
    sget-boolean v3, Lorg/mozilla/classfile/ClassFileWriter;->GenerateStackMap:Z

    if-eqz v3, :cond_0

    .line 256
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/classfile/ClassFileWriter;->finalizeSuperBlockStarts()V

    .line 257
    new-instance v3, Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;

    invoke-direct {v3, v0}, Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;-><init>(Lorg/mozilla/classfile/ClassFileWriter;)V

    move-object v2, v3

    .line 258
    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;->generate()V

    .line 261
    :cond_0
    const/4 v3, 0x0

    .line 262
    .local v3, "lineNumberTableLength":I
    iget-object v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    if-eqz v4, :cond_1

    .line 266
    iget v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v3, v4, 0x8

    .line 269
    :cond_1
    const/4 v4, 0x0

    .line 270
    .local v4, "variableTableLength":I
    iget-object v5, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    if-eqz v5, :cond_2

    .line 274
    iget-object v5, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0xa

    add-int/lit8 v4, v5, 0x8

    .line 277
    :cond_2
    const/4 v5, 0x0

    .line 278
    .local v5, "stackMapTableLength":I
    if-eqz v2, :cond_3

    .line 279
    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;->computeWriteSize()I

    move-result v6

    .line 280
    .local v6, "stackMapWriteSize":I
    if-lez v6, :cond_3

    .line 281
    add-int/lit8 v5, v6, 0x6

    .line 285
    .end local v6    # "stackMapWriteSize":I
    :cond_3
    iget v6, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    add-int/lit8 v6, v6, 0xe

    const/4 v7, 0x2

    add-int/2addr v6, v7

    iget v8, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    mul-int/lit8 v8, v8, 0x8

    add-int/2addr v6, v8

    add-int/2addr v6, v7

    add-int/2addr v6, v3

    add-int/2addr v6, v4

    add-int/2addr v6, v5

    .line 306
    .local v6, "attrLength":I
    const/high16 v8, 0x10000

    if-gt v6, v8, :cond_10

    .line 312
    new-array v8, v6, [B

    .line 313
    .local v8, "codeAttribute":[B
    const/4 v9, 0x0

    .line 314
    .local v9, "index":I
    iget-object v10, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v11, "Code"

    invoke-virtual {v10, v11}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v10

    .line 315
    .local v10, "codeAttrIndex":I
    invoke-static {v10, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v9

    .line 316
    add-int/lit8 v6, v6, -0x6

    .line 317
    invoke-static {v6, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v9

    .line 318
    iget-short v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    invoke-static {v11, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v9

    .line 319
    iget-short v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxLocals:S

    invoke-static {v11, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v9

    .line 320
    iget v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    invoke-static {v11, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v9

    .line 321
    iget-object v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBuffer:[B

    iget v12, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    const/4 v13, 0x0

    invoke-static {v11, v13, v8, v9, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 322
    iget v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    add-int/2addr v9, v11

    .line 324
    iget v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    if-lez v11, :cond_8

    .line 325
    iget v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    invoke-static {v11, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v9

    .line 326
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    iget v12, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    if-ge v11, v12, :cond_7

    .line 327
    iget-object v12, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    aget-object v12, v12, v11

    .line 328
    .local v12, "ete":Lorg/mozilla/classfile/ExceptionTableEntry;
    iget v14, v12, Lorg/mozilla/classfile/ExceptionTableEntry;->itsStartLabel:I

    invoke-virtual {v0, v14}, Lorg/mozilla/classfile/ClassFileWriter;->getLabelPC(I)I

    move-result v14

    .line 329
    .local v14, "startPC":I
    iget v15, v12, Lorg/mozilla/classfile/ExceptionTableEntry;->itsEndLabel:I

    invoke-virtual {v0, v15}, Lorg/mozilla/classfile/ClassFileWriter;->getLabelPC(I)I

    move-result v15

    .line 330
    .local v15, "endPC":I
    iget v7, v12, Lorg/mozilla/classfile/ExceptionTableEntry;->itsHandlerLabel:I

    invoke-virtual {v0, v7}, Lorg/mozilla/classfile/ClassFileWriter;->getLabelPC(I)I

    move-result v7

    .line 331
    .local v7, "handlerPC":I
    iget-short v13, v12, Lorg/mozilla/classfile/ExceptionTableEntry;->itsCatchType:S

    .line 332
    .local v13, "catchType":S
    const/4 v1, -0x1

    if-eq v14, v1, :cond_6

    .line 333
    if-eq v15, v1, :cond_5

    .line 334
    if-eq v7, v1, :cond_4

    .line 338
    invoke-static {v14, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v1

    .line 339
    .end local v9    # "index":I
    .local v1, "index":I
    invoke-static {v15, v8, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v1

    .line 340
    invoke-static {v7, v8, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v1

    .line 341
    invoke-static {v13, v8, v1}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v9

    .line 326
    .end local v1    # "index":I
    .end local v7    # "handlerPC":I
    .end local v12    # "ete":Lorg/mozilla/classfile/ExceptionTableEntry;
    .end local v13    # "catchType":S
    .end local v14    # "startPC":I
    .end local v15    # "endPC":I
    .restart local v9    # "index":I
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, p1

    const/4 v7, 0x2

    const/4 v13, 0x0

    goto :goto_0

    .line 334
    .restart local v7    # "handlerPC":I
    .restart local v12    # "ete":Lorg/mozilla/classfile/ExceptionTableEntry;
    .restart local v13    # "catchType":S
    .restart local v14    # "startPC":I
    .restart local v15    # "endPC":I
    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    move/from16 v17, v3

    .end local v3    # "lineNumberTableLength":I
    .local v17, "lineNumberTableLength":I
    const-string v3, "handler label not defined"

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 333
    .end local v17    # "lineNumberTableLength":I
    .restart local v3    # "lineNumberTableLength":I
    :cond_5
    move/from16 v17, v3

    .end local v3    # "lineNumberTableLength":I
    .restart local v17    # "lineNumberTableLength":I
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v3, "end label not defined"

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 332
    .end local v17    # "lineNumberTableLength":I
    .restart local v3    # "lineNumberTableLength":I
    :cond_6
    move/from16 v17, v3

    .end local v3    # "lineNumberTableLength":I
    .restart local v17    # "lineNumberTableLength":I
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v3, "start label not defined"

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 326
    .end local v7    # "handlerPC":I
    .end local v12    # "ete":Lorg/mozilla/classfile/ExceptionTableEntry;
    .end local v13    # "catchType":S
    .end local v14    # "startPC":I
    .end local v15    # "endPC":I
    .end local v17    # "lineNumberTableLength":I
    .restart local v3    # "lineNumberTableLength":I
    :cond_7
    move/from16 v17, v3

    .end local v3    # "lineNumberTableLength":I
    .end local v11    # "i":I
    .restart local v17    # "lineNumberTableLength":I
    goto :goto_1

    .line 345
    .end local v17    # "lineNumberTableLength":I
    .restart local v3    # "lineNumberTableLength":I
    :cond_8
    move/from16 v17, v3

    .end local v3    # "lineNumberTableLength":I
    .restart local v17    # "lineNumberTableLength":I
    const/4 v1, 0x0

    invoke-static {v1, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v9

    .line 348
    :goto_1
    const/4 v1, 0x0

    .line 349
    .local v1, "attributeCount":I
    iget-object v3, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    if-eqz v3, :cond_9

    add-int/lit8 v1, v1, 0x1

    .line 350
    :cond_9
    iget-object v3, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    if-eqz v3, :cond_a

    add-int/lit8 v1, v1, 0x1

    .line 351
    :cond_a
    if-lez v5, :cond_b

    .line 352
    add-int/lit8 v1, v1, 0x1

    .line 354
    :cond_b
    invoke-static {v1, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 356
    .end local v9    # "index":I
    .local v3, "index":I
    iget-object v7, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    if-eqz v7, :cond_c

    .line 357
    iget-object v7, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v9, "LineNumberTable"

    invoke-virtual {v7, v9}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v7

    .line 358
    .local v7, "lineNumberTableAttrIndex":I
    invoke-static {v7, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 359
    iget v9, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    mul-int/lit8 v9, v9, 0x4

    const/4 v11, 0x2

    add-int/2addr v9, v11

    .line 360
    .local v9, "tableAttrLength":I
    invoke-static {v9, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 361
    iget v11, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    invoke-static {v11, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 362
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_2
    iget v12, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    if-ge v11, v12, :cond_c

    .line 363
    iget-object v12, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTable:[I

    aget v12, v12, v11

    invoke-static {v12, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 362
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 367
    .end local v7    # "lineNumberTableAttrIndex":I
    .end local v9    # "tableAttrLength":I
    .end local v11    # "i":I
    :cond_c
    iget-object v7, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    if-eqz v7, :cond_e

    .line 368
    iget-object v7, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v9, "LocalVariableTable"

    invoke-virtual {v7, v9}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v7

    .line 369
    .local v7, "variableTableAttrIndex":I
    invoke-static {v7, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 370
    iget-object v9, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v9}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v9

    .line 371
    .local v9, "varCount":I
    mul-int/lit8 v11, v9, 0xa

    const/4 v12, 0x2

    add-int/2addr v11, v12

    .line 372
    .local v11, "tableAttrLength":I
    invoke-static {v11, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 373
    invoke-static {v9, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 374
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_3
    if-ge v12, v9, :cond_d

    .line 375
    iget-object v13, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v13, v12}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [I

    check-cast v13, [I

    .line 376
    .local v13, "chunk":[I
    const/4 v14, 0x0

    aget v15, v13, v14

    .line 377
    .local v15, "nameIndex":I
    const/4 v14, 0x1

    aget v14, v13, v14

    .line 378
    .local v14, "descriptorIndex":I
    move/from16 v18, v1

    const/16 v16, 0x2

    .end local v1    # "attributeCount":I
    .local v18, "attributeCount":I
    aget v1, v13, v16

    .line 379
    .local v1, "startPC":I
    const/16 v19, 0x3

    move/from16 v20, v4

    .end local v4    # "variableTableLength":I
    .local v20, "variableTableLength":I
    aget v4, v13, v19

    .line 380
    .local v4, "register":I
    move/from16 v19, v6

    .end local v6    # "attrLength":I
    .local v19, "attrLength":I
    iget v6, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    sub-int/2addr v6, v1

    .line 382
    .local v6, "length":I
    invoke-static {v1, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 383
    invoke-static {v6, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 384
    invoke-static {v15, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 385
    invoke-static {v14, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 386
    invoke-static {v4, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 374
    .end local v1    # "startPC":I
    .end local v4    # "register":I
    .end local v6    # "length":I
    .end local v13    # "chunk":[I
    .end local v14    # "descriptorIndex":I
    .end local v15    # "nameIndex":I
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, v18

    move/from16 v6, v19

    move/from16 v4, v20

    goto :goto_3

    .end local v18    # "attributeCount":I
    .end local v19    # "attrLength":I
    .end local v20    # "variableTableLength":I
    .local v1, "attributeCount":I
    .local v4, "variableTableLength":I
    .local v6, "attrLength":I
    :cond_d
    move/from16 v18, v1

    move/from16 v20, v4

    move/from16 v19, v6

    .end local v1    # "attributeCount":I
    .end local v4    # "variableTableLength":I
    .end local v6    # "attrLength":I
    .restart local v18    # "attributeCount":I
    .restart local v19    # "attrLength":I
    .restart local v20    # "variableTableLength":I
    goto :goto_4

    .line 367
    .end local v7    # "variableTableAttrIndex":I
    .end local v9    # "varCount":I
    .end local v11    # "tableAttrLength":I
    .end local v12    # "i":I
    .end local v18    # "attributeCount":I
    .end local v19    # "attrLength":I
    .end local v20    # "variableTableLength":I
    .restart local v1    # "attributeCount":I
    .restart local v4    # "variableTableLength":I
    .restart local v6    # "attrLength":I
    :cond_e
    move/from16 v18, v1

    move/from16 v20, v4

    move/from16 v19, v6

    .line 390
    .end local v1    # "attributeCount":I
    .end local v4    # "variableTableLength":I
    .end local v6    # "attrLength":I
    .restart local v18    # "attributeCount":I
    .restart local v19    # "attrLength":I
    .restart local v20    # "variableTableLength":I
    :goto_4
    if-lez v5, :cond_f

    .line 391
    iget-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v4, "StackMapTable"

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v1

    .line 392
    .local v1, "stackMapTableAttrIndex":I
    invoke-static {v1, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 393
    invoke-virtual {v2, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;->write([BI)I

    move-result v3

    .line 396
    .end local v1    # "stackMapTableAttrIndex":I
    :cond_f
    iget-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileMethod;->setCodeAttribute([B)V

    .line 398
    const/4 v1, 0x0

    iput-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTable:[Lorg/mozilla/classfile/ExceptionTableEntry;

    .line 399
    const/4 v4, 0x0

    iput v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsExceptionTableTop:I

    .line 400
    iput v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLineNumberTableTop:I

    .line 401
    iput v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCodeBufferTop:I

    .line 402
    iput-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsCurrentMethod:Lorg/mozilla/classfile/ClassFileMethod;

    .line 403
    iput-short v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsMaxStack:S

    .line 404
    iput-short v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsStackTop:S

    .line 405
    iput v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsLabelTableTop:I

    .line 406
    iput v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsFixupTableTop:I

    .line 407
    iput-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsVarDescriptors:Lorg/mozilla/javascript/ObjArray;

    .line 408
    iput-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStarts:[I

    .line 409
    iput v4, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperBlockStartsTop:I

    .line 410
    iput-object v1, v0, Lorg/mozilla/classfile/ClassFileWriter;->itsJumpFroms:Lorg/mozilla/javascript/UintMap;

    .line 411
    return-void

    .line 310
    .end local v8    # "codeAttribute":[B
    .end local v10    # "codeAttrIndex":I
    .end local v17    # "lineNumberTableLength":I
    .end local v18    # "attributeCount":I
    .end local v19    # "attrLength":I
    .end local v20    # "variableTableLength":I
    .local v3, "lineNumberTableLength":I
    .restart local v4    # "variableTableLength":I
    .restart local v6    # "attrLength":I
    :cond_10
    move/from16 v17, v3

    .end local v3    # "lineNumberTableLength":I
    .restart local v17    # "lineNumberTableLength":I
    new-instance v1, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;

    const-string v3, "generated bytecode for method exceeds 64K limit."

    invoke-direct {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter$ClassFileFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 248
    .end local v2    # "stackMap":Lorg/mozilla/classfile/ClassFileWriter$StackMapTable;
    .end local v4    # "variableTableLength":I
    .end local v5    # "stackMapTableLength":I
    .end local v6    # "attrLength":I
    .end local v17    # "lineNumberTableLength":I
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "No method to stop"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public toByteArray()[B
    .locals 12

    .line 2748
    const/4 v0, 0x0

    .line 2749
    .local v0, "bootstrapMethodsAttrNameIndex":S
    const/4 v1, 0x0

    .line 2751
    .local v1, "attributeCount":I
    const/4 v2, 0x0

    .line 2752
    .local v2, "sourceFileAttributeNameIndex":S
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    if-eqz v3, :cond_0

    .line 2753
    add-int/lit8 v1, v1, 0x1

    .line 2754
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v4, "BootstrapMethods"

    invoke-virtual {v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v0

    .line 2757
    :cond_0
    iget-short v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSourceFileNameIndex:S

    if-eqz v3, :cond_1

    .line 2758
    add-int/lit8 v1, v1, 0x1

    .line 2759
    iget-object v3, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    const-string v4, "SourceFile"

    invoke-virtual {v3, v4}, Lorg/mozilla/classfile/ConstantPool;->addUtf8(Ljava/lang/String;)S

    move-result v2

    .line 2764
    :cond_1
    const/4 v3, 0x0

    .line 2765
    .local v3, "offset":I
    invoke-direct {p0}, Lorg/mozilla/classfile/ClassFileWriter;->getWriteSize()I

    move-result v4

    .line 2766
    .local v4, "dataSize":I
    new-array v5, v4, [B

    .line 2768
    .local v5, "data":[B
    const v6, -0x35014542    # -8346975.0f

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 2769
    sget v6, Lorg/mozilla/classfile/ClassFileWriter;->MinorVersion:I

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2770
    sget v6, Lorg/mozilla/classfile/ClassFileWriter;->MajorVersion:I

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2771
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsConstantPool:Lorg/mozilla/classfile/ConstantPool;

    invoke-virtual {v6, v5, v3}, Lorg/mozilla/classfile/ConstantPool;->write([BI)I

    move-result v3

    .line 2772
    iget-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFlags:S

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2773
    iget-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsThisClassIndex:S

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2774
    iget-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSuperClassIndex:S

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2775
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsInterfaces:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v6

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2776
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsInterfaces:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 2777
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsInterfaces:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Short;

    move-object v8, v7

    check-cast v8, Ljava/lang/Short;

    invoke-virtual {v7}, Ljava/lang/Short;->shortValue()S

    move-result v7

    .line 2778
    .local v7, "interfaceIndex":I
    invoke-static {v7, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2776
    .end local v7    # "interfaceIndex":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 2780
    .end local v6    # "i":I
    :cond_2
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v6

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2781
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_1
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 2782
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsFields:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/classfile/ClassFileField;

    .line 2783
    .local v7, "field":Lorg/mozilla/classfile/ClassFileField;
    invoke-virtual {v7, v5, v3}, Lorg/mozilla/classfile/ClassFileField;->write([BI)I

    move-result v3

    .line 2781
    .end local v7    # "field":Lorg/mozilla/classfile/ClassFileField;
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 2785
    .end local v6    # "i":I
    :cond_3
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v6

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2786
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_2
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_4

    .line 2787
    iget-object v7, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/classfile/ClassFileMethod;

    .line 2788
    .local v7, "method":Lorg/mozilla/classfile/ClassFileMethod;
    invoke-virtual {v7, v5, v3}, Lorg/mozilla/classfile/ClassFileMethod;->write([BI)I

    move-result v3

    .line 2786
    .end local v7    # "method":Lorg/mozilla/classfile/ClassFileMethod;
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 2790
    .end local v6    # "i":I
    :cond_4
    invoke-static {v1, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2791
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    const/4 v7, 0x2

    if-eqz v6, :cond_5

    .line 2792
    invoke-static {v0, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2793
    iget v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethodsLength:I

    add-int/2addr v6, v7

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 2794
    iget-object v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v6

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2795
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_3
    iget-object v8, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v8}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v8

    if-ge v6, v8, :cond_5

    .line 2796
    iget-object v8, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsBootstrapMethods:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v8, v6}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;

    .line 2797
    .local v8, "entry":Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;
    iget-object v9, v8, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;->code:[B

    iget-object v10, v8, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;->code:[B

    array-length v10, v10

    const/4 v11, 0x0

    invoke-static {v9, v11, v5, v3, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2798
    iget-object v9, v8, Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;->code:[B

    array-length v9, v9

    add-int/2addr v3, v9

    .line 2795
    .end local v8    # "entry":Lorg/mozilla/classfile/ClassFileWriter$BootstrapEntry;
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 2801
    .end local v6    # "i":I
    :cond_5
    iget-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSourceFileNameIndex:S

    if-eqz v6, :cond_6

    .line 2802
    invoke-static {v2, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2803
    invoke-static {v7, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt32(I[BI)I

    move-result v3

    .line 2804
    iget-short v6, p0, Lorg/mozilla/classfile/ClassFileWriter;->itsSourceFileNameIndex:S

    invoke-static {v6, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->putInt16(I[BI)I

    move-result v3

    .line 2807
    :cond_6
    if-ne v3, v4, :cond_7

    .line 2812
    return-object v5

    .line 2809
    :cond_7
    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6}, Ljava/lang/RuntimeException;-><init>()V

    throw v6
.end method

.method public write(Ljava/io/OutputStream;)V
    .locals 1
    .param p1, "oStream"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2701
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->toByteArray()[B

    move-result-object v0

    .line 2702
    .local v0, "array":[B
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 2703
    return-void
.end method
