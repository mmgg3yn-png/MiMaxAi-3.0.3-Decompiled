.class Lorg/mozilla/javascript/CodeGenerator;
.super Lorg/mozilla/javascript/Icode;
.source "CodeGenerator.java"


# static fields
.field private static final ECF_TAIL:I = 0x1

.field private static final MIN_FIXUP_TABLE_SIZE:I = 0x28

.field private static final MIN_LABEL_TABLE_SIZE:I = 0x20


# instance fields
.field private bigInts:Lorg/mozilla/javascript/ObjToIntMap;

.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private doubleTableTop:I

.field private exceptionTableTop:I

.field private fixupTable:[J

.field private fixupTableTop:I

.field private iCodeTop:I

.field private itsData:Lorg/mozilla/javascript/InterpreterData;

.field private itsInFunctionFlag:Z

.field private itsInTryFlag:Z

.field private labelTable:[I

.field private labelTableTop:I

.field private lineNumber:I

.field private literalIds:Lorg/mozilla/javascript/ObjArray;

.field private localTop:I

.field private scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

.field private stackDepth:I

.field private strings:Lorg/mozilla/javascript/ObjToIntMap;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Lorg/mozilla/javascript/Icode;-><init>()V

    .line 40
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    .line 41
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    .line 49
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    return-void
.end method

.method private addBackwardGoto(II)V
    .locals 2
    .param p1, "gotoOp"    # I
    .param p2, "jumpPC"    # I

    .line 1287
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1289
    .local v0, "fromPC":I
    if-le v0, p2, :cond_0

    .line 1290
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1291
    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/CodeGenerator;->resolveGoto(II)V

    .line 1292
    return-void

    .line 1289
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private addBigInt(Ljava/math/BigInteger;)V
    .locals 2
    .param p1, "n"    # Ljava/math/BigInteger;

    .line 1453
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v0

    .line 1454
    .local v0, "index":I
    if-ne v0, v1, :cond_0

    .line 1455
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->size()I

    move-result v0

    .line 1456
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 1458
    :cond_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 1459
    rsub-int/lit8 v1, v0, -0x43

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1460
    :cond_1
    const/16 v1, 0xff

    if-gt v0, v1, :cond_2

    .line 1461
    const/16 v1, -0x47

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1462
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    goto :goto_0

    .line 1463
    :cond_2
    const v1, 0xffff

    if-gt v0, v1, :cond_3

    .line 1464
    const/16 v1, -0x48

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1465
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_0

    .line 1467
    :cond_3
    const/16 v1, -0x49

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1468
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    .line 1470
    :goto_0
    const/16 v1, 0x53

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1471
    return-void
.end method

.method private addExceptionHandler(IIIZII)V
    .locals 4
    .param p1, "icodeStart"    # I
    .param p2, "icodeEnd"    # I
    .param p3, "handlerStart"    # I
    .param p4, "isFinally"    # Z
    .param p5, "exceptionObjectLocal"    # I
    .param p6, "scopeLocal"    # I

    .line 1496
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    .line 1497
    .local v0, "top":I
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 1498
    .local v1, "table":[I
    if-nez v1, :cond_1

    .line 1499
    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1500
    :cond_0
    const/16 v2, 0xc

    new-array v1, v2, [I

    .line 1501
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    goto :goto_0

    .line 1502
    :cond_1
    array-length v2, v1

    if-ne v2, v0, :cond_2

    .line 1503
    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    new-array v1, v2, [I

    .line 1504
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1505
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 1507
    :cond_2
    :goto_0
    add-int/lit8 v2, v0, 0x0

    aput p1, v1, v2

    .line 1508
    add-int/lit8 v2, v0, 0x1

    aput p2, v1, v2

    .line 1509
    add-int/lit8 v2, v0, 0x2

    aput p3, v1, v2

    .line 1510
    add-int/lit8 v2, v0, 0x3

    aput p4, v1, v2

    .line 1511
    add-int/lit8 v2, v0, 0x4

    aput p5, v1, v2

    .line 1512
    add-int/lit8 v2, v0, 0x5

    aput p6, v1, v2

    .line 1514
    add-int/lit8 v2, v0, 0x6

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    .line 1515
    return-void
.end method

.method private addGoto(Lorg/mozilla/javascript/Node;I)V
    .locals 9
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "gotoOp"    # I

    .line 1247
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1248
    .local v0, "label":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTableTop:I

    if-lt v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1249
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aget v1, v1, v0

    .line 1251
    .local v1, "targetPC":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 1252
    invoke-direct {p0, p2, v1}, Lorg/mozilla/javascript/CodeGenerator;->addBackwardGoto(II)V

    goto :goto_1

    .line 1254
    :cond_1
    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1255
    .local v2, "gotoPC":I
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1256
    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    .line 1257
    .local v3, "top":I
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    if-eqz v4, :cond_2

    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    array-length v4, v4

    if-ne v3, v4, :cond_4

    .line 1258
    :cond_2
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    if-nez v4, :cond_3

    .line 1259
    const/16 v4, 0x28

    new-array v4, v4, [J

    iput-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    goto :goto_0

    .line 1261
    :cond_3
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [J

    .line 1262
    .local v4, "tmp":[J
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    const/4 v6, 0x0

    invoke-static {v5, v6, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1263
    iput-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    .line 1266
    .end local v4    # "tmp":[J
    :cond_4
    :goto_0
    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    .line 1267
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    int-to-long v5, v0

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    int-to-long v7, v2

    or-long/2addr v5, v7

    aput-wide v5, v4, v3

    .line 1269
    .end local v2    # "gotoPC":I
    .end local v3    # "top":I
    :goto_1
    return-void
.end method

.method private addGotoOp(I)V
    .locals 4
    .param p1, "gotoOp"    # I

    .line 1379
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1380
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1381
    .local v1, "top":I
    add-int/lit8 v2, v1, 0x3

    array-length v3, v0

    if-le v2, v3, :cond_0

    .line 1382
    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1384
    :cond_0
    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 1386
    add-int/lit8 v2, v1, 0x1

    add-int/lit8 v2, v2, 0x2

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1387
    return-void
.end method

.method private addIcode(I)V
    .locals 1
    .param p1, "icode"    # I

    .line 1323
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validIcode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1325
    and-int/lit16 v0, p1, 0xff

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1326
    return-void

    .line 1323
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addIndexOp(II)V
    .locals 1
    .param p1, "op"    # I
    .param p2, "index"    # I

    .line 1424
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexPrefix(I)V

    .line 1425
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validIcode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1426
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1428
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1430
    :goto_0
    return-void
.end method

.method private addIndexPrefix(I)V
    .locals 1
    .param p1, "index"    # I

    .line 1474
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1475
    :cond_0
    const/4 v0, 0x6

    if-ge p1, v0, :cond_1

    .line 1476
    rsub-int/lit8 v0, p1, -0x20

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1477
    :cond_1
    const/16 v0, 0xff

    if-gt p1, v0, :cond_2

    .line 1478
    const/16 v0, -0x26

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1479
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    goto :goto_0

    .line 1480
    :cond_2
    const v0, 0xffff

    if-gt p1, v0, :cond_3

    .line 1481
    const/16 v0, -0x27

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1482
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_0

    .line 1484
    :cond_3
    const/16 v0, -0x28

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1485
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    .line 1487
    :goto_0
    return-void
.end method

.method private addInt(I)V
    .locals 4
    .param p1, "i"    # I

    .line 1352
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1353
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1354
    .local v1, "top":I
    add-int/lit8 v2, v1, 0x4

    array-length v3, v0

    if-le v2, v3, :cond_0

    .line 1355
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1357
    :cond_0
    ushr-int/lit8 v2, p1, 0x18

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1358
    add-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v3, p1, 0x10

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1359
    add-int/lit8 v2, v1, 0x2

    ushr-int/lit8 v3, p1, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1360
    add-int/lit8 v2, v1, 0x3

    int-to-byte v3, p1

    aput-byte v3, v0, v2

    .line 1361
    add-int/lit8 v2, v1, 0x4

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1362
    return-void
.end method

.method private addStringOp(ILjava/lang/String;)V
    .locals 1
    .param p1, "op"    # I
    .param p2, "str"    # Ljava/lang/String;

    .line 1415
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addStringPrefix(Ljava/lang/String;)V

    .line 1416
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validIcode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1417
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1419
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1421
    :goto_0
    return-void
.end method

.method private addStringPrefix(Ljava/lang/String;)V
    .locals 2
    .param p1, "str"    # Ljava/lang/String;

    .line 1433
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/ObjToIntMap;->get(Ljava/lang/Object;I)I

    move-result v0

    .line 1434
    .local v0, "index":I
    if-ne v0, v1, :cond_0

    .line 1435
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->size()I

    move-result v0

    .line 1436
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 1438
    :cond_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 1439
    rsub-int/lit8 v1, v0, -0x29

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1440
    :cond_1
    const/16 v1, 0xff

    if-gt v0, v1, :cond_2

    .line 1441
    const/16 v1, -0x2d

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1442
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    goto :goto_0

    .line 1443
    :cond_2
    const v1, 0xffff

    if-gt v0, v1, :cond_3

    .line 1444
    const/16 v1, -0x2e

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1445
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_0

    .line 1447
    :cond_3
    const/16 v1, -0x2f

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1448
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    .line 1450
    :goto_0
    return-void
.end method

.method private addToken(I)V
    .locals 1
    .param p1, "token"    # I

    .line 1318
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validTokenCode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1319
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1320
    return-void

    .line 1318
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addUint16(I)V
    .locals 4
    .param p1, "value"    # I

    .line 1340
    const/high16 v0, -0x10000

    and-int/2addr v0, p1

    if-nez v0, :cond_1

    .line 1341
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1342
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1343
    .local v1, "top":I
    add-int/lit8 v2, v1, 0x2

    array-length v3, v0

    if-le v2, v3, :cond_0

    .line 1344
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1346
    :cond_0
    ushr-int/lit8 v2, p1, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1347
    add-int/lit8 v2, v1, 0x1

    int-to-byte v3, p1

    aput-byte v3, v0, v2

    .line 1348
    add-int/lit8 v2, v1, 0x2

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1349
    return-void

    .line 1340
    .end local v0    # "array":[B
    .end local v1    # "top":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addUint8(I)V
    .locals 3
    .param p1, "value"    # I

    .line 1329
    and-int/lit16 v0, p1, -0x100

    if-nez v0, :cond_1

    .line 1330
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1331
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1332
    .local v1, "top":I
    array-length v2, v0

    if-ne v1, v2, :cond_0

    .line 1333
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1335
    :cond_0
    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 1336
    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1337
    return-void

    .line 1329
    .end local v0    # "array":[B
    .end local v1    # "top":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addVarOp(II)V
    .locals 1
    .param p1, "op"    # I
    .param p2, "varIndex"    # I

    .line 1390
    const/16 v0, 0x80

    sparse-switch p1, :sswitch_data_0

    .line 1411
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 1392
    :sswitch_0
    if-ge p2, v0, :cond_0

    .line 1393
    const/16 v0, -0x3d

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1394
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1395
    return-void

    .line 1397
    :cond_0
    const/16 v0, -0x3c

    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1398
    return-void

    .line 1401
    :sswitch_1
    if-ge p2, v0, :cond_2

    .line 1402
    const/16 v0, 0x37

    if-ne p1, v0, :cond_1

    const/16 v0, -0x30

    goto :goto_0

    :cond_1
    const/16 v0, -0x31

    :goto_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1403
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1404
    return-void

    .line 1408
    :cond_2
    :sswitch_2
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1409
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7 -> :sswitch_2
        0x37 -> :sswitch_1
        0x38 -> :sswitch_1
        0xa0 -> :sswitch_0
    .end sparse-switch
.end method

.method private allocLocal()I
    .locals 3

    .line 1544
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    .line 1545
    .local v0, "localSlot":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    .line 1546
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsMaxLocals:I

    if-le v1, v2, :cond_0

    .line 1547
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    iput v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxLocals:I

    .line 1549
    :cond_0
    return v0
.end method

.method private static badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 271
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private fixLabelGotos()V
    .locals 7

    .line 1272
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    if-ge v0, v1, :cond_1

    .line 1273
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    aget-wide v2, v1, v0

    .line 1274
    .local v2, "fixup":J
    const/16 v1, 0x20

    shr-long v4, v2, v1

    long-to-int v1, v4

    .line 1275
    .local v1, "label":I
    long-to-int v4, v2

    .line 1276
    .local v4, "jumpSource":I
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aget v5, v5, v1

    .line 1277
    .local v5, "pc":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 1281
    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveGoto(II)V

    .line 1272
    .end local v1    # "label":I
    .end local v2    # "fixup":J
    .end local v4    # "jumpSource":I
    .end local v5    # "pc":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1279
    .restart local v1    # "label":I
    .restart local v2    # "fixup":J
    .restart local v4    # "jumpSource":I
    .restart local v5    # "pc":I
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 1283
    .end local v0    # "i":I
    .end local v1    # "label":I
    .end local v2    # "fixup":J
    .end local v4    # "jumpSource":I
    .end local v5    # "pc":I
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    .line 1284
    return-void
.end method

.method private generateCallFunAndThis(Lorg/mozilla/javascript/Node;)V
    .locals 6
    .param p1, "left"    # Lorg/mozilla/javascript/Node;

    .line 1048
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1049
    .local v0, "type":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    .line 1078
    invoke-direct {p0, p1, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1080
    const/16 v2, -0x12

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1081
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_0

    .line 1052
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 1054
    .local v1, "name":Ljava/lang/String;
    const/16 v2, -0xf

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1055
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1056
    goto :goto_0

    .line 1061
    .end local v1    # "name":Ljava/lang/String;
    :sswitch_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1062
    .local v3, "target":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1063
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1064
    .local v4, "id":Lorg/mozilla/javascript/Node;
    const/16 v5, 0x21

    if-ne v0, v5, :cond_0

    .line 1065
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v2

    .line 1067
    .local v2, "property":Ljava/lang/String;
    const/16 v5, -0x10

    invoke-direct {p0, v5, v2}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1068
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1069
    .end local v2    # "property":Ljava/lang/String;
    goto :goto_0

    .line 1070
    :cond_0
    invoke-direct {p0, v4, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1072
    const/16 v1, -0x11

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1074
    nop

    .line 1084
    .end local v3    # "target":Lorg/mozilla/javascript/Node;
    .end local v4    # "id":Lorg/mozilla/javascript/Node;
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_1
        0x24 -> :sswitch_1
        0x27 -> :sswitch_0
    .end sparse-switch
.end method

.method private generateFunctionICode()V
    .locals 4

    .line 98
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsInFunctionFlag:Z

    .line 100
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 102
    .local v1, "theFunction":Lorg/mozilla/javascript/ast/FunctionNode;
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v3

    iput v3, v2, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    .line 103
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v3

    iput-boolean v3, v2, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    .line 104
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 105
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    .line 107
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 108
    const/16 v2, -0x3e

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 109
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getBaseLineno()I

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 111
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->isInStrictMode()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 112
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-boolean v0, v2, Lorg/mozilla/javascript/InterpreterData;->isStrict:Z

    .line 114
    :cond_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 115
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-boolean v0, v2, Lorg/mozilla/javascript/InterpreterData;->isES6Generator:Z

    .line 118
    :cond_3
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    instance-of v2, v2, Lorg/mozilla/javascript/ast/VariableInitializer;

    iput-boolean v2, v0, Lorg/mozilla/javascript/InterpreterData;->declaredAsVar:Z

    .line 120
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->generateICodeFromTree(Lorg/mozilla/javascript/Node;)V

    .line 121
    return-void
.end method

.method private generateICodeFromTree(Lorg/mozilla/javascript/Node;)V
    .locals 6
    .param p1, "tree"    # Lorg/mozilla/javascript/Node;

    .line 124
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateNestedFunctions()V

    .line 126
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateRegExpLiterals()V

    .line 128
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateTemplateLiterals()V

    .line 130
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 131
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->fixLabelGotos()V

    .line 133
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    if-nez v1, :cond_0

    .line 134
    const/16 v1, 0x41

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 137
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    array-length v1, v1

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    if-eq v1, v2, :cond_1

    .line 140
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    new-array v1, v1, [B

    .line 141
    .local v1, "tmp":[B
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    invoke-static {v2, v0, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 142
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 144
    .end local v1    # "tmp":[B
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 145
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    goto :goto_1

    .line 147
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ObjToIntMap;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, v1, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    .line 148
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->newIterator()Lorg/mozilla/javascript/ObjToIntMap$Iterator;

    move-result-object v1

    .line 149
    .local v1, "iter":Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->start()V

    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->done()Z

    move-result v3

    if-nez v3, :cond_4

    .line 150
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 151
    .local v3, "str":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->getValue()I

    move-result v4

    .line 152
    .local v4, "index":I
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    aget-object v5, v5, v4

    if-eqz v5, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 153
    :cond_3
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    aput-object v3, v5, v4

    .line 149
    .end local v3    # "str":Ljava/lang/String;
    .end local v4    # "index":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->next()V

    goto :goto_0

    .line 156
    .end local v1    # "iter":Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    :cond_4
    :goto_1
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    if-nez v1, :cond_5

    .line 157
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    goto :goto_2

    .line 158
    :cond_5
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    array-length v1, v1

    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    if-eq v1, v3, :cond_6

    .line 159
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    new-array v1, v1, [D

    .line 160
    .local v1, "tmp":[D
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    iget v4, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    invoke-static {v3, v0, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 161
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v3, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    .line 163
    .end local v1    # "tmp":[D
    :cond_6
    :goto_2
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->size()I

    move-result v1

    if-nez v1, :cond_7

    .line 164
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    goto :goto_4

    .line 166
    :cond_7
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ObjToIntMap;->size()I

    move-result v2

    new-array v2, v2, [Ljava/math/BigInteger;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    .line 167
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->newIterator()Lorg/mozilla/javascript/ObjToIntMap$Iterator;

    move-result-object v1

    .line 168
    .local v1, "iter":Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->start()V

    :goto_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->done()Z

    move-result v2

    if-nez v2, :cond_9

    .line 169
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/math/BigInteger;

    .line 170
    .local v2, "bigInt":Ljava/math/BigInteger;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->getValue()I

    move-result v3

    .line 171
    .local v3, "index":I
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v4, v4, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    aget-object v4, v4, v3

    if-eqz v4, :cond_8

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 172
    :cond_8
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v4, v4, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    aput-object v2, v4, v3

    .line 168
    .end local v2    # "bigInt":Ljava/math/BigInteger;
    .end local v3    # "index":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->next()V

    goto :goto_3

    .line 175
    .end local v1    # "iter":Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    :cond_9
    :goto_4
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    if-eqz v1, :cond_a

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    array-length v1, v1

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    if-eq v1, v2, :cond_a

    .line 176
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    new-array v1, v1, [I

    .line 177
    .local v1, "tmp":[I
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    invoke-static {v2, v0, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 178
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v0, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 181
    .end local v1    # "tmp":[I
    :cond_a
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v1

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->itsMaxVars:I

    .line 184
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxVars:I

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsMaxLocals:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsMaxStack:I

    add-int/2addr v1, v2

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->itsMaxFrameArray:I

    .line 186
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarNames()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    .line 187
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarConst()[Z

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/InterpreterData;->argIsConst:[Z

    .line 188
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamCount()I

    move-result v1

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->argCount:I

    .line 189
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->hasRestParameter()Z

    move-result v1

    iput-boolean v1, v0, Lorg/mozilla/javascript/InterpreterData;->argsHasRest:Z

    .line 191
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getEncodedSourceStart()I

    move-result v1

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->encodedSourceStart:I

    .line 192
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getEncodedSourceEnd()I

    move-result v1

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->encodedSourceEnd:I

    .line 194
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v0

    if-eqz v0, :cond_b

    .line 195
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->toArray()[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/InterpreterData;->literalIds:[Ljava/lang/Object;

    .line 199
    :cond_b
    return-void
.end method

.method private generateNestedFunctions()V
    .locals 8

    .line 202
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v0

    .line 203
    .local v0, "functionCount":I
    if-nez v0, :cond_0

    return-void

    .line 205
    :cond_0
    new-array v1, v0, [Lorg/mozilla/javascript/InterpreterData;

    .line 206
    .local v1, "array":[Lorg/mozilla/javascript/InterpreterData;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 207
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v3

    .line 208
    .local v3, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    new-instance v4, Lorg/mozilla/javascript/CodeGenerator;

    invoke-direct {v4}, Lorg/mozilla/javascript/CodeGenerator;-><init>()V

    .line 209
    .local v4, "gen":Lorg/mozilla/javascript/CodeGenerator;
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    iput-object v5, v4, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 210
    iput-object v3, v4, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 211
    new-instance v5, Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/InterpreterData;-><init>(Lorg/mozilla/javascript/InterpreterData;)V

    iput-object v5, v4, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    .line 212
    invoke-direct {v4}, Lorg/mozilla/javascript/CodeGenerator;->generateFunctionICode()V

    .line 213
    iget-object v5, v4, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    aput-object v5, v1, v2

    .line 215
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 216
    .local v5, "fnParent":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v6, v5, Lorg/mozilla/javascript/ast/AstRoot;

    if-nez v6, :cond_1

    instance-of v6, v5, Lorg/mozilla/javascript/ast/Scope;

    if-nez v6, :cond_1

    instance-of v6, v5, Lorg/mozilla/javascript/ast/Block;

    if-nez v6, :cond_1

    .line 219
    iget-object v6, v4, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    const/4 v7, 0x1

    iput-boolean v7, v6, Lorg/mozilla/javascript/InterpreterData;->declaredAsFunctionExpression:Z

    .line 206
    .end local v3    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v4    # "gen":Lorg/mozilla/javascript/CodeGenerator;
    .end local v5    # "fnParent":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 222
    .end local v2    # "i":I
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsNestedFunctions:[Lorg/mozilla/javascript/InterpreterData;

    .line 223
    return-void
.end method

.method private generateRegExpLiterals()V
    .locals 8

    .line 226
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpCount()I

    move-result v0

    .line 227
    .local v0, "N":I
    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    .line 230
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v2

    .line 231
    .local v2, "rep":Lorg/mozilla/javascript/RegExpProxy;
    new-array v3, v0, [Ljava/lang/Object;

    .line 232
    .local v3, "array":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-eq v4, v0, :cond_1

    .line 233
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpString(I)Ljava/lang/String;

    move-result-object v5

    .line 234
    .local v5, "string":Ljava/lang/String;
    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpFlags(I)Ljava/lang/String;

    move-result-object v6

    .line 235
    .local v6, "flags":Ljava/lang/String;
    invoke-interface {v2, v1, v5, v6}, Lorg/mozilla/javascript/RegExpProxy;->compileRegExp(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    aput-object v7, v3, v4

    .line 232
    .end local v5    # "string":Ljava/lang/String;
    .end local v6    # "flags":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 237
    .end local v4    # "i":I
    :cond_1
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v3, v4, Lorg/mozilla/javascript/InterpreterData;->itsRegExpLiterals:[Ljava/lang/Object;

    .line 238
    return-void
.end method

.method private generateTemplateLiterals()V
    .locals 10

    .line 241
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralCount()I

    move-result v0

    .line 242
    .local v0, "N":I
    if-nez v0, :cond_0

    return-void

    .line 244
    :cond_0
    new-array v1, v0, [Ljava/lang/Object;

    .line 245
    .local v1, "array":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 246
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralStrings(I)Ljava/util/List;

    move-result-object v3

    .line 247
    .local v3, "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    const/4 v4, 0x0

    .line 248
    .local v4, "j":I
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    .line 249
    .local v5, "values":[Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 250
    .local v7, "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    add-int/lit8 v8, v4, 0x1

    .end local v4    # "j":I
    .local v8, "j":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v4

    .line 251
    add-int/lit8 v4, v8, 0x1

    .end local v8    # "j":I
    .restart local v4    # "j":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getRawValue()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v8

    .line 252
    .end local v7    # "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    goto :goto_1

    .line 253
    :cond_1
    aput-object v5, v1, v2

    .line 245
    .end local v3    # "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    .end local v4    # "j":I
    .end local v5    # "values":[Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 255
    .end local v2    # "i":I
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsTemplateLiterals:[Ljava/lang/Object;

    .line 256
    return-void
.end method

.method private getDoubleIndex(D)I
    .locals 4
    .param p1, "num"    # D

    .line 1365
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    .line 1366
    .local v0, "index":I
    if-nez v0, :cond_0

    .line 1367
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    const/16 v2, 0x40

    new-array v2, v2, [D

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    goto :goto_0

    .line 1368
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    array-length v1, v1

    if-ne v1, v0, :cond_1

    .line 1369
    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [D

    .line 1370
    .local v1, "na":[D
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1371
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    .line 1373
    .end local v1    # "na":[D
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    aput-wide p1, v1, v0

    .line 1374
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    .line 1375
    return v0
.end method

.method private static getLocalBlockRef(Lorg/mozilla/javascript/Node;)I
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 1211
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Node;

    .line 1212
    .local v0, "localBlock":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v1

    return v1
.end method

.method private getTargetLabel(Lorg/mozilla/javascript/Node;)I
    .locals 5
    .param p1, "target"    # Lorg/mozilla/javascript/Node;

    .line 1216
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->labelId()I

    move-result v0

    .line 1217
    .local v0, "label":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1218
    return v0

    .line 1220
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTableTop:I

    .line 1221
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    array-length v2, v2

    if-ne v0, v2, :cond_3

    .line 1222
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    if-nez v2, :cond_2

    .line 1223
    const/16 v2, 0x20

    new-array v2, v2, [I

    iput-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    goto :goto_0

    .line 1225
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [I

    .line 1226
    .local v2, "tmp":[I
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1227
    iput-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    .line 1230
    .end local v2    # "tmp":[I
    :cond_3
    :goto_0
    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTableTop:I

    .line 1231
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aput v1, v2, v0

    .line 1233
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->labelId(I)V

    .line 1234
    return v0
.end method

.method private increaseICodeCapacity(I)[B
    .locals 5
    .param p1, "extraSize"    # I

    .line 1518
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    array-length v0, v0

    .line 1519
    .local v0, "capacity":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1520
    .local v1, "top":I
    add-int v2, v1, p1

    if-le v2, v0, :cond_1

    .line 1521
    mul-int/lit8 v0, v0, 0x2

    .line 1522
    add-int v2, v1, p1

    if-le v2, v0, :cond_0

    .line 1523
    add-int v0, v1, p1

    .line 1525
    :cond_0
    new-array v2, v0, [B

    .line 1526
    .local v2, "array":[B
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1527
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v3, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1528
    return-object v2

    .line 1520
    .end local v2    # "array":[B
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private markTargetLabel(Lorg/mozilla/javascript/Node;)V
    .locals 3
    .param p1, "target"    # Lorg/mozilla/javascript/Node;

    .line 1238
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1239
    .local v0, "label":I
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aget v1, v1, v0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1241
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1243
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    aput v2, v1, v0

    .line 1244
    return-void
.end method

.method private releaseLocal(I)V
    .locals 1
    .param p1, "localSlot"    # I

    .line 1553
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    .line 1554
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    if-eq p1, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1555
    :cond_0
    return-void
.end method

.method private resolveForwardGoto(I)V
    .locals 2
    .param p1, "fromPC"    # I

    .line 1296
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    add-int/lit8 v1, p1, 0x3

    if-lt v0, v1, :cond_0

    .line 1297
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/CodeGenerator;->resolveGoto(II)V

    .line 1298
    return-void

    .line 1296
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private resolveGoto(II)V
    .locals 5
    .param p1, "fromPC"    # I
    .param p2, "jumpPC"    # I

    .line 1301
    sub-int v0, p2, p1

    .line 1303
    .local v0, "offset":I
    if-ltz v0, :cond_1

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1304
    :cond_1
    :goto_0
    add-int/lit8 v1, p1, 0x1

    .line 1305
    .local v1, "offsetSite":I
    int-to-short v2, v0

    if-eq v0, v2, :cond_3

    .line 1306
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Lorg/mozilla/javascript/UintMap;

    if-nez v2, :cond_2

    .line 1307
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    new-instance v3, Lorg/mozilla/javascript/UintMap;

    invoke-direct {v3}, Lorg/mozilla/javascript/UintMap;-><init>()V

    iput-object v3, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Lorg/mozilla/javascript/UintMap;

    .line 1309
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Lorg/mozilla/javascript/UintMap;

    invoke-virtual {v2, v1, p2}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 1310
    const/4 v0, 0x0

    .line 1312
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1313
    .local v2, "array":[B
    shr-int/lit8 v3, v0, 0x8

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    .line 1314
    add-int/lit8 v3, v1, 0x1

    int-to-byte v4, v0

    aput-byte v4, v2, v3

    .line 1315
    return-void
.end method

.method private stackChange(I)V
    .locals 2
    .param p1, "change"    # I

    .line 1532
    if-gtz p1, :cond_0

    .line 1533
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    goto :goto_0

    .line 1535
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    add-int/2addr v0, p1

    .line 1536
    .local v0, "newDepth":I
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxStack:I

    if-le v0, v1, :cond_1

    .line 1537
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput v0, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxStack:I

    .line 1539
    :cond_1
    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    .line 1541
    .end local v0    # "newDepth":I
    :goto_0
    return-void
.end method

.method private updateLineNumber(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/Node;

    .line 259
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v0

    .line 260
    .local v0, "lineno":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    if-eq v0, v1, :cond_1

    if-ltz v0, :cond_1

    .line 261
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->firstLinePC:I

    if-gez v1, :cond_0

    .line 262
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput v0, v1, Lorg/mozilla/javascript/InterpreterData;->firstLinePC:I

    .line 264
    :cond_0
    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    .line 265
    const/16 v1, -0x1a

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 266
    const v1, 0xffff

    and-int/2addr v1, v0

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 268
    :cond_1
    return-void
.end method

.method private visitArrayComprehension(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "initStmt"    # Lorg/mozilla/javascript/Node;
    .param p3, "expr"    # Lorg/mozilla/javascript/Node;

    .line 1206
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    invoke-direct {p0, p2, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 1207
    const/4 v0, 0x0

    invoke-direct {p0, p3, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1208
    return-void
.end method

.method private visitExpression(Lorg/mozilla/javascript/Node;I)V
    .locals 13
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "contextFlags"    # I

    .line 555
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 556
    .local v0, "type":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 557
    .local v1, "child":Lorg/mozilla/javascript/Node;
    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    .line 558
    .local v2, "savedStackDepth":I
    const/16 v3, 0x37

    const/16 v4, -0x32

    const/4 v5, 0x7

    const/4 v6, 0x4

    const v7, 0xffff

    const/4 v8, -0x4

    const/4 v9, 0x2

    const/4 v10, -0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    packed-switch v0, :pswitch_data_0

    .line 1039
    :pswitch_0
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 1035
    :pswitch_1
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->visitTemplateLiteral(Lorg/mozilla/javascript/Node;)V

    .line 1036
    goto/16 :goto_e

    .line 1024
    :pswitch_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1025
    .local v3, "enterWith":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1026
    .local v4, "with":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-direct {p0, v5, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1027
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1028
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1029
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-direct {p0, v5, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1030
    const/4 v5, 0x3

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1031
    goto/16 :goto_e

    .line 960
    .end local v3    # "enterWith":Lorg/mozilla/javascript/Node;
    .end local v4    # "with":Lorg/mozilla/javascript/Node;
    :pswitch_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-direct {p0, p1, v1, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitArrayComprehension(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 961
    goto/16 :goto_e

    .line 918
    :pswitch_4
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v3, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 919
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v3

    .line 920
    .local v3, "index":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 921
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 922
    const/16 v4, 0xa0

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 924
    .end local v3    # "index":I
    goto/16 :goto_e

    .line 829
    :pswitch_5
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 830
    .local v3, "name":Ljava/lang/String;
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 831
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 832
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 833
    const/16 v4, -0x3b

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 834
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 836
    .end local v3    # "name":Ljava/lang/String;
    goto/16 :goto_e

    .line 989
    :pswitch_6
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 990
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 991
    const/16 v3, -0x35

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 992
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 993
    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 994
    .local v3, "queryPC":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-direct {p0, v4, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 995
    const/16 v4, -0x36

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addBackwardGoto(II)V

    .line 997
    .end local v3    # "queryPC":I
    goto/16 :goto_e

    .line 598
    :pswitch_7
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 599
    goto/16 :goto_e

    .line 840
    :pswitch_8
    const/4 v4, -0x1

    .line 843
    .local v4, "index":I
    iget-boolean v5, p0, Lorg/mozilla/javascript/CodeGenerator;->itsInFunctionFlag:Z

    if-eqz v5, :cond_1

    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-nez v5, :cond_1

    .line 844
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v4

    .line 845
    :cond_1
    if-ne v4, v10, :cond_2

    .line 846
    const/16 v3, -0xe

    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v3, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 847
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_0

    .line 849
    :cond_2
    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 850
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 851
    const/16 v3, 0x20

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 854
    .end local v4    # "index":I
    :goto_0
    goto/16 :goto_e

    .line 561
    :pswitch_9
    invoke-virtual {p1, v11}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v3

    .line 562
    .local v3, "fnIndex":I
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v4

    .line 564
    .local v4, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v5

    if-eq v5, v9, :cond_4

    .line 565
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v5

    if-ne v5, v6, :cond_3

    goto :goto_1

    .line 566
    :cond_3
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 568
    :cond_4
    :goto_1
    const/16 v5, -0x13

    invoke-direct {p0, v5, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 569
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 571
    .end local v3    # "fnIndex":I
    .end local v4    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    goto/16 :goto_e

    .line 865
    :pswitch_a
    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitIncDec(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 866
    goto/16 :goto_e

    .line 652
    :pswitch_b
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 653
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 654
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 655
    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 656
    .local v3, "afterSecondJumpStart":I
    const/16 v4, 0x6d

    if-ne v0, v4, :cond_5

    goto :goto_2

    :cond_5
    const/4 v5, 0x6

    :goto_2
    move v4, v5

    .line 657
    .local v4, "jump":I
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 658
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 659
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 660
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 661
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 663
    and-int/lit8 v5, p2, 0x1

    invoke-direct {p0, v1, v5}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 664
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 666
    .end local v3    # "afterSecondJumpStart":I
    .end local v4    # "jump":I
    goto/16 :goto_e

    .line 670
    :pswitch_c
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 671
    .local v3, "ifThen":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 672
    .local v4, "ifElse":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 673
    iget v6, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 674
    .local v6, "elseJumpStart":I
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 675
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 677
    and-int/lit8 v5, p2, 0x1

    invoke-direct {p0, v3, v5}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 678
    iget v5, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 679
    .local v5, "afterElseJumpStart":I
    const/4 v7, 0x5

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 680
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 681
    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    .line 683
    and-int/lit8 v7, p2, 0x1

    invoke-direct {p0, v4, v7}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 684
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 686
    .end local v3    # "ifThen":Lorg/mozilla/javascript/Node;
    .end local v4    # "ifElse":Lorg/mozilla/javascript/Node;
    .end local v5    # "afterElseJumpStart":I
    .end local v6    # "elseJumpStart":I
    goto/16 :goto_e

    .line 583
    :pswitch_d
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 584
    .local v3, "lastChild":Lorg/mozilla/javascript/Node;
    :goto_3
    if-eq v1, v3, :cond_6

    .line 585
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 586
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 587
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 588
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_3

    .line 591
    :cond_6
    and-int/lit8 v4, p2, 0x1

    invoke-direct {p0, v1, v4}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 593
    .end local v3    # "lastChild":Lorg/mozilla/javascript/Node;
    goto/16 :goto_e

    .line 942
    :pswitch_e
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getBigInt()Ljava/math/BigInteger;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addBigInt(Ljava/math/BigInteger;)V

    .line 943
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 944
    goto/16 :goto_e

    .line 973
    :pswitch_f
    const/16 v3, 0x10

    invoke-virtual {p1, v3, v12}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v3

    .line 975
    .local v3, "memberTypeFlags":I
    const/4 v4, 0x0

    .line 977
    .local v4, "childCount":I
    :cond_7
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 978
    add-int/2addr v4, v11

    .line 979
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 980
    if-nez v1, :cond_7

    .line 981
    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 982
    rsub-int/lit8 v5, v4, 0x1

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 984
    .end local v3    # "memberTypeFlags":I
    .end local v4    # "childCount":I
    goto/16 :goto_e

    .line 1002
    :pswitch_10
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1003
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1004
    goto/16 :goto_e

    .line 1008
    :pswitch_11
    if-eqz v1, :cond_8

    .line 1009
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    goto :goto_4

    .line 1011
    :cond_8
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1012
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1014
    :goto_4
    const/16 v3, 0x49

    if-ne v0, v3, :cond_9

    .line 1015
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_5

    .line 1017
    :cond_9
    const/16 v3, -0x42

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1019
    :goto_5
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v3

    and-int/2addr v3, v7

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 1020
    goto/16 :goto_e

    .line 964
    :pswitch_12
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 965
    const/16 v3, 0x11

    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 966
    goto/16 :goto_e

    .line 801
    :pswitch_13
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 802
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 803
    const/16 v3, 0x92

    if-ne v0, v3, :cond_a

    .line 804
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 805
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 806
    const/16 v3, 0x44

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 808
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 810
    :cond_a
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 811
    const/16 v3, 0x45

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 812
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 813
    goto/16 :goto_e

    .line 756
    :pswitch_14
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 757
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 758
    goto/16 :goto_e

    .line 956
    :pswitch_15
    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 957
    goto/16 :goto_e

    .line 937
    :pswitch_16
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v3

    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 938
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 939
    goto/16 :goto_e

    .line 908
    :pswitch_17
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v3, :cond_b

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 909
    :cond_b
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v3

    .line 910
    .local v3, "index":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 911
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 912
    const/16 v4, 0x38

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 914
    .end local v3    # "index":I
    goto/16 :goto_e

    .line 899
    :pswitch_18
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v4, v4, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v4, :cond_c

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 900
    :cond_c
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v4, p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v4

    .line 901
    .local v4, "index":I
    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 902
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 904
    .end local v4    # "index":I
    goto/16 :goto_e

    .line 575
    :pswitch_19
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v3

    .line 576
    .local v3, "localIndex":I
    const/16 v4, 0x36

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 577
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 579
    .end local v3    # "localIndex":I
    goto/16 :goto_e

    .line 948
    :pswitch_1a
    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v3

    .line 949
    .local v3, "index":I
    const/16 v4, 0x30

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 950
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 952
    .end local v3    # "index":I
    goto/16 :goto_e

    .line 931
    :pswitch_1b
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 932
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 933
    goto/16 :goto_e

    .line 870
    :pswitch_1c
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v3

    .line 871
    .local v3, "num":D
    double-to-int v5, v3

    .line 872
    .local v5, "inum":I
    int-to-double v8, v5

    cmpl-double v6, v8, v3

    if-nez v6, :cond_10

    .line 873
    if-nez v5, :cond_d

    .line 874
    const/16 v6, -0x33

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 876
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    div-double/2addr v6, v3

    const-wide/16 v8, 0x0

    cmpg-double v6, v6, v8

    if-gez v6, :cond_11

    .line 877
    const/16 v6, 0x1d

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_6

    .line 879
    :cond_d
    if-ne v5, v11, :cond_e

    .line 880
    const/16 v6, -0x34

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_6

    .line 881
    :cond_e
    int-to-short v6, v5

    if-ne v6, v5, :cond_f

    .line 882
    const/16 v6, -0x1b

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 884
    and-int v6, v5, v7

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_6

    .line 886
    :cond_f
    const/16 v6, -0x1c

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 887
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    goto :goto_6

    .line 890
    :cond_10
    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/CodeGenerator;->getDoubleIndex(D)I

    move-result v6

    .line 891
    .local v6, "index":I
    const/16 v7, 0x28

    invoke-direct {p0, v7, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 893
    .end local v6    # "index":I
    :cond_11
    :goto_6
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 895
    .end local v3    # "num":D
    .end local v5    # "inum":I
    goto/16 :goto_e

    .line 859
    :pswitch_1d
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 860
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 861
    goto/16 :goto_e

    .line 782
    :pswitch_1e
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 783
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 784
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 785
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 786
    const/16 v3, 0x90

    const/4 v4, -0x2

    if-ne v0, v3, :cond_12

    .line 787
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 788
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 789
    const/16 v3, 0x24

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 790
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 792
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 794
    :cond_12
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 795
    const/16 v3, 0x25

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 796
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 797
    goto/16 :goto_e

    .line 763
    :pswitch_1f
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 764
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 765
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 766
    .local v3, "property":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 767
    const/16 v4, 0x8f

    if-ne v0, v4, :cond_13

    .line 768
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 769
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 770
    const/16 v4, 0x21

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 772
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 774
    :cond_13
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 775
    const/16 v4, 0x23

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 776
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 778
    .end local v3    # "property":Ljava/lang/String;
    goto/16 :goto_e

    .line 690
    :pswitch_20
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 691
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 692
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 693
    goto/16 :goto_e

    .line 696
    :pswitch_21
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    const/16 v4, 0x31

    if-ne v3, v4, :cond_14

    goto :goto_7

    :cond_14
    move v11, v12

    :goto_7
    move v3, v11

    .line 697
    .local v3, "isName":Z
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 698
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 699
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 700
    if-eqz v3, :cond_15

    .line 702
    invoke-direct {p0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_8

    .line 704
    :cond_15
    const/16 v4, 0x1f

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 706
    :goto_8
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 707
    goto/16 :goto_e

    .line 605
    .end local v3    # "isName":Z
    :pswitch_22
    const/16 v3, 0x1e

    if-ne v0, v3, :cond_16

    .line 606
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    goto :goto_9

    .line 608
    :cond_16
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->generateCallFunAndThis(Lorg/mozilla/javascript/Node;)V

    .line 610
    :goto_9
    const/4 v4, 0x0

    .line 611
    .local v4, "argCount":I
    :goto_a
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v5

    move-object v1, v5

    if-eqz v5, :cond_17

    .line 612
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 613
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 615
    :cond_17
    const/16 v5, 0xa

    invoke-virtual {p1, v5, v12}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    .line 616
    .local v5, "callType":I
    const/16 v6, 0x47

    if-eq v0, v6, :cond_19

    if-eqz v5, :cond_19

    .line 618
    const/16 v6, -0x15

    invoke-direct {p0, v6, v4}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 619
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 620
    if-ne v0, v3, :cond_18

    goto :goto_b

    :cond_18
    move v11, v12

    :goto_b
    invoke-direct {p0, v11}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 621
    iget v6, p0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v6, v7

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_c

    .line 626
    :cond_19
    const/16 v6, 0x26

    if-ne v0, v6, :cond_1a

    and-int/lit8 v6, p2, 0x1

    if-eqz v6, :cond_1a

    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 628
    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->isGenerateDebugInfo()Z

    move-result v6

    if-nez v6, :cond_1a

    iget-boolean v6, p0, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    if-nez v6, :cond_1a

    .line 630
    const/16 v0, -0x37

    .line 632
    :cond_1a
    invoke-direct {p0, v0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 635
    :goto_c
    if-ne v0, v3, :cond_1b

    .line 637
    neg-int v3, v4

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_d

    .line 641
    :cond_1b
    rsub-int/lit8 v3, v4, -0x1

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 643
    :goto_d
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsMaxCalleeArgs:I

    if-le v4, v3, :cond_1c

    .line 644
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput v4, v3, Lorg/mozilla/javascript/InterpreterData;->itsMaxCalleeArgs:I

    .line 647
    .end local v4    # "argCount":I
    .end local v5    # "callType":I
    :cond_1c
    goto :goto_e

    .line 745
    :pswitch_23
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 746
    const/16 v3, 0x82

    if-ne v0, v3, :cond_1d

    .line 747
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 748
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_e

    .line 750
    :cond_1d
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 752
    goto :goto_e

    .line 732
    :pswitch_24
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 733
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 734
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 735
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 736
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 737
    goto :goto_e

    .line 818
    :pswitch_25
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 819
    .local v3, "name":Ljava/lang/String;
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 820
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 821
    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 822
    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 823
    invoke-direct {p0, v10}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 825
    .end local v3    # "name":Ljava/lang/String;
    nop

    .line 1041
    :goto_e
    add-int/lit8 v3, v2, 0x1

    iget v4, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    if-eq v3, v4, :cond_1e

    .line 1042
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1044
    :cond_1e
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_25
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_23
        :pswitch_20
        :pswitch_20
        :pswitch_1f
        :pswitch_24
        :pswitch_1e
        :pswitch_22
        :pswitch_1d
        :pswitch_1c
        :pswitch_1d
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_24
        :pswitch_24
        :pswitch_1a
        :pswitch_1d
        :pswitch_0
        :pswitch_0
        :pswitch_24
        :pswitch_24
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_16
        :pswitch_16
        :pswitch_1b
        :pswitch_0
        :pswitch_15
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_14
        :pswitch_22
        :pswitch_12
        :pswitch_11
        :pswitch_25
        :pswitch_24
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_d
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
        :pswitch_c
        :pswitch_0
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_0
        :pswitch_9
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
        :pswitch_23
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
        :pswitch_8
        :pswitch_7
        :pswitch_1f
        :pswitch_1e
        :pswitch_0
        :pswitch_13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_11
        :pswitch_1
    .end packed-switch
.end method

.method private visitIncDec(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1087
    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v0

    .line 1088
    .local v0, "incrDecrMask":I
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    .line 1089
    .local v1, "childType":I
    const/4 v2, 0x1

    const/4 v3, 0x0

    sparse-switch v1, :sswitch_data_0

    .line 1137
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1129
    :sswitch_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1130
    .local v2, "ref":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1131
    const/16 v3, -0xb

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1132
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1133
    goto :goto_0

    .line 1092
    .end local v2    # "ref":Lorg/mozilla/javascript/Node;
    :sswitch_1
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v3, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1093
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, p2}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v3

    .line 1094
    .local v3, "i":I
    const/4 v4, -0x7

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 1095
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1096
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1097
    goto :goto_0

    .line 1101
    .end local v3    # "i":I
    :sswitch_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 1102
    .local v3, "name":Ljava/lang/String;
    const/4 v4, -0x8

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1103
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1104
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1105
    goto :goto_0

    .line 1118
    .end local v3    # "name":Ljava/lang/String;
    :sswitch_3
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1119
    .local v2, "object":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1120
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1121
    .local v4, "index":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1122
    const/16 v3, -0xa

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1123
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1124
    const/4 v3, -0x1

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1125
    goto :goto_0

    .line 1109
    .end local v2    # "object":Lorg/mozilla/javascript/Node;
    .end local v4    # "index":Lorg/mozilla/javascript/Node;
    :sswitch_4
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1110
    .restart local v2    # "object":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1111
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 1112
    .local v3, "property":Ljava/lang/String;
    const/16 v4, -0x9

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1113
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1114
    nop

    .line 1140
    .end local v2    # "object":Lorg/mozilla/javascript/Node;
    .end local v3    # "property":Ljava/lang/String;
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_4
        0x24 -> :sswitch_3
        0x27 -> :sswitch_2
        0x37 -> :sswitch_1
        0x44 -> :sswitch_0
    .end sparse-switch
.end method

.method private visitLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 10
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1143
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1145
    .local v0, "type":I
    const/4 v1, 0x0

    .line 1146
    .local v1, "propertyIds":[Ljava/lang/Object;
    const/16 v2, 0x43

    const/4 v3, 0x0

    const/16 v4, 0x42

    if-ne v0, v4, :cond_1

    .line 1147
    const/4 v5, 0x0

    .line 1148
    .local v5, "count":I
    move-object v6, p2

    .local v6, "n":Lorg/mozilla/javascript/Node;
    :goto_0
    if-eqz v6, :cond_0

    .line 1149
    add-int/lit8 v5, v5, 0x1

    .line 1148
    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v6

    goto :goto_0

    .end local v6    # "n":Lorg/mozilla/javascript/Node;
    :cond_0
    goto :goto_1

    .line 1151
    .end local v5    # "count":I
    :cond_1
    if-ne v0, v2, :cond_9

    .line 1152
    const/16 v5, 0xc

    invoke-virtual {p1, v5}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Object;

    move-object v1, v5

    check-cast v1, [Ljava/lang/Object;

    .line 1153
    if-nez v1, :cond_2

    move v5, v3

    goto :goto_1

    :cond_2
    array-length v5, v1

    .line 1157
    .restart local v5    # "count":I
    :goto_1
    const/16 v6, -0x1d

    invoke-direct {p0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1158
    const/4 v6, 0x2

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1159
    :goto_2
    const/4 v6, -0x1

    if-eqz p2, :cond_6

    .line 1160
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v7

    .line 1161
    .local v7, "childType":I
    const/16 v8, 0x9b

    if-ne v7, v8, :cond_3

    .line 1162
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v8

    invoke-direct {p0, v8, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1163
    const/16 v8, -0x39

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_3

    .line 1164
    :cond_3
    const/16 v8, 0x9c

    if-ne v7, v8, :cond_4

    .line 1165
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v8

    invoke-direct {p0, v8, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1166
    const/16 v8, -0x3a

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_3

    .line 1167
    :cond_4
    const/16 v8, 0xa7

    const/16 v9, -0x1e

    if-ne v7, v8, :cond_5

    .line 1168
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v8

    invoke-direct {p0, v8, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1169
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_3

    .line 1171
    :cond_5
    invoke-direct {p0, p2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1172
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1174
    :goto_3
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1175
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object p2

    .line 1176
    .end local v7    # "childType":I
    goto :goto_2

    .line 1177
    :cond_6
    if-ne v0, v4, :cond_8

    .line 1178
    const/16 v2, 0xb

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    check-cast v2, [I

    .line 1179
    .local v2, "skipIndexes":[I
    if-nez v2, :cond_7

    .line 1180
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_4

    .line 1182
    :cond_7
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v3

    .line 1183
    .local v3, "index":I
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 1184
    const/16 v4, -0x1f

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1186
    .end local v2    # "skipIndexes":[I
    .end local v3    # "index":I
    :goto_4
    goto :goto_5

    .line 1187
    :cond_8
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v3

    .line 1188
    .restart local v3    # "index":I
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v4, v1}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 1189
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1191
    .end local v3    # "index":I
    :goto_5
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1192
    return-void

    .line 1155
    .end local v5    # "count":I
    :cond_9
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private visitStatement(Lorg/mozilla/javascript/Node;I)V
    .locals 21
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "initialStackDepth"    # I

    .line 275
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v10

    .line 276
    .local v10, "type":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 277
    .local v0, "child":Lorg/mozilla/javascript/Node;
    const/16 v11, -0x38

    const/4 v1, -0x4

    const/4 v2, -0x5

    const/4 v3, 0x3

    const/4 v4, 0x2

    const v5, 0xffff

    const/4 v6, 0x1

    const/4 v12, 0x0

    const/4 v13, -0x1

    sparse-switch v10, :sswitch_data_0

    .line 546
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 348
    :sswitch_0
    const/16 v1, -0x40

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 349
    goto/16 :goto_c

    .line 335
    :sswitch_1
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/CodeGenerator;->allocLocal()I

    move-result v1

    .line 336
    .local v1, "local":I
    invoke-virtual {v8, v4, v1}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 337
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 338
    :goto_0
    if-eqz v0, :cond_0

    .line 339
    invoke-direct {v7, v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 340
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    goto :goto_0

    .line 342
    :cond_0
    invoke-direct {v7, v11, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 343
    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->releaseLocal(I)V

    .line 345
    .end local v1    # "local":I
    goto/16 :goto_c

    .line 400
    :sswitch_2
    move-object v1, v8

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    iget-object v1, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 401
    .local v1, "target":Lorg/mozilla/javascript/Node;
    const/16 v2, -0x17

    invoke-direct {v7, v1, v2}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 403
    .end local v1    # "target":Lorg/mozilla/javascript/Node;
    goto/16 :goto_c

    .line 422
    :sswitch_3
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 423
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 424
    const/16 v3, 0x89

    if-ne v10, v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 425
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 426
    goto/16 :goto_c

    .line 378
    :sswitch_4
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->markTargetLabel(Lorg/mozilla/javascript/Node;)V

    .line 379
    goto/16 :goto_c

    .line 408
    :sswitch_5
    invoke-direct {v7, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 409
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v1

    .line 410
    .local v1, "finallyRegister":I
    const/16 v2, -0x18

    invoke-direct {v7, v2, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 411
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 412
    :goto_2
    if-eqz v0, :cond_2

    .line 413
    invoke-direct {v7, v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 414
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    goto :goto_2

    .line 416
    :cond_2
    const/16 v2, -0x19

    invoke-direct {v7, v2, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 418
    .end local v1    # "finallyRegister":I
    goto/16 :goto_c

    .line 314
    :sswitch_6
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 317
    :goto_3
    :sswitch_7
    if-eqz v0, :cond_11

    .line 318
    invoke-direct {v7, v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 319
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    goto :goto_3

    .line 352
    :sswitch_8
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 356
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 357
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    .line 358
    .local v2, "caseNode":Lorg/mozilla/javascript/ast/Jump;
    :goto_4
    if-eqz v2, :cond_4

    .line 360
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Jump;->getType()I

    move-result v3

    const/16 v4, 0x77

    if-ne v3, v4, :cond_3

    .line 361
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Jump;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 362
    .local v3, "test":Lorg/mozilla/javascript/Node;
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 363
    invoke-direct {v7, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 364
    invoke-direct {v7, v3, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 365
    const/16 v4, 0x2e

    invoke-direct {v7, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 366
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 369
    iget-object v4, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    const/4 v5, -0x6

    invoke-direct {v7, v4, v5}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 370
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 359
    .end local v3    # "test":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Jump;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    goto :goto_4

    .line 360
    :cond_3
    invoke-static {v2}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 372
    .end local v2    # "caseNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_4
    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 373
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 375
    goto/16 :goto_c

    .line 280
    :sswitch_9
    invoke-virtual {v8, v6}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v1

    .line 281
    .local v1, "fnIndex":I
    iget-object v4, v7, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v4, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v4

    .line 288
    .local v4, "fnType":I
    if-ne v4, v3, :cond_5

    .line 289
    const/16 v3, -0x14

    invoke-direct {v7, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    goto :goto_5

    .line 291
    :cond_5
    if-ne v4, v6, :cond_7

    .line 300
    :goto_5
    iget-boolean v3, v7, Lorg/mozilla/javascript/CodeGenerator;->itsInFunctionFlag:Z

    if-nez v3, :cond_6

    .line 301
    const/16 v3, -0x13

    invoke-direct {v7, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 302
    invoke-direct {v7, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 303
    invoke-direct {v7, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 304
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 307
    .end local v1    # "fnIndex":I
    .end local v4    # "fnType":I
    :cond_6
    goto/16 :goto_c

    .line 292
    .restart local v1    # "fnIndex":I
    .restart local v4    # "fnType":I
    :cond_7
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 430
    .end local v1    # "fnIndex":I
    .end local v4    # "fnType":I
    :sswitch_a
    move-object v12, v8

    check-cast v12, Lorg/mozilla/javascript/ast/Jump;

    .line 431
    .local v12, "tryNode":Lorg/mozilla/javascript/ast/Jump;
    invoke-static {v12}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v13

    .line 432
    .local v13, "exceptionObjectLocal":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/CodeGenerator;->allocLocal()I

    move-result v14

    .line 434
    .local v14, "scopeLocal":I
    const/16 v1, -0xd

    invoke-direct {v7, v1, v14}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 436
    iget v15, v7, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 437
    .local v15, "tryStart":I
    iget-boolean v5, v7, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    .line 438
    .local v5, "savedFlag":Z
    iput-boolean v6, v7, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    move-object v6, v0

    .line 439
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .local v6, "child":Lorg/mozilla/javascript/Node;
    :goto_6
    if-eqz v6, :cond_8

    .line 440
    invoke-direct {v7, v6, v9}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 441
    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v6

    goto :goto_6

    .line 443
    :cond_8
    iput-boolean v5, v7, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    .line 445
    iget-object v4, v12, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 446
    .local v4, "catchTarget":Lorg/mozilla/javascript/Node;
    if-eqz v4, :cond_9

    .line 447
    iget-object v0, v7, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    invoke-direct {v7, v4}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v1

    aget v16, v0, v1

    .line 448
    .local v16, "catchStartPC":I
    const/16 v17, 0x0

    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v16

    move/from16 v3, v16

    move-object/from16 v18, v4

    .end local v4    # "catchTarget":Lorg/mozilla/javascript/Node;
    .local v18, "catchTarget":Lorg/mozilla/javascript/Node;
    move/from16 v4, v17

    move/from16 v17, v5

    .end local v5    # "savedFlag":Z
    .local v17, "savedFlag":Z
    move v5, v13

    move-object/from16 v19, v6

    .end local v6    # "child":Lorg/mozilla/javascript/Node;
    .local v19, "child":Lorg/mozilla/javascript/Node;
    move v6, v14

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/CodeGenerator;->addExceptionHandler(IIIZII)V

    goto :goto_7

    .line 446
    .end local v16    # "catchStartPC":I
    .end local v17    # "savedFlag":Z
    .end local v18    # "catchTarget":Lorg/mozilla/javascript/Node;
    .end local v19    # "child":Lorg/mozilla/javascript/Node;
    .restart local v4    # "catchTarget":Lorg/mozilla/javascript/Node;
    .restart local v5    # "savedFlag":Z
    .restart local v6    # "child":Lorg/mozilla/javascript/Node;
    :cond_9
    move-object/from16 v18, v4

    move/from16 v17, v5

    move-object/from16 v19, v6

    .line 456
    .end local v4    # "catchTarget":Lorg/mozilla/javascript/Node;
    .end local v5    # "savedFlag":Z
    .end local v6    # "child":Lorg/mozilla/javascript/Node;
    .restart local v17    # "savedFlag":Z
    .restart local v18    # "catchTarget":Lorg/mozilla/javascript/Node;
    .restart local v19    # "child":Lorg/mozilla/javascript/Node;
    :goto_7
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 457
    .local v6, "finallyTarget":Lorg/mozilla/javascript/Node;
    if-eqz v6, :cond_a

    .line 458
    iget-object v0, v7, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    invoke-direct {v7, v6}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v1

    aget v16, v0, v1

    .line 459
    .local v16, "finallyStartPC":I
    const/4 v4, 0x1

    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v16

    move/from16 v3, v16

    move v5, v13

    move-object/from16 v20, v6

    .end local v6    # "finallyTarget":Lorg/mozilla/javascript/Node;
    .local v20, "finallyTarget":Lorg/mozilla/javascript/Node;
    move v6, v14

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/CodeGenerator;->addExceptionHandler(IIIZII)V

    goto :goto_8

    .line 457
    .end local v16    # "finallyStartPC":I
    .end local v20    # "finallyTarget":Lorg/mozilla/javascript/Node;
    .restart local v6    # "finallyTarget":Lorg/mozilla/javascript/Node;
    :cond_a
    move-object/from16 v20, v6

    .line 468
    .end local v6    # "finallyTarget":Lorg/mozilla/javascript/Node;
    .restart local v20    # "finallyTarget":Lorg/mozilla/javascript/Node;
    :goto_8
    invoke-direct {v7, v11, v14}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 469
    invoke-direct {v7, v14}, Lorg/mozilla/javascript/CodeGenerator;->releaseLocal(I)V

    .line 471
    .end local v12    # "tryNode":Lorg/mozilla/javascript/ast/Jump;
    .end local v13    # "exceptionObjectLocal":I
    .end local v14    # "scopeLocal":I
    .end local v15    # "tryStart":I
    .end local v17    # "savedFlag":Z
    .end local v18    # "catchTarget":Lorg/mozilla/javascript/Node;
    .end local v20    # "finallyTarget":Lorg/mozilla/javascript/Node;
    move-object/from16 v0, v19

    goto/16 :goto_c

    .line 529
    .end local v19    # "child":Lorg/mozilla/javascript/Node;
    .restart local v0    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_b
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 530
    const/16 v1, 0x41

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 531
    goto/16 :goto_c

    .line 537
    :sswitch_c
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 538
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v1

    invoke-direct {v7, v10, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 539
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 540
    goto/16 :goto_c

    .line 475
    :sswitch_d
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v1

    .line 476
    .local v1, "localIndex":I
    const/16 v2, 0xe

    invoke-virtual {v8, v2}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v2

    .line 477
    .local v2, "scopeIndex":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    const/16 v4, 0x27

    if-ne v3, v4, :cond_b

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_b
    const-string v3, ""

    .line 478
    .local v3, "name":Ljava/lang/String;
    :goto_9
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 479
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 480
    invoke-direct {v7, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringPrefix(Ljava/lang/String;)V

    .line 481
    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexPrefix(I)V

    .line 482
    const/16 v4, 0x39

    invoke-direct {v7, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 483
    if-eqz v2, :cond_c

    goto :goto_a

    :cond_c
    move v6, v12

    :goto_a
    invoke-direct {v7, v6}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 484
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 486
    .end local v1    # "localIndex":I
    .end local v2    # "scopeIndex":I
    .end local v3    # "name":Ljava/lang/String;
    goto/16 :goto_c

    .line 497
    :sswitch_e
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 498
    const/16 v1, 0x33

    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v2

    invoke-direct {v7, v1, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 499
    goto/16 :goto_c

    .line 489
    :sswitch_f
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 490
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 491
    const/16 v1, 0x32

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 492
    iget v1, v7, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v1, v5

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 493
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 494
    goto/16 :goto_c

    .line 384
    :sswitch_10
    move-object v1, v8

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    iget-object v1, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 385
    .local v1, "target":Lorg/mozilla/javascript/Node;
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 386
    invoke-direct {v7, v1, v10}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 387
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 389
    .end local v1    # "target":Lorg/mozilla/javascript/Node;
    goto :goto_c

    .line 393
    :sswitch_11
    move-object v1, v8

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    iget-object v1, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 394
    .restart local v1    # "target":Lorg/mozilla/javascript/Node;
    invoke-direct {v7, v1, v10}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 396
    .end local v1    # "target":Lorg/mozilla/javascript/Node;
    goto :goto_c

    .line 502
    :sswitch_12
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 503
    const/16 v1, 0x14

    invoke-virtual {v8, v1, v12}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v1

    if-eqz v1, :cond_f

    .line 504
    if-eqz v0, :cond_e

    iget-object v1, v7, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 505
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_d

    goto :goto_b

    .line 511
    :cond_d
    invoke-direct {v7, v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 512
    const/16 v1, -0x41

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 513
    iget v1, v7, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v1, v5

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 514
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_c

    .line 508
    :cond_e
    :goto_b
    const/16 v1, -0x3f

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 509
    iget v1, v7, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v1, v5

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_c

    .line 518
    :cond_f
    if-nez v0, :cond_10

    .line 519
    const/16 v1, -0x16

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_c

    .line 521
    :cond_10
    invoke-direct {v7, v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 522
    const/4 v1, 0x4

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 523
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 526
    goto :goto_c

    .line 330
    :sswitch_13
    invoke-direct {v7, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 331
    goto :goto_c

    .line 324
    :sswitch_14
    invoke-direct {v7, v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 325
    invoke-direct {v7, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 326
    invoke-direct {v7, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 327
    goto :goto_c

    .line 543
    :sswitch_15
    nop

    .line 549
    :cond_11
    :goto_c
    iget v1, v7, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    if-ne v1, v9, :cond_12

    .line 552
    return-void

    .line 550
    :cond_12
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3e -> :sswitch_15
        0x2 -> :sswitch_14
        0x3 -> :sswitch_13
        0x4 -> :sswitch_12
        0x5 -> :sswitch_11
        0x6 -> :sswitch_10
        0x7 -> :sswitch_10
        0x32 -> :sswitch_f
        0x33 -> :sswitch_e
        0x39 -> :sswitch_d
        0x3a -> :sswitch_c
        0x3b -> :sswitch_c
        0x3c -> :sswitch_c
        0x3d -> :sswitch_c
        0x41 -> :sswitch_b
        0x54 -> :sswitch_a
        0x71 -> :sswitch_9
        0x76 -> :sswitch_8
        0x7f -> :sswitch_6
        0x81 -> :sswitch_5
        0x84 -> :sswitch_6
        0x85 -> :sswitch_6
        0x86 -> :sswitch_6
        0x87 -> :sswitch_4
        0x88 -> :sswitch_6
        0x89 -> :sswitch_3
        0x8a -> :sswitch_3
        0x8b -> :sswitch_2
        0x8c -> :sswitch_7
        0x91 -> :sswitch_1
        0xa4 -> :sswitch_0
    .end sparse-switch
.end method

.method private visitTemplateLiteral(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/Node;

    .line 1195
    const/16 v0, 0x1c

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v0

    .line 1196
    .local v0, "index":I
    const/16 v1, -0x4a

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1197
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1198
    return-void
.end method


# virtual methods
.method public compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Lorg/mozilla/javascript/InterpreterData;
    .locals 4
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p3, "encodedSource"    # Ljava/lang/String;
    .param p4, "returnFunction"    # Z

    .line 61
    iput-object p1, p0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 68
    new-instance v0, Lorg/mozilla/javascript/NodeTransformer;

    invoke-direct {v0}, Lorg/mozilla/javascript/NodeTransformer;-><init>()V

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/javascript/NodeTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 75
    if-eqz p4, :cond_0

    .line 76
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    goto :goto_0

    .line 78
    :cond_0
    iput-object p2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 81
    :goto_0
    new-instance v0, Lorg/mozilla/javascript/InterpreterData;

    .line 83
    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 84
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 86
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ScriptNode;->isInStrictMode()Z

    move-result v3

    invoke-direct {v0, v1, v2, p3, v3}, Lorg/mozilla/javascript/InterpreterData;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    .line 87
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/javascript/InterpreterData;->topLevel:Z

    .line 89
    if-eqz p4, :cond_1

    .line 90
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateFunctionICode()V

    goto :goto_1

    .line 92
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->generateICodeFromTree(Lorg/mozilla/javascript/Node;)V

    .line 94
    :goto_1
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    return-object v0
.end method
