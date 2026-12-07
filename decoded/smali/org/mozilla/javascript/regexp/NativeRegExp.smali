.class public Lorg/mozilla/javascript/regexp/NativeRegExp;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeRegExp.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ANCHOR_BOL:I = -0x2

.field private static final INDEX_LEN:I = 0x2

.field private static final Id_compile:I = 0x1

.field private static final Id_dotAll:I = 0x7

.field private static final Id_exec:I = 0x4

.field private static final Id_flags:I = 0x3

.field private static final Id_global:I = 0x4

.field private static final Id_ignoreCase:I = 0x5

.field private static final Id_lastIndex:I = 0x1

.field private static final Id_multiline:I = 0x6

.field private static final Id_prefix:I = 0x6

.field private static final Id_source:I = 0x2

.field private static final Id_sticky:I = 0x8

.field private static final Id_test:I = 0x5

.field private static final Id_toSource:I = 0x3

.field private static final Id_toString:I = 0x2

.field public static final JSREG_DOTALL:I = 0x8

.field public static final JSREG_FOLD:I = 0x2

.field public static final JSREG_GLOB:I = 0x1

.field public static final JSREG_MULTILINE:I = 0x4

.field public static final JSREG_STICKY:I = 0x10

.field public static final MATCH:I = 0x1

.field private static final MAX_INSTANCE_ID:I = 0x8

.field private static final MAX_PROTOTYPE_ID:I = 0x8

.field public static final PREFIX:I = 0x2

.field private static final REGEXP_TAG:Ljava/lang/Object;

.field private static final REOP_ALNUM:B = 0x9t

.field private static final REOP_ALT:B = 0x1ft

.field private static final REOP_ALTPREREQ:B = 0x35t

.field private static final REOP_ALTPREREQ2:B = 0x37t

.field private static final REOP_ALTPREREQi:B = 0x36t

.field private static final REOP_ASSERT:B = 0x29t

.field private static final REOP_ASSERTNOTTEST:B = 0x2ct

.field private static final REOP_ASSERTTEST:B = 0x2bt

.field private static final REOP_ASSERT_NOT:B = 0x2at

.field private static final REOP_BACKREF:B = 0xdt

.field private static final REOP_BOL:B = 0x2t

.field private static final REOP_CLASS:B = 0x16t

.field private static final REOP_DIGIT:B = 0x7t

.field private static final REOP_DOT:B = 0x6t

.field private static final REOP_EMPTY:B = 0x1t

.field private static final REOP_END:B = 0x39t

.field private static final REOP_ENDCHILD:B = 0x31t

.field private static final REOP_EOL:B = 0x3t

.field private static final REOP_FLAT:B = 0xet

.field private static final REOP_FLAT1:B = 0xft

.field private static final REOP_FLAT1i:B = 0x11t

.field private static final REOP_FLATi:B = 0x10t

.field private static final REOP_JUMP:B = 0x20t

.field private static final REOP_LPAREN:B = 0x1dt

.field private static final REOP_MINIMALOPT:B = 0x2ft

.field private static final REOP_MINIMALPLUS:B = 0x2et

.field private static final REOP_MINIMALQUANT:B = 0x30t

.field private static final REOP_MINIMALREPEAT:B = 0x34t

.field private static final REOP_MINIMALSTAR:B = 0x2dt

.field private static final REOP_NCLASS:B = 0x17t

.field private static final REOP_NONALNUM:B = 0xat

.field private static final REOP_NONDIGIT:B = 0x8t

.field private static final REOP_NONSPACE:B = 0xct

.field private static final REOP_OPT:B = 0x1ct

.field private static final REOP_PLUS:B = 0x1bt

.field private static final REOP_QUANT:B = 0x19t

.field private static final REOP_REPEAT:B = 0x33t

.field private static final REOP_RPAREN:B = 0x1et

.field private static final REOP_SIMPLE_END:B = 0x17t

.field private static final REOP_SIMPLE_START:B = 0x1t

.field private static final REOP_SPACE:B = 0xbt

.field private static final REOP_STAR:B = 0x1at

.field private static final REOP_UCFLAT1:B = 0x12t

.field private static final REOP_UCFLAT1i:B = 0x13t

.field private static final REOP_WBDRY:B = 0x4t

.field private static final REOP_WNONBDRY:B = 0x5t

.field private static final SymbolId_match:I = 0x7

.field private static final SymbolId_search:I = 0x8

.field public static final TEST:I = 0x0

.field private static final debug:Z = false

.field private static final serialVersionUID:J = 0x44e828d6a0fb3a60L


# instance fields
.field lastIndex:Ljava/lang/Object;

.field private lastIndexAttr:I

.field private re:Lorg/mozilla/javascript/regexp/RECompiled;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    nop

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 208
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2835
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 2836
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 208
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "regexpCompiled"    # Lorg/mozilla/javascript/regexp/RECompiled;

    .line 142
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2835
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 2836
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 143
    iput-object p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 144
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 145
    sget-object v0, Lorg/mozilla/javascript/TopLevel$Builtins;->RegExp:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 146
    return-void
.end method

.method private static addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V
    .locals 7
    .param p0, "cs"    # Lorg/mozilla/javascript/regexp/RECharSet;
    .param p1, "c1"    # C
    .param p2, "c2"    # C

    .line 1422
    div-int/lit8 v0, p1, 0x8

    .line 1423
    .local v0, "byteIndex1":I
    div-int/lit8 v1, p2, 0x8

    .line 1425
    .local v1, "byteIndex2":I
    iget v2, p0, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    if-ge p2, v2, :cond_2

    if-gt p1, p2, :cond_2

    .line 1429
    and-int/lit8 v2, p1, 0x7

    int-to-char p1, v2

    .line 1430
    and-int/lit8 v2, p2, 0x7

    int-to-char p2, v2

    .line 1432
    const/16 v2, 0xff

    if-ne v0, v1, :cond_0

    .line 1433
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v4, v3, v0

    sub-int v5, p2, p1

    rsub-int/lit8 v5, v5, 0x7

    shr-int/2addr v2, v5

    shl-int/2addr v2, p1

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    goto :goto_1

    .line 1435
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v4, v3, v0

    shl-int v5, v2, p1

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 1436
    add-int/lit8 v3, v0, 0x1

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_1

    iget-object v4, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    const/4 v5, -0x1

    aput-byte v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1437
    :cond_1
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v5, v4, v1

    rsub-int/lit8 v6, p2, 0x7

    shr-int/2addr v2, v6

    or-int/2addr v2, v5

    int-to-byte v2, v2

    aput-byte v2, v4, v1

    .line 1439
    .end local v3    # "i":I
    :goto_1
    return-void

    .line 1426
    :cond_2
    const-string v2, "SyntaxError"

    const-string v3, "invalid range in character class"

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2
.end method

.method private static addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V
    .locals 5
    .param p0, "cs"    # Lorg/mozilla/javascript/regexp/RECharSet;
    .param p1, "c"    # C

    .line 1411
    div-int/lit8 v0, p1, 0x8

    .line 1412
    .local v0, "byteIndex":I
    iget v1, p0, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    if-ge p1, v1, :cond_0

    .line 1415
    iget-object v1, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v2, v1, v0

    and-int/lit8 v3, p1, 0x7

    const/4 v4, 0x1

    shl-int v3, v4, v3

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 1416
    return-void

    .line 1413
    :cond_0
    const-string v1, "SyntaxError"

    const-string v2, "invalid range in character class"

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static addIndex([BII)I
    .locals 2
    .param p0, "array"    # [B
    .param p1, "pc"    # I
    .param p2, "index"    # I

    .line 1154
    if-ltz p2, :cond_1

    .line 1155
    const v0, 0xffff

    if-gt p2, v0, :cond_0

    .line 1156
    shr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 1157
    add-int/lit8 v0, p1, 0x1

    int-to-byte v1, p2

    aput-byte v1, p0, v0

    .line 1158
    add-int/lit8 v0, p1, 0x2

    return v0

    .line 1155
    :cond_0
    const-string v0, "Too complex regexp"

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 1154
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private appendFlags(Ljava/lang/StringBuilder;)V
    .locals 1
    .param p1, "buf"    # Ljava/lang/StringBuilder;

    .line 201
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/16 v0, 0x67

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 202
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1

    const/16 v0, 0x69

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 203
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_2

    const/16 v0, 0x6d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 204
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    const/16 v0, 0x73

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 205
    :cond_3
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_4

    const/16 v0, 0x79

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    :cond_4
    return-void
.end method

.method private static backrefMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;ILjava/lang/String;I)Z
    .locals 9
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "parenIndex"    # I
    .param p2, "input"    # Ljava/lang/String;
    .param p3, "end"    # I

    .line 1389
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 1390
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensIndex(I)I

    move-result v0

    .line 1391
    .local v0, "parenContent":I
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    return v3

    .line 1393
    :cond_1
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensLength(I)I

    move-result v2

    .line 1394
    .local v2, "len":I
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v2

    if-le v4, p3, :cond_2

    return v1

    .line 1396
    :cond_2
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v4, v4, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_4

    .line 1397
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v2, :cond_5

    .line 1398
    add-int v5, v0, v4

    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1399
    .local v5, "c1":C
    iget v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v6, v4

    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 1400
    .local v6, "c2":C
    if-eq v5, v6, :cond_3

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v7

    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v8

    if-eq v7, v8, :cond_3

    return v1

    .line 1397
    .end local v5    # "c1":C
    .end local v6    # "c2":C
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1402
    .end local v4    # "i":I
    :cond_4
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p2, v0, p2, v4, v2}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v4

    if-nez v4, :cond_5

    .line 1403
    return v1

    .line 1405
    :cond_5
    iget v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1406
    return v3

    .line 1389
    .end local v0    # "parenContent":I
    .end local v2    # "len":I
    :cond_6
    :goto_1
    return v1
.end method

.method private static calculateBitmapSize(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RENode;[CII)Z
    .locals 16
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p1, "target"    # Lorg/mozilla/javascript/regexp/RENode;
    .param p2, "src"    # [C
    .param p3, "index"    # I
    .param p4, "end"    # I

    .line 530
    move-object/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p4

    const/4 v3, 0x0

    .line 535
    .local v3, "rangeStart":C
    const/4 v4, 0x0

    .line 536
    .local v4, "max":I
    const/4 v5, 0x0

    .line 538
    .local v5, "inRange":Z
    const/4 v6, 0x0

    iput v6, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 539
    const/4 v7, 0x1

    iput-boolean v7, v0, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    .line 541
    if-ne v1, v2, :cond_0

    return v7

    .line 543
    :cond_0
    aget-char v8, p2, v1

    const/16 v9, 0x5e

    if-ne v8, v9, :cond_1

    .line 544
    add-int/lit8 v1, v1, 0x1

    .line 545
    .end local p3    # "index":I
    .local v1, "index":I
    iput-boolean v6, v0, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    .line 548
    :cond_1
    :goto_0
    if-eq v1, v2, :cond_e

    .line 549
    const/4 v8, 0x0

    .line 550
    .local v8, "localMax":I
    const/4 v9, 0x2

    .line 551
    .local v9, "nDigits":I
    aget-char v10, p2, v1

    packed-switch v10, :pswitch_data_0

    .line 649
    add-int/lit8 v10, v1, 0x1

    .end local v1    # "index":I
    .local v10, "index":I
    aget-char v8, p2, v1

    move v1, v10

    goto/16 :goto_5

    .line 553
    .end local v10    # "index":I
    .restart local v1    # "index":I
    :pswitch_0
    add-int/lit8 v1, v1, 0x1

    .line 554
    add-int/lit8 v10, v1, 0x1

    .end local v1    # "index":I
    .restart local v10    # "index":I
    aget-char v1, p2, v1

    .line 555
    .local v1, "c":C
    const/high16 v11, 0x10000

    sparse-switch v1, :sswitch_data_0

    .line 644
    move v8, v1

    .line 645
    move v1, v10

    goto/16 :goto_5

    .line 572
    :sswitch_0
    const/16 v8, 0xb

    .line 573
    move v1, v10

    goto/16 :goto_5

    .line 581
    :sswitch_1
    add-int/lit8 v9, v9, 0x2

    .line 584
    :sswitch_2
    const/4 v11, 0x0

    .line 585
    .local v11, "n":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    if-ge v12, v9, :cond_3

    if-ge v10, v2, :cond_3

    .line 586
    add-int/lit8 v13, v10, 0x1

    .end local v10    # "index":I
    .local v13, "index":I
    aget-char v1, p2, v10

    .line 587
    invoke-static {v1, v11}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v11

    .line 588
    if-gez v11, :cond_2

    .line 591
    add-int/lit8 v10, v12, 0x1

    sub-int v10, v13, v10

    .line 592
    .end local v13    # "index":I
    .restart local v10    # "index":I
    const/16 v11, 0x5c

    .line 593
    goto :goto_2

    .line 585
    .end local v10    # "index":I
    .restart local v13    # "index":I
    :cond_2
    add-int/lit8 v12, v12, 0x1

    move v10, v13

    goto :goto_1

    .line 596
    .end local v13    # "index":I
    .restart local v10    # "index":I
    :cond_3
    :goto_2
    move v8, v11

    .line 597
    move v1, v10

    goto/16 :goto_5

    .line 569
    .end local v11    # "n":I
    .end local v12    # "i":I
    :sswitch_3
    const/16 v8, 0x9

    .line 570
    move v1, v10

    goto/16 :goto_5

    .line 566
    :sswitch_4
    const/16 v8, 0xd

    .line 567
    move v1, v10

    goto/16 :goto_5

    .line 563
    :sswitch_5
    const/16 v8, 0xa

    .line 564
    move v1, v10

    goto :goto_5

    .line 560
    :sswitch_6
    const/16 v8, 0xc

    .line 561
    move v1, v10

    goto :goto_5

    .line 599
    :sswitch_7
    if-eqz v5, :cond_4

    .line 600
    iput v11, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 601
    return v7

    .line 603
    :cond_4
    const/16 v8, 0x39

    .line 604
    move v1, v10

    goto :goto_5

    .line 575
    :sswitch_8
    if-ge v10, v2, :cond_5

    aget-char v11, p2, v10

    invoke-static {v11}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isControlLetter(C)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 576
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "index":I
    .local v11, "index":I
    aget-char v10, p2, v10

    and-int/lit8 v10, v10, 0x1f

    int-to-char v8, v10

    goto :goto_3

    .line 577
    .end local v11    # "index":I
    .restart local v10    # "index":I
    :cond_5
    add-int/lit8 v11, v10, -0x1

    .line 578
    .end local v10    # "index":I
    .restart local v11    # "index":I
    :goto_3
    const/16 v8, 0x5c

    .line 579
    move v1, v11

    goto :goto_5

    .line 557
    .end local v11    # "index":I
    .restart local v10    # "index":I
    :sswitch_9
    const/16 v8, 0x8

    .line 558
    move v1, v10

    goto :goto_5

    .line 610
    :sswitch_a
    iput v11, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 611
    return v7

    .line 627
    :sswitch_b
    add-int/lit8 v11, v1, -0x30

    .line 628
    .local v11, "n":I
    aget-char v1, p2, v10

    .line 629
    const/16 v12, 0x30

    if-gt v12, v1, :cond_7

    const/16 v13, 0x37

    if-gt v1, v13, :cond_7

    .line 630
    add-int/lit8 v10, v10, 0x1

    .line 631
    mul-int/lit8 v14, v11, 0x8

    add-int/lit8 v15, v1, -0x30

    add-int v11, v14, v15

    .line 632
    aget-char v1, p2, v10

    .line 633
    if-gt v12, v1, :cond_7

    if-gt v1, v13, :cond_7

    .line 634
    add-int/lit8 v10, v10, 0x1

    .line 635
    mul-int/lit8 v12, v11, 0x8

    add-int/lit8 v13, v1, -0x30

    add-int/2addr v12, v13

    .line 636
    .restart local v12    # "i":I
    const/16 v13, 0xff

    if-gt v12, v13, :cond_6

    move v11, v12

    goto :goto_4

    .line 637
    :cond_6
    add-int/lit8 v10, v10, -0x1

    .line 640
    .end local v12    # "i":I
    :cond_7
    :goto_4
    move v8, v11

    .line 641
    move v1, v10

    .line 652
    .end local v10    # "index":I
    .end local v11    # "n":I
    .local v1, "index":I
    :goto_5
    if-eqz v5, :cond_9

    .line 653
    if-le v3, v8, :cond_8

    .line 654
    const-string v7, "msg.bad.range"

    const-string v10, ""

    invoke-static {v7, v10}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    return v6

    .line 657
    :cond_8
    const/4 v5, 0x0

    goto :goto_6

    .line 659
    :cond_9
    add-int/lit8 v10, v2, -0x1

    if-ge v1, v10, :cond_a

    .line 660
    aget-char v10, p2, v1

    const/16 v11, 0x2d

    if-ne v10, v11, :cond_a

    .line 661
    add-int/lit8 v1, v1, 0x1

    .line 662
    const/4 v5, 0x1

    .line 663
    int-to-char v3, v8

    .line 664
    goto/16 :goto_0

    .line 668
    :cond_a
    :goto_6
    move-object/from16 v10, p0

    iget v11, v10, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v11, v11, 0x2

    if-eqz v11, :cond_c

    .line 669
    int-to-char v11, v8

    invoke-static {v11}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v11

    .line 670
    .local v11, "cu":C
    int-to-char v12, v8

    invoke-static {v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->downcase(C)C

    move-result v12

    .line 671
    .local v12, "cd":C
    if-lt v11, v12, :cond_b

    move v13, v11

    goto :goto_7

    :cond_b
    move v13, v12

    :goto_7
    move v8, v13

    .line 673
    .end local v11    # "cu":C
    .end local v12    # "cd":C
    :cond_c
    if-le v8, v4, :cond_d

    move v4, v8

    .line 674
    .end local v8    # "localMax":I
    :cond_d
    goto/16 :goto_0

    .line 675
    .end local v9    # "nDigits":I
    :cond_e
    move-object/from16 v10, p0

    add-int/lit8 v6, v4, 0x1

    iput v6, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 676
    return v7

    :pswitch_data_0
    .packed-switch 0x5c
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x30 -> :sswitch_b
        0x31 -> :sswitch_b
        0x32 -> :sswitch_b
        0x33 -> :sswitch_b
        0x34 -> :sswitch_b
        0x35 -> :sswitch_b
        0x36 -> :sswitch_b
        0x37 -> :sswitch_b
        0x44 -> :sswitch_a
        0x53 -> :sswitch_a
        0x57 -> :sswitch_a
        0x62 -> :sswitch_9
        0x63 -> :sswitch_8
        0x64 -> :sswitch_7
        0x66 -> :sswitch_6
        0x6e -> :sswitch_5
        0x72 -> :sswitch_4
        0x73 -> :sswitch_a
        0x74 -> :sswitch_3
        0x75 -> :sswitch_1
        0x76 -> :sswitch_0
        0x77 -> :sswitch_a
        0x78 -> :sswitch_2
    .end sparse-switch
.end method

.method private static classMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;C)Z
    .locals 4
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "charSet"    # Lorg/mozilla/javascript/regexp/RECharSet;
    .param p2, "ch"    # C

    .line 1654
    iget-boolean v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->converted:Z

    if-nez v0, :cond_0

    .line 1655
    invoke-static {p0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->processCharSet(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V

    .line 1658
    :cond_0
    shr-int/lit8 v0, p2, 0x3

    .line 1659
    .local v0, "byteIndex":I
    iget v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    if-ge p2, v1, :cond_2

    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v1, v1, v0

    and-int/lit8 v3, p2, 0x7

    shl-int v3, v2, v3

    and-int/2addr v1, v3

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_0
    iget-boolean v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->sense:Z

    xor-int/2addr v1, v2

    return v1
.end method

.method static compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "global"    # Ljava/lang/String;
    .param p3, "flat"    # Z

    .line 274
    new-instance v0, Lorg/mozilla/javascript/regexp/RECompiled;

    invoke-direct {v0, p1}, Lorg/mozilla/javascript/regexp/RECompiled;-><init>(Ljava/lang/String;)V

    .line 275
    .local v0, "regexp":Lorg/mozilla/javascript/regexp/RECompiled;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 276
    .local v1, "length":I
    const/4 v2, 0x0

    .line 277
    .local v2, "flags":I
    if-eqz p2, :cond_6

    .line 278
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 279
    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 280
    .local v4, "c":C
    const/4 v5, 0x0

    .line 281
    .local v5, "f":I
    const/16 v6, 0x67

    const-string v7, "msg.invalid.re.flag"

    if-ne v4, v6, :cond_0

    .line 282
    const/4 v5, 0x1

    goto :goto_1

    .line 283
    :cond_0
    const/16 v6, 0x69

    if-ne v4, v6, :cond_1

    .line 284
    const/4 v5, 0x2

    goto :goto_1

    .line 285
    :cond_1
    const/16 v6, 0x6d

    if-ne v4, v6, :cond_2

    .line 286
    const/4 v5, 0x4

    goto :goto_1

    .line 287
    :cond_2
    const/16 v6, 0x73

    if-ne v4, v6, :cond_3

    .line 288
    const/16 v5, 0x8

    goto :goto_1

    .line 289
    :cond_3
    const/16 v6, 0x79

    if-ne v4, v6, :cond_4

    .line 290
    const/16 v5, 0x10

    goto :goto_1

    .line 292
    :cond_4
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    :goto_1
    and-int v6, v2, v5

    if-eqz v6, :cond_5

    .line 295
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    :cond_5
    or-int/2addr v2, v5

    .line 278
    .end local v4    # "c":C
    .end local v5    # "f":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 300
    .end local v3    # "i":I
    :cond_6
    iput v2, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    .line 302
    new-instance v3, Lorg/mozilla/javascript/regexp/CompilerState;

    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v3, p0, v4, v1, v2}, Lorg/mozilla/javascript/regexp/CompilerState;-><init>(Lorg/mozilla/javascript/Context;[CII)V

    .line 303
    .local v3, "state":Lorg/mozilla/javascript/regexp/CompilerState;
    const/4 v4, 0x0

    if-eqz p3, :cond_7

    if-lez v1, :cond_7

    .line 307
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v6, 0xe

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 308
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget-object v6, v3, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    aget-char v6, v6, v4

    iput-char v6, v5, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 309
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v1, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 310
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v4, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 311
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v5, v5, 0x5

    iput v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_2

    .line 313
    :cond_7
    invoke-static {v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_8

    return-object v6

    .line 317
    :cond_8
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    iget v7, v3, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    if-le v5, v7, :cond_9

    .line 318
    new-instance v5, Lorg/mozilla/javascript/regexp/CompilerState;

    iget-object v7, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v5, p0, v7, v1, v2}, Lorg/mozilla/javascript/regexp/CompilerState;-><init>(Lorg/mozilla/javascript/Context;[CII)V

    move-object v3, v5

    .line 319
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    iput v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    .line 320
    invoke-static {v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v5

    if-nez v5, :cond_9

    return-object v6

    .line 324
    :cond_9
    :goto_2
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    new-array v5, v5, [B

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    .line 325
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    if-eqz v5, :cond_a

    .line 326
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    new-array v5, v5, [Lorg/mozilla/javascript/regexp/RECharSet;

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    .line 327
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->classCount:I

    .line 329
    :cond_a
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {v3, v0, v4, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v5

    .line 330
    .local v5, "endPC":I
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    add-int/lit8 v8, v5, 0x1

    .end local v5    # "endPC":I
    .local v8, "endPC":I
    const/16 v9, 0x39

    aput-byte v9, v7, v5

    .line 340
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    .line 343
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    aget-byte v4, v5, v4

    const/4 v5, -0x2

    sparse-switch v4, :sswitch_data_0

    goto :goto_3

    .line 361
    :sswitch_0
    iget-object v4, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 362
    .local v4, "n":Lorg/mozilla/javascript/regexp/RENode;
    iget-object v6, v4, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v6, v6, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/4 v7, 0x2

    if-ne v6, v7, :cond_b

    iget-object v6, v4, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v6, v6, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v6, v7, :cond_b

    .line 363
    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    goto :goto_3

    .line 346
    .end local v4    # "n":Lorg/mozilla/javascript/regexp/RENode;
    :sswitch_1
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    invoke-static {v4, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v4

    int-to-char v4, v4

    iput v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 347
    goto :goto_3

    .line 350
    :sswitch_2
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    aget-byte v4, v4, v6

    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    iput v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 351
    goto :goto_3

    .line 354
    :sswitch_3
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    invoke-static {v4, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v4

    .line 355
    .local v4, "k":I
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v5, v5, v4

    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 356
    goto :goto_3

    .line 358
    .end local v4    # "k":I
    :sswitch_4
    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 359
    nop

    .line 373
    :cond_b
    :goto_3
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_4
        0xe -> :sswitch_3
        0xf -> :sswitch_2
        0x10 -> :sswitch_3
        0x11 -> :sswitch_2
        0x12 -> :sswitch_1
        0x13 -> :sswitch_1
        0x1f -> :sswitch_0
    .end sparse-switch
.end method

.method private static doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V
    .locals 2
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p1, "c"    # C

    .line 734
    new-instance v0, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 735
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-char p1, v0, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 736
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v1, 0x1

    iput v1, v0, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 737
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v1, -0x1

    iput v1, v0, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 738
    iget v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 739
    return-void
.end method

.method private static downcase(C)C
    .locals 2
    .param p0, "ch"    # C

    .line 419
    const/16 v0, 0x80

    if-ge p0, v0, :cond_1

    .line 420
    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    .line 421
    add-int/lit8 v0, p0, 0x20

    int-to-char v0, v0

    return v0

    .line 423
    :cond_0
    return p0

    .line 425
    :cond_1
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    .line 426
    .local v1, "cl":C
    if-ge v1, v0, :cond_2

    move v0, p0

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0
.end method

.method private static emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I
    .locals 8
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p1, "re"    # Lorg/mozilla/javascript/regexp/RECompiled;
    .param p2, "pc"    # I
    .param p3, "t"    # Lorg/mozilla/javascript/regexp/RENode;

    .line 1170
    iget-object v0, p1, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    .line 1172
    .local v0, "program":[B
    :goto_0
    if-eqz p3, :cond_11

    .line 1173
    add-int/lit8 v1, p2, 0x1

    .end local p2    # "pc":I
    .local v1, "pc":I
    iget-byte v2, p3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    aput-byte v2, v0, p2

    .line 1174
    iget-byte p2, p3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/4 v2, -0x1

    const/4 v3, 0x1

    sparse-switch p2, :sswitch_data_0

    move p2, v1

    goto/16 :goto_b

    .line 1181
    :sswitch_0
    iget-byte p2, p3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/16 v2, 0x36

    if-ne p2, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    move p2, v3

    .line 1182
    .local p2, "ignoreCase":Z
    iget-char v2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    if-eqz p2, :cond_1

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v2

    :cond_1
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    .line 1183
    add-int/lit8 v1, v1, 0x2

    .line 1184
    iget v2, p3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    if-eqz p2, :cond_2

    int-to-char v2, v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v2

    :cond_2
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    .line 1185
    add-int/lit8 v1, v1, 0x2

    goto :goto_2

    .line 1251
    .end local p2    # "ignoreCase":Z
    :sswitch_1
    move p2, v1

    .line 1252
    .local p2, "nextTermFixup":I
    add-int/lit8 v1, v1, 0x2

    .line 1253
    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v1

    .line 1254
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "pc":I
    .local v2, "pc":I
    const/16 v3, 0x2c

    aput-byte v3, v0, v1

    .line 1255
    invoke-static {v0, p2, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1256
    move p2, v2

    goto/16 :goto_b

    .line 1244
    .end local v2    # "pc":I
    .end local p2    # "nextTermFixup":I
    .restart local v1    # "pc":I
    :sswitch_2
    move p2, v1

    .line 1245
    .restart local p2    # "nextTermFixup":I
    add-int/lit8 v1, v1, 0x2

    .line 1246
    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v1

    .line 1247
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "pc":I
    .restart local v2    # "pc":I
    const/16 v3, 0x2b

    aput-byte v3, v0, v1

    .line 1248
    invoke-static {v0, p2, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1249
    move p2, v2

    goto/16 :goto_b

    .line 1188
    .end local v2    # "pc":I
    .end local p2    # "nextTermFixup":I
    .restart local v1    # "pc":I
    :goto_2
    :sswitch_3
    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    .line 1189
    .local p2, "nextAlt":Lorg/mozilla/javascript/regexp/RENode;
    move v2, v1

    .line 1190
    .local v2, "nextAltFixup":I
    add-int/lit8 v1, v1, 0x2

    .line 1191
    iget-object v3, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v1

    .line 1192
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "pc":I
    .local v3, "pc":I
    const/16 v4, 0x20

    aput-byte v4, v0, v1

    .line 1193
    move v1, v3

    .line 1194
    .local v1, "nextTermFixup":I
    add-int/lit8 v3, v3, 0x2

    .line 1195
    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1196
    invoke-static {p0, p1, v3, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v3

    .line 1198
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "pc":I
    .local v5, "pc":I
    aput-byte v4, v0, v3

    .line 1199
    move v2, v5

    .line 1200
    add-int/lit8 v5, v5, 0x2

    .line 1202
    invoke-static {v0, v1, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1203
    invoke-static {v0, v2, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1204
    move p2, v5

    goto/16 :goto_b

    .line 1235
    .end local v2    # "nextAltFixup":I
    .end local v5    # "pc":I
    .end local p2    # "nextAlt":Lorg/mozilla/javascript/regexp/RENode;
    .local v1, "pc":I
    :sswitch_4
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1236
    .end local v1    # "pc":I
    .local p2, "pc":I
    iget-object v1, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result p2

    .line 1237
    add-int/lit8 v1, p2, 0x1

    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    const/16 v2, 0x1e

    aput-byte v2, v0, p2

    .line 1238
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1239
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    goto/16 :goto_b

    .line 1258
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_5
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    if-nez p2, :cond_4

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    if-ne p2, v2, :cond_4

    .line 1259
    add-int/lit8 p2, v1, -0x1

    iget-boolean v2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-eqz v2, :cond_3

    const/16 v2, 0x1a

    goto :goto_3

    :cond_3
    const/16 v2, 0x2d

    :goto_3
    aput-byte v2, v0, p2

    goto :goto_6

    .line 1260
    :cond_4
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    if-nez p2, :cond_6

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    if-ne p2, v3, :cond_6

    .line 1261
    add-int/lit8 p2, v1, -0x1

    iget-boolean v2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-eqz v2, :cond_5

    const/16 v2, 0x1c

    goto :goto_4

    :cond_5
    const/16 v2, 0x2f

    :goto_4
    aput-byte v2, v0, p2

    goto :goto_6

    .line 1262
    :cond_6
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    if-ne p2, v3, :cond_8

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    if-ne p2, v2, :cond_8

    .line 1263
    add-int/lit8 p2, v1, -0x1

    iget-boolean v2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-eqz v2, :cond_7

    const/16 v2, 0x1b

    goto :goto_5

    :cond_7
    const/16 v2, 0x2e

    :goto_5
    aput-byte v2, v0, p2

    goto :goto_6

    .line 1265
    :cond_8
    iget-boolean p2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-nez p2, :cond_9

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x30

    aput-byte v2, v0, p2

    .line 1266
    :cond_9
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1268
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget v1, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    add-int/2addr v1, v3

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result v1

    .line 1270
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :goto_6
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenCount:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1271
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget v1, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1272
    move v1, p2

    .line 1273
    .local v1, "nextTermFixup":I
    add-int/lit8 p2, p2, 0x2

    .line 1274
    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, p2, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result p2

    .line 1275
    add-int/lit8 v2, p2, 0x1

    .end local p2    # "pc":I
    .local v2, "pc":I
    const/16 v3, 0x31

    aput-byte v3, v0, p2

    .line 1276
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1277
    move p2, v2

    goto/16 :goto_b

    .line 1279
    .end local v2    # "pc":I
    .local v1, "pc":I
    :sswitch_6
    iget-boolean p2, p3, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    if-nez p2, :cond_a

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x17

    aput-byte v2, v0, p2

    .line 1280
    :cond_a
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1281
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    iget v2, p3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    new-instance v3, Lorg/mozilla/javascript/regexp/RECharSet;

    iget v4, p3, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    iget v5, p3, Lorg/mozilla/javascript/regexp/RENode;->startIndex:I

    iget v6, p3, Lorg/mozilla/javascript/regexp/RENode;->kidlen:I

    iget-boolean v7, p3, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    invoke-direct {v3, v4, v5, v6, v7}, Lorg/mozilla/javascript/regexp/RECharSet;-><init>(IIIZ)V

    aput-object v3, v1, v2

    .line 1285
    goto/16 :goto_b

    .line 1209
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_7
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    const/16 v4, 0xe

    if-eq p2, v2, :cond_b

    .line 1210
    :goto_7
    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    if-eqz p2, :cond_b

    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte p2, p2, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne p2, v4, :cond_b

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    iget v5, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    add-int/2addr p2, v5

    iget-object v5, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget v5, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    if-ne p2, v5, :cond_b

    .line 1213
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    iget-object v5, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget v5, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    add-int/2addr p2, v5

    iput p2, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 1214
    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget-object p2, p2, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iput-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_7

    .line 1217
    :cond_b
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    if-eq p2, v2, :cond_d

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    if-le p2, v3, :cond_d

    .line 1218
    iget p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_c

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x10

    aput-byte v2, v0, p2

    goto :goto_8

    .line 1219
    :cond_c
    add-int/lit8 p2, v1, -0x1

    aput-byte v4, v0, p2

    .line 1220
    :goto_8
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1221
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget v1, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    goto :goto_b

    .line 1223
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :cond_d
    iget-char p2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    const/16 v2, 0x100

    if-ge p2, v2, :cond_f

    .line 1224
    iget p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_e

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x11

    aput-byte v2, v0, p2

    goto :goto_9

    .line 1225
    :cond_e
    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0xf

    aput-byte v2, v0, p2

    .line 1226
    :goto_9
    add-int/lit8 p2, v1, 0x1

    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget-char v2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto :goto_b

    .line 1228
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :cond_f
    iget p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_10

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x13

    aput-byte v2, v0, p2

    goto :goto_a

    .line 1229
    :cond_10
    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x12

    aput-byte v2, v0, p2

    .line 1230
    :goto_a
    iget-char p2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1233
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    goto :goto_b

    .line 1241
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_8
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1242
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    goto :goto_b

    .line 1176
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_9
    add-int/lit8 v1, v1, -0x1

    .line 1177
    move p2, v1

    .line 1289
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    :goto_b
    iget-object p3, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    goto/16 :goto_0

    .line 1291
    :cond_11
    return p2

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_9
        0xd -> :sswitch_8
        0xe -> :sswitch_7
        0x16 -> :sswitch_6
        0x19 -> :sswitch_5
        0x1d -> :sswitch_4
        0x1f -> :sswitch_3
        0x29 -> :sswitch_2
        0x2a -> :sswitch_1
        0x35 -> :sswitch_0
        0x36 -> :sswitch_0
        0x37 -> :sswitch_0
    .end sparse-switch
.end method

.method private static escapeRegExp(Ljava/lang/Object;)Ljava/lang/String;
    .locals 7
    .param p0, "src"    # Ljava/lang/Object;

    .line 215
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 217
    .local v0, "s":Ljava/lang/String;
    const/4 v1, 0x0

    .line 218
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 219
    .local v2, "start":I
    const/16 v3, 0x2f

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 220
    .local v4, "slash":I
    :goto_0
    const/4 v5, -0x1

    if-le v4, v5, :cond_3

    .line 221
    if-eq v4, v2, :cond_0

    add-int/lit8 v5, v4, -0x1

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x5c

    if-eq v5, v6, :cond_2

    .line 222
    :cond_0
    if-nez v1, :cond_1

    .line 223
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v5

    .line 225
    :cond_1
    invoke-virtual {v1, v0, v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 226
    const-string v5, "\\/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    add-int/lit8 v2, v4, 0x1

    .line 229
    :cond_2
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    goto :goto_0

    .line 231
    :cond_3
    if-eqz v1, :cond_4

    .line 232
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 233
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 235
    :cond_4
    return-object v0
.end method

.method private static executeREBytecode(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I)Z
    .locals 24
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p2, "input"    # Ljava/lang/String;
    .param p3, "end"    # I

    .line 1862
    move-object/from16 v7, p1

    move/from16 v8, p3

    const/4 v0, 0x0

    .line 1863
    .local v0, "pc":I
    iget-object v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v9, v1, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    .line 1864
    .local v9, "program":[B
    const/16 v10, 0x39

    .line 1865
    .local v10, "continuationOp":I
    const/4 v11, 0x0

    .line 1866
    .local v11, "continuationPc":I
    const/4 v12, 0x0

    .line 1868
    .local v12, "result":Z
    add-int/lit8 v13, v0, 0x1

    .end local v0    # "pc":I
    .local v13, "pc":I
    aget-byte v14, v9, v0

    .line 1874
    .local v14, "op":I
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    const/4 v15, 0x0

    const/16 v16, 0x1

    if-gez v0, :cond_2

    invoke-static {v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1875
    const/16 v17, 0x0

    .line 1876
    .local v17, "anchor":Z
    :goto_0
    iget v0, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-gt v0, v8, :cond_1

    .line 1877
    const/4 v6, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v14

    move-object v3, v9

    move v4, v13

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v0

    .line 1878
    .local v0, "match":I
    if-ltz v0, :cond_0

    .line 1879
    const/16 v17, 0x1

    .line 1880
    move v1, v0

    .line 1881
    .end local v13    # "pc":I
    .local v1, "pc":I
    add-int/lit8 v13, v1, 0x1

    .end local v1    # "pc":I
    .restart local v13    # "pc":I
    aget-byte v14, v9, v1

    .line 1882
    goto :goto_1

    .line 1884
    :cond_0
    iget v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    .line 1885
    iget v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1886
    .end local v0    # "match":I
    goto :goto_0

    .line 1887
    :cond_1
    :goto_1
    if-nez v17, :cond_2

    return v15

    .line 1891
    .end local v17    # "anchor":Z
    :cond_2
    :goto_2
    const/4 v0, 0x5

    move-object/from16 v6, p0

    invoke-static {v6, v0}, Lorg/mozilla/javascript/ScriptRuntime;->addInstructionCount(Lorg/mozilla/javascript/Context;I)V

    .line 1893
    invoke-static {v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1894
    const/16 v17, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v14

    move-object v3, v9

    move v4, v13

    move/from16 v5, p3

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v0

    .line 1895
    .restart local v0    # "match":I
    if-ltz v0, :cond_3

    move/from16 v1, v16

    goto :goto_3

    :cond_3
    move v1, v15

    .line 1896
    .end local v12    # "result":Z
    .local v1, "result":Z
    :goto_3
    if-eqz v1, :cond_4

    move v13, v0

    .line 1897
    .end local v0    # "match":I
    :cond_4
    move v12, v1

    goto/16 :goto_d

    .line 1899
    .end local v1    # "result":Z
    .restart local v12    # "result":Z
    :cond_5
    const/16 v6, 0x34

    const/16 v5, 0x2c

    const/4 v4, -0x1

    packed-switch v14, :pswitch_data_0

    .line 2293
    :pswitch_0
    const-string v0, "invalid bytecode"

    invoke-static {v0}, Lorg/mozilla/javascript/Kit;->codeBug(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 2290
    :pswitch_1
    return v16

    .line 1904
    :pswitch_2
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    int-to-char v0, v0

    .line 1905
    .local v0, "matchCh1":C
    add-int/lit8 v13, v13, 0x2

    .line 1906
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    int-to-char v1, v1

    .line 1907
    .local v1, "matchCh2":C
    add-int/lit8 v13, v13, 0x2

    .line 1909
    iget v2, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-ne v2, v8, :cond_6

    .line 1910
    const/4 v2, 0x0

    .line 1911
    .end local v12    # "result":Z
    .local v2, "result":Z
    move v12, v2

    goto/16 :goto_d

    .line 1913
    .end local v2    # "result":Z
    .restart local v12    # "result":Z
    :cond_6
    iget v2, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    move-object/from16 v5, p2

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1914
    .local v2, "c":C
    const/16 v3, 0x37

    if-ne v14, v3, :cond_7

    .line 1915
    if-eq v2, v0, :cond_9

    iget-object v3, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v3, v3, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    aget-object v3, v3, v1

    .line 1916
    invoke-static {v7, v3, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->classMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;C)Z

    move-result v3

    if-nez v3, :cond_9

    .line 1918
    const/4 v3, 0x0

    .line 1919
    .end local v12    # "result":Z
    .local v3, "result":Z
    move v12, v3

    goto/16 :goto_d

    .line 1922
    .end local v3    # "result":Z
    .restart local v12    # "result":Z
    :cond_7
    const/16 v3, 0x36

    if-ne v14, v3, :cond_8

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v2

    .line 1923
    :cond_8
    if-eq v2, v0, :cond_9

    if-eq v2, v1, :cond_9

    .line 1924
    const/4 v3, 0x0

    .line 1925
    .end local v12    # "result":Z
    .restart local v3    # "result":Z
    move v12, v3

    goto/16 :goto_d

    .line 1933
    .end local v0    # "matchCh1":C
    .end local v1    # "matchCh2":C
    .end local v2    # "c":C
    .end local v3    # "result":Z
    .restart local v12    # "result":Z
    :cond_9
    move/from16 v18, v12

    goto/16 :goto_e

    .line 2217
    :pswitch_3
    move-object/from16 v5, p2

    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    move-result-object v3

    .line 2218
    .local v3, "state":Lorg/mozilla/javascript/regexp/REProgState;
    if-nez v12, :cond_d

    .line 2222
    iget v0, v3, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    if-eq v0, v4, :cond_b

    iget v0, v3, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    if-lez v0, :cond_a

    goto :goto_4

    .line 2244
    :cond_a
    iget v0, v3, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2245
    .end local v11    # "continuationPc":I
    .local v0, "continuationPc":I
    iget v1, v3, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2246
    .end local v10    # "continuationOp":I
    .local v1, "continuationOp":I
    move v11, v0

    move v10, v1

    goto/16 :goto_d

    .line 2223
    .end local v0    # "continuationPc":I
    .end local v1    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    :cond_b
    :goto_4
    iget v1, v3, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    iget v2, v3, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    iget v6, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v0, v3, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v15, v3, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    const/16 v18, 0x0

    move/from16 v19, v0

    move-object/from16 v0, p1

    move-object v8, v3

    .end local v3    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .local v8, "state":Lorg/mozilla/javascript/regexp/REProgState;
    move v3, v6

    move v6, v4

    move-object/from16 v4, v18

    move/from16 v5, v19

    move/from16 v18, v12

    move v12, v6

    .end local v12    # "result":Z
    .local v18, "result":Z
    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2231
    const/16 v10, 0x34

    .line 2232
    move v11, v13

    .line 2233
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    .line 2234
    .local v0, "parenCount":I
    add-int/lit8 v13, v13, 0x2

    .line 2235
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    .line 2236
    .local v1, "parenIndex":I
    add-int/lit8 v13, v13, 0x4

    .line 2237
    const/4 v2, 0x0

    .local v2, "k":I
    :goto_5
    if-ge v2, v0, :cond_c

    .line 2238
    add-int v3, v1, v2

    const/4 v4, 0x0

    invoke-virtual {v7, v3, v12, v4}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 2237
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 2240
    .end local v2    # "k":I
    :cond_c
    add-int/lit8 v2, v13, 0x1

    .end local v13    # "pc":I
    .local v2, "pc":I
    aget-byte v14, v9, v13

    .line 2241
    move/from16 v8, p3

    move v13, v2

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 2248
    .end local v0    # "parenCount":I
    .end local v1    # "parenIndex":I
    .end local v2    # "pc":I
    .end local v8    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v18    # "result":Z
    .restart local v3    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .restart local v12    # "result":Z
    .restart local v13    # "pc":I
    :cond_d
    move-object v8, v3

    move/from16 v18, v12

    move v12, v4

    .end local v3    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v12    # "result":Z
    .restart local v8    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .restart local v18    # "result":Z
    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    if-nez v0, :cond_e

    iget v0, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->index:I

    if-ne v0, v1, :cond_e

    .line 2250
    const/4 v0, 0x0

    .line 2251
    .end local v18    # "result":Z
    .local v0, "result":Z
    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2252
    .end local v11    # "continuationPc":I
    .local v1, "continuationPc":I
    iget v2, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2253
    .end local v10    # "continuationOp":I
    .local v2, "continuationOp":I
    move v12, v0

    move v11, v1

    move v10, v2

    goto/16 :goto_d

    .line 2255
    .end local v0    # "result":Z
    .end local v1    # "continuationPc":I
    .end local v2    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    .restart local v18    # "result":Z
    :cond_e
    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    .local v0, "new_min":I
    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    .line 2256
    .local v1, "new_max":I
    if-eqz v0, :cond_f

    add-int/lit8 v0, v0, -0x1

    :cond_f
    move v15, v0

    .line 2257
    .end local v0    # "new_min":I
    .local v15, "new_min":I
    if-eq v1, v12, :cond_10

    add-int/lit8 v1, v1, -0x1

    :cond_10
    move/from16 v19, v1

    .line 2258
    .end local v1    # "new_max":I
    .local v19, "new_max":I
    iget v3, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v5, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v4, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    const/16 v20, 0x0

    move-object/from16 v0, p1

    move v1, v15

    move/from16 v2, v19

    move/from16 v21, v4

    move-object/from16 v4, v20

    move/from16 v6, v21

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2266
    if-eqz v15, :cond_12

    .line 2267
    const/16 v10, 0x34

    .line 2268
    move v11, v13

    .line 2269
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    .line 2270
    .local v0, "parenCount":I
    add-int/lit8 v13, v13, 0x2

    .line 2271
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    .line 2272
    .local v1, "parenIndex":I
    add-int/lit8 v13, v13, 0x4

    .line 2273
    const/4 v2, 0x0

    .local v2, "k":I
    :goto_6
    if-ge v2, v0, :cond_11

    .line 2274
    add-int v3, v1, v2

    const/4 v4, 0x0

    invoke-virtual {v7, v3, v12, v4}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 2273
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 2276
    .end local v2    # "k":I
    :cond_11
    add-int/lit8 v2, v13, 0x1

    .end local v13    # "pc":I
    .local v2, "pc":I
    aget-byte v14, v9, v13

    .line 2277
    .end local v0    # "parenCount":I
    .end local v1    # "parenIndex":I
    move/from16 v8, p3

    move v13, v2

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 2278
    .end local v2    # "pc":I
    .restart local v13    # "pc":I
    :cond_12
    iget v11, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2279
    iget v10, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2280
    const/16 v12, 0x34

    invoke-static {v7, v12, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2281
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    .line 2282
    add-int/lit8 v13, v13, 0x4

    .line 2283
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v0

    add-int/2addr v13, v0

    .line 2284
    add-int/lit8 v0, v13, 0x1

    .end local v13    # "pc":I
    .local v0, "pc":I
    aget-byte v14, v9, v13

    .line 2286
    move/from16 v8, p3

    move v13, v0

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1899
    .end local v0    # "pc":I
    .end local v8    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v15    # "new_min":I
    .end local v18    # "result":Z
    .end local v19    # "new_max":I
    .restart local v12    # "result":Z
    .restart local v13    # "pc":I
    :pswitch_4
    move/from16 v18, v12

    move v12, v4

    .line 2133
    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    :goto_7
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    move-result-object v8

    .line 2134
    .restart local v8    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    if-nez v18, :cond_14

    .line 2136
    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    if-nez v0, :cond_13

    const/16 v18, 0x1

    .line 2137
    :cond_13
    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2138
    .end local v11    # "continuationPc":I
    .local v0, "continuationPc":I
    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2139
    .end local v10    # "continuationOp":I
    .local v1, "continuationOp":I
    add-int/lit8 v13, v13, 0x4

    .line 2140
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v2

    add-int/2addr v13, v2

    .line 2141
    move v11, v0

    move v10, v1

    move/from16 v12, v18

    goto/16 :goto_d

    .line 2143
    .end local v0    # "continuationPc":I
    .end local v1    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    :cond_14
    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    if-nez v0, :cond_16

    iget v0, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->index:I

    if-eq v0, v1, :cond_15

    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    if-nez v0, :cond_16

    .line 2146
    :cond_15
    const/4 v0, 0x0

    .line 2147
    .end local v18    # "result":Z
    .local v0, "result":Z
    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2148
    .end local v11    # "continuationPc":I
    .local v1, "continuationPc":I
    iget v2, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2149
    .end local v10    # "continuationOp":I
    .local v2, "continuationOp":I
    add-int/lit8 v13, v13, 0x4

    .line 2150
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v3

    add-int/2addr v13, v3

    .line 2151
    move v12, v0

    move v11, v1

    move v10, v2

    goto/16 :goto_d

    .line 2153
    .end local v0    # "result":Z
    .end local v1    # "continuationPc":I
    .end local v2    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    .restart local v18    # "result":Z
    :cond_16
    iget v0, v8, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    .local v0, "new_min":I
    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    .line 2154
    .local v1, "new_max":I
    if-eqz v0, :cond_17

    add-int/lit8 v0, v0, -0x1

    :cond_17
    move v15, v0

    .line 2155
    .end local v0    # "new_min":I
    .restart local v15    # "new_min":I
    if-eq v1, v12, :cond_18

    add-int/lit8 v1, v1, -0x1

    :cond_18
    move/from16 v19, v1

    .line 2156
    .end local v1    # "new_max":I
    .restart local v19    # "new_max":I
    if-nez v19, :cond_19

    .line 2157
    const/4 v0, 0x1

    .line 2158
    .end local v18    # "result":Z
    .local v0, "result":Z
    iget v1, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2159
    .end local v11    # "continuationPc":I
    .local v1, "continuationPc":I
    iget v2, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2160
    .end local v10    # "continuationOp":I
    .restart local v2    # "continuationOp":I
    add-int/lit8 v13, v13, 0x4

    .line 2161
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v3

    add-int/2addr v13, v3

    .line 2162
    move v12, v0

    move v11, v1

    move v10, v2

    goto/16 :goto_d

    .line 2164
    .end local v0    # "result":Z
    .end local v1    # "continuationPc":I
    .end local v2    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    .restart local v18    # "result":Z
    :cond_19
    add-int/lit8 v0, v13, 0x6

    .line 2165
    .local v0, "nextpc":I
    aget-byte v20, v9, v0

    .line 2166
    .local v20, "nextop":I
    iget v6, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2167
    .local v6, "startcp":I
    invoke-static/range {v20 .. v20}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 2168
    add-int/lit8 v21, v0, 0x1

    .line 2169
    .end local v0    # "nextpc":I
    .local v21, "nextpc":I
    nop

    .line 2170
    const/16 v22, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, v20

    move-object v3, v9

    move/from16 v4, v21

    move/from16 v5, p3

    move/from16 v23, v6

    .end local v6    # "startcp":I
    .local v23, "startcp":I
    move/from16 v6, v22

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v0

    .line 2173
    .local v0, "match":I
    if-gez v0, :cond_1b

    .line 2174
    if-nez v15, :cond_1a

    move/from16 v1, v16

    goto :goto_8

    :cond_1a
    const/4 v1, 0x0

    .line 2175
    .end local v18    # "result":Z
    .local v1, "result":Z
    :goto_8
    iget v2, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2176
    .end local v11    # "continuationPc":I
    .local v2, "continuationPc":I
    iget v3, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2177
    .end local v10    # "continuationOp":I
    .local v3, "continuationOp":I
    add-int/lit8 v13, v13, 0x4

    .line 2178
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v4

    add-int/2addr v13, v4

    .line 2179
    move v12, v1

    move v11, v2

    move v10, v3

    goto/16 :goto_d

    .line 2181
    .end local v1    # "result":Z
    .end local v2    # "continuationPc":I
    .end local v3    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    .restart local v18    # "result":Z
    :cond_1b
    const/4 v1, 0x1

    .line 2182
    .end local v18    # "result":Z
    .restart local v1    # "result":Z
    move v2, v0

    move/from16 v21, v1

    move/from16 v18, v2

    .end local v21    # "nextpc":I
    .local v2, "nextpc":I
    goto :goto_9

    .line 2167
    .end local v1    # "result":Z
    .end local v2    # "nextpc":I
    .end local v23    # "startcp":I
    .local v0, "nextpc":I
    .restart local v6    # "startcp":I
    .restart local v18    # "result":Z
    :cond_1c
    move/from16 v23, v6

    .end local v6    # "startcp":I
    .restart local v23    # "startcp":I
    move/from16 v21, v18

    move/from16 v18, v0

    .line 2184
    .end local v0    # "nextpc":I
    .local v18, "nextpc":I
    .local v21, "result":Z
    :goto_9
    const/16 v10, 0x33

    .line 2185
    move v11, v13

    .line 2186
    iget v5, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v6, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    const/4 v4, 0x0

    move-object/from16 v0, p1

    move v1, v15

    move/from16 v2, v19

    move/from16 v3, v23

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2194
    if-nez v15, :cond_1d

    .line 2195
    iget v4, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v5, v8, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    const/16 v1, 0x33

    move-object/from16 v0, p1

    move v2, v13

    move/from16 v3, v23

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BIIII)V

    .line 2202
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    .line 2203
    .local v0, "parenCount":I
    add-int/lit8 v1, v13, 0x2

    invoke-static {v9, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    .line 2204
    .local v1, "parenIndex":I
    const/4 v2, 0x0

    .local v2, "k":I
    :goto_a
    if-ge v2, v0, :cond_1d

    .line 2205
    add-int v3, v1, v2

    const/4 v4, 0x0

    invoke-virtual {v7, v3, v12, v4}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 2204
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 2208
    .end local v0    # "parenCount":I
    .end local v1    # "parenIndex":I
    .end local v2    # "k":I
    .end local v8    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v15    # "new_min":I
    .end local v19    # "new_max":I
    .end local v23    # "startcp":I
    :cond_1d
    aget-byte v0, v9, v18

    const/16 v1, 0x31

    if-eq v0, v1, :cond_1e

    .line 2210
    move/from16 v0, v18

    .line 2211
    .end local v13    # "pc":I
    .local v0, "pc":I
    add-int/lit8 v13, v0, 0x1

    .end local v0    # "pc":I
    .restart local v13    # "pc":I
    aget-byte v14, v9, v0

    .line 2213
    .end local v18    # "nextpc":I
    .end local v20    # "nextop":I
    move/from16 v8, p3

    move/from16 v12, v21

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 2208
    .restart local v18    # "nextpc":I
    .restart local v20    # "nextop":I
    :cond_1e
    move/from16 v18, v21

    goto/16 :goto_7

    .line 2123
    .end local v18    # "nextpc":I
    .end local v20    # "nextop":I
    .end local v21    # "result":Z
    .restart local v12    # "result":Z
    :pswitch_5
    move/from16 v18, v12

    .end local v12    # "result":Z
    .local v18, "result":Z
    const/4 v12, 0x1

    .line 2125
    .end local v18    # "result":Z
    .restart local v12    # "result":Z
    move v13, v11

    .line 2126
    move v14, v10

    .line 2127
    move/from16 v8, p3

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 2030
    :pswitch_6
    move/from16 v18, v12

    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    move-result-object v0

    .line 2031
    .local v0, "state":Lorg/mozilla/javascript/regexp/REProgState;
    iget v1, v0, Lorg/mozilla/javascript/regexp/REProgState;->index:I

    iput v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2032
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REProgState;->backTrack:Lorg/mozilla/javascript/regexp/REBackTrackData;

    iput-object v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2033
    iget v1, v0, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2034
    .end local v11    # "continuationPc":I
    .local v1, "continuationPc":I
    iget v2, v0, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2035
    .end local v10    # "continuationOp":I
    .local v2, "continuationOp":I
    if-ne v14, v5, :cond_20

    .line 2036
    if-nez v18, :cond_1f

    move/from16 v3, v16

    goto :goto_b

    :cond_1f
    const/4 v3, 0x0

    :goto_b
    move v12, v3

    .end local v18    # "result":Z
    .restart local v12    # "result":Z
    goto :goto_c

    .line 2035
    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    :cond_20
    move/from16 v12, v18

    .line 2039
    .end local v0    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v18    # "result":Z
    .restart local v12    # "result":Z
    :goto_c
    move v11, v1

    move v10, v2

    goto/16 :goto_d

    .line 2004
    .end local v1    # "continuationPc":I
    .end local v2    # "continuationOp":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    :pswitch_7
    move/from16 v18, v12

    .line 2005
    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    add-int v8, v13, v0

    .line 2006
    .local v8, "nextpc":I
    add-int/lit8 v13, v13, 0x2

    .line 2007
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "pc":I
    .local v12, "pc":I
    aget-byte v14, v9, v13

    .line 2008
    invoke-static {v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 2009
    const/4 v6, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v14

    move-object v3, v9

    move v4, v12

    move v13, v5

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v0

    .line 2010
    .local v0, "match":I
    if-ltz v0, :cond_22

    aget-byte v1, v9, v0

    if-ne v1, v13, :cond_22

    .line 2011
    const/4 v1, 0x0

    .line 2012
    .end local v18    # "result":Z
    .local v1, "result":Z
    move v13, v12

    move v12, v1

    goto :goto_d

    .line 2008
    .end local v0    # "match":I
    .end local v1    # "result":Z
    .restart local v18    # "result":Z
    :cond_21
    move v13, v5

    .line 2015
    :cond_22
    iget v3, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget-object v4, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move v5, v10

    move v6, v11

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2023
    invoke-static {v7, v13, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2025
    .end local v8    # "nextpc":I
    move/from16 v8, p3

    move v13, v12

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1982
    .end local v18    # "result":Z
    .local v12, "result":Z
    .restart local v13    # "pc":I
    :pswitch_8
    move/from16 v18, v12

    .line 1983
    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    add-int v8, v13, v0

    .line 1984
    .restart local v8    # "nextpc":I
    add-int/lit8 v13, v13, 0x2

    .line 1985
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "pc":I
    .local v12, "pc":I
    aget-byte v14, v9, v13

    .line 1986
    invoke-static {v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1987
    const/4 v6, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v14

    move-object v3, v9

    move v4, v12

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v0

    if-gez v0, :cond_25

    .line 1988
    const/4 v0, 0x0

    .line 1989
    .end local v18    # "result":Z
    .local v0, "result":Z
    move v13, v12

    move v12, v0

    .line 2300
    .end local v0    # "result":Z
    .end local v8    # "nextpc":I
    .local v12, "result":Z
    .restart local v13    # "pc":I
    :goto_d
    if-nez v12, :cond_24

    .line 2301
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2302
    .local v0, "backTrackData":Lorg/mozilla/javascript/regexp/REBackTrackData;
    if-eqz v0, :cond_23

    .line 2303
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->previous:Lorg/mozilla/javascript/regexp/REBackTrackData;

    iput-object v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2304
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->parens:[J

    iput-object v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    .line 2305
    iget v1, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->cp:I

    iput v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2306
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    iput-object v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 2307
    iget v10, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->continuationOp:I

    .line 2308
    iget v11, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->continuationPc:I

    .line 2309
    iget v13, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->pc:I

    .line 2310
    iget v14, v0, Lorg/mozilla/javascript/regexp/REBackTrackData;->op:I

    .line 2311
    move/from16 v8, p3

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 2313
    :cond_23
    const/4 v1, 0x0

    return v1

    .line 2316
    .end local v0    # "backTrackData":Lorg/mozilla/javascript/regexp/REBackTrackData;
    :cond_24
    add-int/lit8 v0, v13, 0x1

    .end local v13    # "pc":I
    .local v0, "pc":I
    aget-byte v14, v9, v13

    move/from16 v8, p3

    move v13, v0

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1991
    .end local v0    # "pc":I
    .restart local v8    # "nextpc":I
    .local v12, "pc":I
    .restart local v18    # "result":Z
    :cond_25
    iget v3, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget-object v4, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move v5, v10

    move v6, v11

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 1999
    const/16 v0, 0x2b

    invoke-static {v7, v0, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2001
    .end local v8    # "nextpc":I
    move/from16 v8, p3

    move v13, v12

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1956
    .end local v18    # "result":Z
    .local v12, "result":Z
    .restart local v13    # "pc":I
    :pswitch_9
    move/from16 v18, v12

    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v0

    .line 1957
    .local v0, "offset":I
    add-int/2addr v13, v0

    .line 1958
    add-int/lit8 v1, v13, 0x1

    .end local v13    # "pc":I
    .local v1, "pc":I
    aget-byte v14, v9, v13

    .line 1960
    .end local v0    # "offset":I
    move/from16 v8, p3

    move v13, v1

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1899
    .end local v1    # "pc":I
    .end local v18    # "result":Z
    .restart local v12    # "result":Z
    .restart local v13    # "pc":I
    :pswitch_a
    move/from16 v18, v12

    .line 1933
    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    :goto_e
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v0

    add-int v8, v13, v0

    .line 1934
    .restart local v8    # "nextpc":I
    add-int/lit8 v13, v13, 0x2

    .line 1935
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "pc":I
    .local v12, "pc":I
    aget-byte v13, v9, v13

    .line 1936
    .end local v14    # "op":I
    .local v13, "op":I
    iget v14, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1937
    .local v14, "startcp":I
    invoke-static {v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1938
    const/4 v6, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v13

    move-object v3, v9

    move v4, v12

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v0

    .line 1939
    .local v0, "match":I
    if-gez v0, :cond_26

    .line 1940
    add-int/lit8 v1, v8, 0x1

    .end local v8    # "nextpc":I
    .local v1, "nextpc":I
    aget-byte v2, v9, v8

    .line 1941
    .end local v13    # "op":I
    .local v2, "op":I
    move v13, v1

    .line 1942
    .end local v12    # "pc":I
    .local v13, "pc":I
    move/from16 v8, p3

    move v14, v2

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1944
    .end local v1    # "nextpc":I
    .end local v2    # "op":I
    .restart local v8    # "nextpc":I
    .restart local v12    # "pc":I
    .local v13, "op":I
    :cond_26
    const/4 v1, 0x1

    .line 1945
    .end local v18    # "result":Z
    .local v1, "result":Z
    move v2, v0

    .line 1946
    .end local v12    # "pc":I
    .local v2, "pc":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "pc":I
    .local v3, "pc":I
    aget-byte v2, v9, v2

    move v12, v1

    move v6, v2

    move v13, v3

    .end local v13    # "op":I
    .local v2, "op":I
    goto :goto_f

    .line 1937
    .end local v0    # "match":I
    .end local v1    # "result":Z
    .end local v2    # "op":I
    .end local v3    # "pc":I
    .restart local v12    # "pc":I
    .restart local v13    # "op":I
    .restart local v18    # "result":Z
    :cond_27
    move v6, v13

    move v13, v12

    move/from16 v12, v18

    .line 1948
    .end local v18    # "result":Z
    .local v6, "op":I
    .local v12, "result":Z
    .local v13, "pc":I
    :goto_f
    add-int/lit8 v15, v8, 0x1

    .end local v8    # "nextpc":I
    .local v15, "nextpc":I
    aget-byte v8, v9, v8

    .line 1949
    .local v8, "nextop":B
    move-object/from16 v0, p1

    move v1, v8

    move v2, v15

    move v3, v14

    move v4, v10

    move v5, v11

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BIIII)V

    .line 1952
    .end local v8    # "nextop":B
    .end local v14    # "startcp":I
    .end local v15    # "nextpc":I
    move/from16 v8, p3

    move v14, v6

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1972
    .end local v6    # "op":I
    .local v14, "op":I
    :pswitch_b
    move/from16 v18, v12

    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    .line 1973
    .local v0, "parenIndex":I
    add-int/lit8 v13, v13, 0x2

    .line 1974
    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensIndex(I)I

    move-result v1

    .line 1975
    .local v1, "cap_index":I
    iget v2, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v2, v1

    invoke-virtual {v7, v0, v1, v2}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 1976
    add-int/lit8 v2, v13, 0x1

    .end local v13    # "pc":I
    .local v2, "pc":I
    aget-byte v14, v9, v13

    .line 1978
    .end local v0    # "parenIndex":I
    .end local v1    # "cap_index":I
    move/from16 v8, p3

    move v13, v2

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 1964
    .end local v2    # "pc":I
    .end local v18    # "result":Z
    .restart local v12    # "result":Z
    .restart local v13    # "pc":I
    :pswitch_c
    move/from16 v18, v12

    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    .line 1965
    .restart local v0    # "parenIndex":I
    add-int/lit8 v13, v13, 0x2

    .line 1966
    iget v1, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    const/4 v8, 0x0

    invoke-virtual {v7, v0, v1, v8}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 1967
    add-int/lit8 v1, v13, 0x1

    .end local v13    # "pc":I
    .local v1, "pc":I
    aget-byte v14, v9, v13

    .line 1969
    .end local v0    # "parenIndex":I
    move v13, v1

    move v15, v8

    move/from16 v8, p3

    goto/16 :goto_2

    .line 2051
    .end local v1    # "pc":I
    .end local v18    # "result":Z
    .restart local v12    # "result":Z
    .restart local v13    # "pc":I
    :pswitch_d
    move/from16 v18, v12

    move v8, v15

    move v12, v6

    .end local v12    # "result":Z
    .restart local v18    # "result":Z
    const/4 v0, 0x0

    .line 2052
    .local v0, "greedy":Z
    sparse-switch v14, :sswitch_data_0

    .line 2085
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 2068
    :sswitch_0
    const/4 v0, 0x1

    .line 2071
    :sswitch_1
    const/4 v1, 0x0

    .line 2072
    .local v1, "min":I
    const/4 v2, 0x1

    .line 2073
    .local v2, "max":I
    move v15, v1

    move/from16 v17, v2

    move v6, v13

    move v13, v0

    goto :goto_10

    .line 2061
    .end local v1    # "min":I
    .end local v2    # "max":I
    :sswitch_2
    const/4 v0, 0x1

    .line 2064
    :sswitch_3
    const/4 v1, 0x1

    .line 2065
    .restart local v1    # "min":I
    const/4 v2, -0x1

    .line 2066
    .restart local v2    # "max":I
    move v15, v1

    move/from16 v17, v2

    move v6, v13

    move v13, v0

    goto :goto_10

    .line 2054
    .end local v1    # "min":I
    .end local v2    # "max":I
    :sswitch_4
    const/4 v0, 0x1

    .line 2057
    :sswitch_5
    const/4 v1, 0x0

    .line 2058
    .restart local v1    # "min":I
    const/4 v2, -0x1

    .line 2059
    .restart local v2    # "max":I
    move v15, v1

    move/from16 v17, v2

    move v6, v13

    move v13, v0

    goto :goto_10

    .line 2075
    .end local v1    # "min":I
    .end local v2    # "max":I
    :sswitch_6
    const/4 v0, 0x1

    .line 2078
    :sswitch_7
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v1

    .line 2079
    .restart local v1    # "min":I
    add-int/lit8 v13, v13, 0x2

    .line 2081
    invoke-static {v9, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 2082
    .restart local v2    # "max":I
    add-int/lit8 v13, v13, 0x2

    .line 2083
    move v15, v1

    move/from16 v17, v2

    move v6, v13

    move v13, v0

    .line 2087
    .end local v0    # "greedy":Z
    .end local v1    # "min":I
    .end local v2    # "max":I
    .local v6, "pc":I
    .local v13, "greedy":Z
    .local v15, "min":I
    .local v17, "max":I
    :goto_10
    iget v3, v7, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    const/4 v4, 0x0

    move-object/from16 v0, p1

    move v1, v15

    move/from16 v2, v17

    move v5, v10

    move v8, v6

    .end local v6    # "pc":I
    .local v8, "pc":I
    move v6, v11

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2095
    if-eqz v13, :cond_28

    .line 2096
    const/16 v0, 0x33

    invoke-static {v7, v0, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2097
    const/16 v0, 0x33

    .line 2098
    .end local v10    # "continuationOp":I
    .local v0, "continuationOp":I
    move v1, v8

    .line 2100
    .end local v11    # "continuationPc":I
    .local v1, "continuationPc":I
    add-int/lit8 v6, v8, 0x6

    .line 2101
    .end local v8    # "pc":I
    .restart local v6    # "pc":I
    add-int/lit8 v2, v6, 0x1

    .end local v6    # "pc":I
    .local v2, "pc":I
    aget-byte v3, v9, v6

    move v10, v0

    move v11, v1

    move v13, v2

    move v14, v3

    .end local v14    # "op":I
    .local v3, "op":I
    goto :goto_11

    .line 2103
    .end local v0    # "continuationOp":I
    .end local v1    # "continuationPc":I
    .end local v2    # "pc":I
    .end local v3    # "op":I
    .restart local v8    # "pc":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    .restart local v14    # "op":I
    :cond_28
    if-eqz v15, :cond_29

    .line 2104
    const/16 v0, 0x34

    .line 2105
    .end local v10    # "continuationOp":I
    .restart local v0    # "continuationOp":I
    move v1, v8

    .line 2107
    .end local v11    # "continuationPc":I
    .restart local v1    # "continuationPc":I
    add-int/lit8 v6, v8, 0x6

    .line 2108
    .end local v8    # "pc":I
    .restart local v6    # "pc":I
    add-int/lit8 v2, v6, 0x1

    .end local v6    # "pc":I
    .restart local v2    # "pc":I
    aget-byte v3, v9, v6

    move v10, v0

    move v11, v1

    move v13, v2

    move v14, v3

    .end local v14    # "op":I
    .restart local v3    # "op":I
    goto :goto_11

    .line 2110
    .end local v0    # "continuationOp":I
    .end local v1    # "continuationPc":I
    .end local v2    # "pc":I
    .end local v3    # "op":I
    .restart local v8    # "pc":I
    .restart local v10    # "continuationOp":I
    .restart local v11    # "continuationPc":I
    .restart local v14    # "op":I
    :cond_29
    invoke-static {v7, v12, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2111
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    .line 2112
    add-int/lit8 v6, v8, 0x4

    .line 2113
    .end local v8    # "pc":I
    .restart local v6    # "pc":I
    invoke-static {v9, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v0

    add-int/2addr v6, v0

    .line 2114
    add-int/lit8 v0, v6, 0x1

    .end local v6    # "pc":I
    .local v0, "pc":I
    aget-byte v1, v9, v6

    move v13, v0

    move v14, v1

    .line 2118
    .end local v0    # "pc":I
    .end local v15    # "min":I
    .end local v17    # "max":I
    .local v13, "pc":I
    :goto_11
    move/from16 v8, p3

    move/from16 v12, v18

    const/4 v15, 0x0

    goto/16 :goto_2

    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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
        :pswitch_6
        :pswitch_6
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x19 -> :sswitch_6
        0x1a -> :sswitch_4
        0x1b -> :sswitch_2
        0x1c -> :sswitch_0
        0x2d -> :sswitch_5
        0x2e -> :sswitch_3
        0x2f -> :sswitch_1
        0x30 -> :sswitch_7
    .end sparse-switch
.end method

.method private static flatNIMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z
    .locals 7
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "matchChars"    # I
    .param p2, "length"    # I
    .param p3, "input"    # Ljava/lang/String;
    .param p4, "end"    # I

    .line 1349
    iget v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v0, p2

    const/4 v1, 0x0

    if-le v0, p4, :cond_0

    return v1

    .line 1350
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    .line 1351
    .local v0, "source":[C
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_2

    .line 1352
    add-int v3, p1, v2

    aget-char v3, v0, v3

    .line 1353
    .local v3, "c1":C
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v2

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1354
    .local v4, "c2":C
    if-eq v3, v4, :cond_1

    invoke-static {v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v5

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    if-eq v5, v6, :cond_1

    .line 1355
    return v1

    .line 1351
    .end local v3    # "c1":C
    .end local v4    # "c2":C
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1358
    .end local v2    # "i":I
    :cond_2
    iget v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v1, p2

    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1359
    const/4 v1, 0x1

    return v1
.end method

.method private static flatNMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z
    .locals 4
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "matchChars"    # I
    .param p2, "length"    # I
    .param p3, "input"    # Ljava/lang/String;
    .param p4, "end"    # I

    .line 1337
    iget v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v0, p2

    const/4 v1, 0x0

    if-le v0, p4, :cond_0

    return v1

    .line 1338
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_2

    .line 1339
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int v3, p1, v0

    aget-char v2, v2, v3

    iget v3, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v3, v0

    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_1

    .line 1340
    return v1

    .line 1338
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1343
    .end local v0    # "i":I
    :cond_2
    iget v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v0, p2

    iput v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1344
    const/4 v0, 0x1

    return v0
.end method

.method private static getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;ILjava/lang/String;)I
    .locals 6
    .param p0, "c"    # C
    .param p1, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p2, "maxValue"    # I
    .param p3, "overflowMessageId"    # Ljava/lang/String;

    .line 743
    const/4 v0, 0x0

    .line 744
    .local v0, "overflow":Z
    iget v1, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 745
    .local v1, "start":I
    iget-object v2, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 746
    .local v2, "src":[C
    add-int/lit8 v3, p0, -0x30

    .line 747
    .local v3, "value":I
    :goto_0
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v5, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-eq v4, v5, :cond_3

    .line 748
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char p0, v2, v4

    .line 749
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_0

    .line 750
    goto :goto_2

    .line 752
    :cond_0
    if-nez v0, :cond_2

    .line 753
    mul-int/lit8 v4, v3, 0xa

    add-int/lit8 v5, p0, -0x30

    add-int/2addr v4, v5

    .line 754
    .local v4, "v":I
    if-ge v4, p2, :cond_1

    .line 755
    move v3, v4

    goto :goto_1

    .line 757
    :cond_1
    const/4 v0, 0x1

    .line 758
    move v3, p2

    .line 747
    .end local v4    # "v":I
    :cond_2
    :goto_1
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_0

    .line 762
    :cond_3
    :goto_2
    if-eqz v0, :cond_4

    .line 763
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v4, v1

    invoke-static {v2, v1, v4}, Ljava/lang/String;->valueOf([CII)Ljava/lang/String;

    move-result-object v4

    invoke-static {p3, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 765
    :cond_4
    return v3
.end method

.method private static getImpl(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/regexp/RegExpImpl;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;

    .line 211
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/regexp/RegExpImpl;

    return-object v0
.end method

.method private static getIndex([BI)I
    .locals 2
    .param p0, "array"    # [B
    .param p1, "pc"    # I

    .line 1162
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static getOffset([BI)I
    .locals 1
    .param p0, "array"    # [B
    .param p1, "pc"    # I

    .line 1150
    invoke-static {p0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    return v0
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 117
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersion(I)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    .line 118
    .local v0, "proto":Lorg/mozilla/javascript/regexp/NativeRegExp;
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, ""

    invoke-static {p0, v3, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 119
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->activatePrototypeMap(I)V

    .line 120
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 121
    invoke-static {p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 123
    new-instance v1, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;

    invoke-direct {v1}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;-><init>()V

    .line 126
    .local v1, "ctor":Lorg/mozilla/javascript/regexp/NativeRegExpCtor;
    const-string v2, "constructor"

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 128
    invoke-static {v1, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->setFunctionProtoAndParent(Lorg/mozilla/javascript/BaseFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    .line 130
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->setImmunePrototypeProperty(Ljava/lang/Object;)V

    .line 132
    if-eqz p2, :cond_0

    .line 133
    invoke-virtual {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->sealObject()V

    .line 134
    invoke-virtual {v1}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->sealObject()V

    .line 137
    :cond_0
    const-string v2, "RegExp"

    invoke-static {p1, v2, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 139
    invoke-static {p0, p1, v1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolSpecies(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 140
    return-void
.end method

.method private static isControlLetter(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 385
    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x41

    if-gt v0, p0, :cond_2

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static isDigit(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 377
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isLineTerm(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 389
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v0

    return v0
.end method

.method private static isREWhiteSpace(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 393
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v0

    return v0
.end method

.method private static isWord(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 381
    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-le p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x41

    if-gt v0, p0, :cond_1

    const/16 v0, 0x5a

    if-le p0, v0, :cond_3

    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0x5f

    if-ne p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static matchRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECompiled;Ljava/lang/String;IIZ)Z
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p2, "re"    # Lorg/mozilla/javascript/regexp/RECompiled;
    .param p3, "input"    # Ljava/lang/String;
    .param p4, "start"    # I
    .param p5, "end"    # I
    .param p6, "multiline"    # Z

    .line 2328
    iget v0, p2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2329
    iget v0, p2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    new-array v0, v0, [J

    iput-object v0, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    goto :goto_0

    .line 2331
    :cond_0
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    .line 2334
    :goto_0
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2335
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 2337
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-nez p6, :cond_2

    iget v3, p2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v0

    :goto_2
    iput-boolean v3, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    .line 2338
    iput-object p2, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 2340
    iget-object v3, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v3, v3, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 2345
    .local v3, "anchorCh":I
    move v4, p4

    .local v4, "i":I
    :goto_3
    if-gt v4, p5, :cond_b

    .line 2351
    if-ltz v3, :cond_6

    .line 2353
    :goto_4
    if-ne v4, p5, :cond_3

    .line 2354
    return v2

    .line 2356
    :cond_3
    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 2357
    .local v5, "matchCh":C
    if-eq v5, v3, :cond_6

    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_4

    .line 2359
    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    int-to-char v7, v3

    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v7

    if-ne v6, v7, :cond_4

    .line 2360
    goto :goto_5

    .line 2363
    :cond_4
    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_5

    .line 2364
    return v2

    .line 2367
    :cond_5
    nop

    .end local v5    # "matchCh":C
    add-int/lit8 v4, v4, 0x1

    .line 2368
    goto :goto_4

    .line 2370
    :cond_6
    :goto_5
    iput v4, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2371
    sub-int v5, v4, p4

    iput v5, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    .line 2372
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_6
    iget v6, p2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    if-ge v5, v6, :cond_7

    .line 2373
    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    const-wide/16 v7, -0x1

    aput-wide v7, v6, v5

    .line 2372
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 2375
    .end local v5    # "j":I
    :cond_7
    invoke-static {p0, p1, p3, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeREBytecode(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I)Z

    move-result v5

    .line 2377
    .local v5, "result":Z
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2378
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 2379
    if-eqz v5, :cond_8

    .line 2380
    return v0

    .line 2382
    :cond_8
    const/4 v6, -0x2

    if-ne v3, v6, :cond_9

    iget-boolean v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    if-nez v6, :cond_9

    .line 2383
    iput p5, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    .line 2384
    return v2

    .line 2387
    :cond_9
    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_a

    .line 2388
    return v2

    .line 2391
    :cond_a
    iget v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v6, p4

    .line 2345
    .end local v4    # "i":I
    .end local v5    # "result":Z
    .local v6, "i":I
    add-int/lit8 v4, v6, 0x1

    .end local v6    # "i":I
    .restart local v4    # "i":I
    goto :goto_3

    .line 2393
    .end local v4    # "i":I
    :cond_b
    return v2
.end method

.method private static parseAlternative(Lorg/mozilla/javascript/regexp/CompilerState;)Z
    .locals 5
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;

    .line 506
    const/4 v0, 0x0

    .line 507
    .local v0, "headTerm":Lorg/mozilla/javascript/regexp/RENode;
    const/4 v1, 0x0

    .line 508
    .local v1, "tailTerm":Lorg/mozilla/javascript/regexp/RENode;
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 510
    .local v2, "source":[C
    :cond_0
    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v4, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-eq v3, v4, :cond_4

    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v3, v2, v3

    const/16 v4, 0x7c

    if-eq v3, v4, :cond_4

    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    if-eqz v3, :cond_1

    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v3, v2, v3

    const/16 v4, 0x29

    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 518
    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseTerm(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x0

    return v3

    .line 519
    :cond_2
    if-nez v0, :cond_3

    .line 520
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 521
    move-object v1, v0

    goto :goto_0

    .line 522
    :cond_3
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v3, v1, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    .line 523
    :goto_0
    iget-object v3, v1, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    if-eqz v3, :cond_0

    iget-object v1, v1, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_0

    .line 513
    :cond_4
    :goto_1
    const/4 v3, 0x1

    if-nez v0, :cond_5

    .line 514
    new-instance v4, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v4, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_2

    .line 515
    :cond_5
    iput-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 516
    :goto_2
    return v3
.end method

.method private static parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z
    .locals 9
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;

    .line 451
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseAlternative(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 452
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 453
    .local v0, "source":[C
    iget v2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 454
    .local v2, "index":I
    array-length v3, v0

    const/4 v4, 0x1

    if-eq v2, v3, :cond_6

    aget-char v3, v0, v2

    const/16 v5, 0x7c

    if-ne v3, v5, :cond_6

    .line 456
    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 457
    new-instance v3, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v5, 0x1f

    invoke-direct {v3, v5}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    .line 458
    .local v3, "result":Lorg/mozilla/javascript/regexp/RENode;
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v5, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    .line 459
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v5

    if-nez v5, :cond_1

    return v1

    .line 460
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    .line 461
    iput-object v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 466
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/16 v5, 0xe

    if-ne v1, v5, :cond_3

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v5, :cond_3

    .line 467
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_2

    const/16 v1, 0x35

    goto :goto_0

    :cond_2
    const/16 v1, 0x36

    :goto_0
    iput-byte v1, v3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    .line 468
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput-char v1, v3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 469
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput v1, v3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 472
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0xd

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_1

    .line 473
    :cond_3
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/16 v6, 0x37

    const/16 v7, 0x100

    const/16 v8, 0x16

    if-ne v1, v8, :cond_4

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    if-ge v1, v7, :cond_4

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v5, :cond_4

    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_4

    .line 477
    iput-byte v6, v3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    .line 478
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput-char v1, v3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 479
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    iput v1, v3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 482
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0xd

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_1

    .line 483
    :cond_4
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v5, :cond_5

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v8, :cond_5

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    if-ge v1, v7, :cond_5

    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_5

    .line 487
    iput-byte v6, v3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    .line 488
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput-char v1, v3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 489
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    iput v1, v3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 492
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0xd

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_1

    .line 495
    :cond_5
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0x9

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 498
    .end local v3    # "result":Lorg/mozilla/javascript/regexp/RENode;
    :cond_6
    :goto_1
    return v4
.end method

.method private static parseTerm(Lorg/mozilla/javascript/regexp/CompilerState;)Z
    .locals 16
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;

    .line 769
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 770
    .local v1, "src":[C
    iget v2, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v2

    .line 771
    .local v2, "c":C
    const/4 v3, 0x2

    .line 772
    .local v3, "nDigits":I
    iget v4, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    .line 777
    .local v4, "parenBaseCount":I
    const/16 v5, 0xc

    const/4 v8, 0x6

    const/4 v9, 0x4

    const v10, 0xffff

    const/4 v11, 0x2

    const/4 v12, 0x3

    const/16 v13, 0x8

    const-string v14, ""

    const/4 v6, 0x1

    sparse-switch v2, :sswitch_data_0

    .line 1041
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v7, 0xe

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1042
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-char v2, v5, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 1043
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v6, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 1044
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v6

    iput v7, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 1045
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v12

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto/16 :goto_9

    .line 780
    :sswitch_0
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v11}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 781
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 782
    return v6

    .line 788
    :sswitch_1
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v8, v11, :cond_8

    .line 789
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v11, v8, 0x1

    iput v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v8

    .line 790
    const/16 v8, 0x37

    const/16 v11, 0x20

    const-string v15, "msg.bad.backref"

    const/16 v7, 0x30

    sparse-switch v2, :sswitch_data_1

    .line 951
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v7, 0xe

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 952
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-char v2, v5, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 953
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v6, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 954
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v6

    iput v7, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 955
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v12

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 956
    goto/16 :goto_9

    .line 942
    :sswitch_2
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0x9

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 943
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 944
    goto/16 :goto_9

    .line 888
    :sswitch_3
    const/16 v2, 0xb

    .line 889
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 890
    goto/16 :goto_9

    .line 904
    :sswitch_4
    add-int/lit8 v3, v3, 0x2

    .line 907
    :sswitch_5
    const/4 v7, 0x0

    .line 909
    .local v7, "n":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-ge v8, v3, :cond_1

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v9, v11, :cond_1

    .line 910
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v11, v9, 0x1

    iput v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v9

    .line 911
    invoke-static {v2, v7}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v7

    .line 912
    if-gez v7, :cond_0

    .line 915
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v11, v8, 0x2

    sub-int/2addr v9, v11

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 916
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v11, v9, 0x1

    iput v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v9

    .line 917
    goto :goto_1

    .line 909
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 920
    :cond_1
    :goto_1
    int-to-char v2, v7

    .line 922
    .end local v7    # "n":I
    .end local v8    # "i":I
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 923
    goto/16 :goto_9

    .line 884
    :sswitch_6
    const/16 v2, 0x9

    .line 885
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 886
    goto/16 :goto_9

    .line 934
    :sswitch_7
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0xb

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 935
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 936
    goto/16 :goto_9

    .line 880
    :sswitch_8
    const/16 v2, 0xd

    .line 881
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 882
    goto/16 :goto_9

    .line 876
    :sswitch_9
    const/16 v2, 0xa

    .line 877
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 878
    goto/16 :goto_9

    .line 872
    :sswitch_a
    const/16 v2, 0xc

    .line 873
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 874
    goto/16 :goto_9

    .line 926
    :sswitch_b
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/4 v8, 0x7

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 927
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 928
    goto/16 :goto_9

    .line 893
    :sswitch_c
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v7, v8, :cond_2

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isControlLetter(C)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 894
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v8, v7, 0x1

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    and-int/lit8 v7, v7, 0x1f

    int-to-char v2, v7

    goto :goto_2

    .line 897
    :cond_2
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 898
    const/16 v2, 0x5c

    .line 900
    :goto_2
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 901
    goto/16 :goto_9

    .line 793
    :sswitch_d
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v9}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 794
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 795
    return v6

    .line 946
    :sswitch_e
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0xa

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 947
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 948
    goto/16 :goto_9

    .line 938
    :sswitch_f
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v7, v5}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 939
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 940
    goto/16 :goto_9

    .line 930
    :sswitch_10
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v7, v13}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 931
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 932
    goto/16 :goto_9

    .line 797
    :sswitch_11
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/4 v7, 0x5

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 798
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 799
    return v6

    .line 832
    :sswitch_12
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v9, v6

    .line 833
    .local v9, "termStart":I
    const-string v13, "msg.overlarge.backref"

    invoke-static {v2, v0, v10, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;ILjava/lang/String;)I

    move-result v13

    .line 834
    .local v13, "num":I
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    if-le v13, v5, :cond_3

    .line 835
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v5, v15, v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportWarning(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 840
    :cond_3
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    if-le v13, v5, :cond_6

    .line 841
    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 842
    const/16 v5, 0x38

    if-lt v2, v5, :cond_4

    .line 845
    const/16 v2, 0x5c

    .line 846
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 847
    goto/16 :goto_9

    .line 849
    :cond_4
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 850
    add-int/lit8 v5, v2, -0x30

    .line 851
    .end local v13    # "num":I
    .local v5, "num":I
    :goto_3
    if-ge v5, v11, :cond_5

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v13, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v12, v13, :cond_5

    .line 852
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 853
    if-lt v2, v7, :cond_5

    if-gt v2, v8, :cond_5

    .line 854
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 855
    mul-int/lit8 v12, v5, 0x8

    add-int/lit8 v13, v2, -0x30

    add-int v5, v12, v13

    goto :goto_3

    .line 858
    :cond_5
    int-to-char v2, v5

    .line 859
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 860
    goto/16 :goto_9

    .line 863
    .end local v5    # "num":I
    .restart local v13    # "num":I
    :cond_6
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v7, 0xd

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 864
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    add-int/lit8 v7, v13, -0x1

    iput v7, v5, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    .line 865
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v12

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 866
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    if-ge v5, v13, :cond_14

    .line 867
    iput v13, v0, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    goto/16 :goto_9

    .line 808
    .end local v9    # "termStart":I
    .end local v13    # "num":I
    :sswitch_13
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v5, v15, v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportWarning(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    const/4 v5, 0x0

    .line 813
    .restart local v5    # "num":I
    :goto_4
    if-ge v5, v11, :cond_7

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v9, v12, :cond_7

    .line 814
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v9

    .line 815
    if-lt v2, v7, :cond_7

    if-gt v2, v8, :cond_7

    .line 816
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v9, v6

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 817
    mul-int/lit8 v9, v5, 0x8

    add-int/lit8 v12, v2, -0x30

    add-int v5, v9, v12

    goto :goto_4

    .line 820
    :cond_7
    int-to-char v2, v5

    .line 821
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 822
    goto/16 :goto_9

    .line 961
    .end local v5    # "num":I
    :cond_8
    const-string v5, "msg.trail.backslash"

    invoke-static {v5, v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 962
    const/4 v5, 0x0

    return v5

    .line 1004
    :sswitch_14
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v7, 0x16

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1005
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1006
    .local v5, "termStart":I
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v5, v7, Lorg/mozilla/javascript/regexp/RENode;->startIndex:I

    .line 1008
    :goto_5
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ne v7, v8, :cond_9

    .line 1009
    const-string v6, "msg.unterm.class"

    invoke-static {v6, v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1010
    const/4 v6, 0x0

    return v6

    .line 1012
    :cond_9
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    const/16 v8, 0x5c

    if-ne v7, v8, :cond_a

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_6

    .line 1014
    :cond_a
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    const/16 v8, 0x5d

    if-ne v7, v8, :cond_c

    .line 1015
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v8, v5

    iput v8, v7, Lorg/mozilla/javascript/regexp/RENode;->kidlen:I

    .line 1016
    nop

    .line 1021
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    iput v8, v7, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 1026
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    invoke-static {v0, v7, v1, v5, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->calculateBitmapSize(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RENode;[CII)Z

    move-result v7

    if-nez v7, :cond_b

    .line 1027
    const/4 v6, 0x0

    return v6

    .line 1028
    :cond_b
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v12

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1029
    goto/16 :goto_9

    .line 1019
    :cond_c
    :goto_6
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v7, v6

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_5

    .line 1032
    .end local v5    # "termStart":I
    :sswitch_15
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1033
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1034
    goto/16 :goto_9

    .line 1038
    :sswitch_16
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v5, v6

    aget-char v5, v1, v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    const-string v6, "msg.bad.quant"

    invoke-static {v6, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1039
    const/4 v5, 0x0

    return v5

    .line 1001
    :sswitch_17
    const/4 v5, 0x0

    const-string v6, "msg.re.unmatched.right.paren"

    invoke-static {v6, v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1002
    return v5

    .line 965
    :sswitch_18
    const/4 v5, 0x0

    .line 966
    .local v5, "result":Lorg/mozilla/javascript/regexp/RENode;
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 967
    .local v7, "termStart":I
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    iget v13, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    const/16 v15, 0x29

    if-ge v12, v13, :cond_f

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v12, v1, v12

    const/16 v13, 0x3f

    if-ne v12, v13, :cond_f

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    aget-char v12, v1, v12

    move v2, v12

    const/16 v13, 0x21

    const/16 v10, 0x3d

    if-eq v12, v10, :cond_d

    if-eq v2, v13, :cond_d

    const/16 v12, 0x3a

    if-ne v2, v12, :cond_f

    .line 970
    :cond_d
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v8, v11

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 971
    if-ne v2, v10, :cond_e

    .line 972
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v15}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    move-object v5, v8

    .line 974
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v8, v9

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_7

    .line 975
    :cond_e
    if-ne v2, v13, :cond_10

    .line 976
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v10, 0x2a

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    move-object v5, v8

    .line 978
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v8, v9

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_7

    .line 981
    :cond_f
    new-instance v9, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v10, 0x1d

    invoke-direct {v9, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    move-object v5, v9

    .line 983
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v9, v8

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 984
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    iput v8, v5, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    .line 986
    :cond_10
    :goto_7
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    add-int/2addr v8, v6

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    .line 987
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v8

    if-nez v8, :cond_11

    const/4 v6, 0x0

    return v6

    .line 988
    :cond_11
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-eq v8, v9, :cond_13

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v8, v1, v8

    if-eq v8, v15, :cond_12

    goto :goto_8

    .line 992
    :cond_12
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v8, v6

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 993
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    sub-int/2addr v8, v6

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    .line 994
    if-eqz v5, :cond_14

    .line 995
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v8, v5, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    .line 996
    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_9

    .line 989
    :cond_13
    :goto_8
    const-string v6, "msg.unterm.paren"

    invoke-static {v6, v14}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    const/4 v6, 0x0

    return v6

    .line 784
    .end local v5    # "result":Lorg/mozilla/javascript/regexp/RENode;
    .end local v7    # "termStart":I
    :sswitch_19
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v12}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 785
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 786
    return v6

    .line 1049
    :cond_14
    :goto_9
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1050
    .local v5, "term":Lorg/mozilla/javascript/regexp/RENode;
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ne v7, v8, :cond_15

    .line 1051
    return v6

    .line 1053
    :cond_15
    const/4 v7, 0x0

    .line 1054
    .local v7, "hasQ":Z
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v8, v1, v8

    const/4 v9, -0x1

    const/16 v10, 0x19

    sparse-switch v8, :sswitch_data_2

    goto/16 :goto_b

    .line 1081
    :sswitch_1a
    const/4 v8, 0x0

    .line 1082
    .local v8, "min":I
    const/4 v9, -0x1

    .line 1083
    .local v9, "max":I
    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1091
    .local v11, "leftCurl":I
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_19

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v12, v1, v12

    move v2, v12

    invoke-static {v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v12

    if-eqz v12, :cond_19

    .line 1092
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1093
    const-string v12, "msg.overlarge.min"

    const v13, 0xffff

    invoke-static {v2, v0, v13, v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;ILjava/lang/String;)I

    move-result v8

    .line 1094
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_19

    .line 1095
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 1096
    const/16 v12, 0x2c

    if-ne v2, v12, :cond_17

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_17

    .line 1097
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 1098
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v12

    if-eqz v12, :cond_18

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v6

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_18

    .line 1099
    const-string v12, "msg.overlarge.max"

    const v13, 0xffff

    invoke-static {v2, v0, v13, v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;ILjava/lang/String;)I

    move-result v9

    .line 1100
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 1101
    if-gt v8, v9, :cond_16

    goto :goto_a

    .line 1102
    :cond_16
    nop

    .line 1105
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1106
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v6, v10}, [Ljava/lang/Object;

    move-result-object v6

    .line 1103
    const-string v10, "msg.max.lt.min"

    invoke-static {v10, v6}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1107
    .local v6, "msg":Ljava/lang/String;
    const-string v10, "SyntaxError"

    invoke-static {v10, v6}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v10

    throw v10

    .line 1111
    .end local v6    # "msg":Ljava/lang/String;
    :cond_17
    move v9, v8

    .line 1114
    :cond_18
    :goto_a
    const/16 v12, 0x7d

    if-ne v2, v12, :cond_19

    .line 1115
    new-instance v12, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v12, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1116
    iget-object v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v8, v10, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1117
    iget-object v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v9, v10, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1120
    iget v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/16 v12, 0xc

    add-int/2addr v10, v12

    iput v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1121
    const/4 v7, 0x1

    .line 1125
    :cond_19
    if-nez v7, :cond_1a

    .line 1126
    iput v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_b

    .line 1072
    .end local v8    # "min":I
    .end local v9    # "max":I
    .end local v11    # "leftCurl":I
    :sswitch_1b
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1073
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v9, 0x0

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1074
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v6, v8, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1076
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/16 v9, 0x8

    add-int/2addr v8, v9

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1077
    const/4 v7, 0x1

    .line 1078
    goto :goto_b

    .line 1056
    :sswitch_1c
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1057
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v6, v8, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1058
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1060
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/16 v9, 0x8

    add-int/2addr v8, v9

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1061
    const/4 v7, 0x1

    .line 1062
    goto :goto_b

    .line 1064
    :sswitch_1d
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1065
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v10, 0x0

    iput v10, v8, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1066
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1068
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/16 v9, 0x8

    add-int/2addr v8, v9

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1069
    const/4 v7, 0x1

    .line 1070
    nop

    .line 1131
    :cond_1a
    :goto_b
    if-nez v7, :cond_1b

    return v6

    .line 1133
    :cond_1b
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v8, v6

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1134
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v5, v8, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    .line 1135
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v4, v8, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    .line 1136
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    sub-int/2addr v9, v4

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->parenCount:I

    .line 1137
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v8, v9, :cond_1c

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v8, v1, v8

    const/16 v9, 0x3f

    if-ne v8, v9, :cond_1c

    .line 1138
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v8, v6

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1139
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v9, 0x0

    iput-boolean v9, v8, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    goto :goto_c

    .line 1140
    :cond_1c
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-boolean v6, v8, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    .line 1141
    :goto_c
    return v6

    :sswitch_data_0
    .sparse-switch
        0x24 -> :sswitch_19
        0x28 -> :sswitch_18
        0x29 -> :sswitch_17
        0x2a -> :sswitch_16
        0x2b -> :sswitch_16
        0x2e -> :sswitch_15
        0x3f -> :sswitch_16
        0x5b -> :sswitch_14
        0x5c -> :sswitch_1
        0x5e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x30 -> :sswitch_13
        0x31 -> :sswitch_12
        0x32 -> :sswitch_12
        0x33 -> :sswitch_12
        0x34 -> :sswitch_12
        0x35 -> :sswitch_12
        0x36 -> :sswitch_12
        0x37 -> :sswitch_12
        0x38 -> :sswitch_12
        0x39 -> :sswitch_12
        0x42 -> :sswitch_11
        0x44 -> :sswitch_10
        0x53 -> :sswitch_f
        0x57 -> :sswitch_e
        0x62 -> :sswitch_d
        0x63 -> :sswitch_c
        0x64 -> :sswitch_b
        0x66 -> :sswitch_a
        0x6e -> :sswitch_9
        0x72 -> :sswitch_8
        0x73 -> :sswitch_7
        0x74 -> :sswitch_6
        0x75 -> :sswitch_4
        0x76 -> :sswitch_3
        0x77 -> :sswitch_2
        0x78 -> :sswitch_5
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x2a -> :sswitch_1d
        0x2b -> :sswitch_1c
        0x3f -> :sswitch_1b
        0x7b -> :sswitch_1a
    .end sparse-switch
.end method

.method private static popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;
    .locals 2
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;

    .line 1314
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1315
    .local v0, "state":Lorg/mozilla/javascript/regexp/REProgState;
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REProgState;->previous:Lorg/mozilla/javascript/regexp/REProgState;

    iput-object v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1316
    return-object v0
.end method

.method private static processCharSet(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V
    .locals 1
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "charSet"    # Lorg/mozilla/javascript/regexp/RECharSet;

    .line 1443
    monitor-enter p1

    .line 1444
    :try_start_0
    iget-boolean v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->converted:Z

    if-nez v0, :cond_0

    .line 1445
    invoke-static {p0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->processCharSetImpl(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V

    .line 1446
    const/4 v0, 0x1

    iput-boolean v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->converted:Z

    .line 1448
    :cond_0
    monitor-exit p1

    .line 1449
    return-void

    .line 1448
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static processCharSetImpl(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V
    .locals 13
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "charSet"    # Lorg/mozilla/javascript/regexp/RECharSet;

    .line 1452
    iget v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->startIndex:I

    .line 1453
    .local v0, "src":I
    iget v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->strlength:I

    add-int/2addr v1, v0

    .line 1455
    .local v1, "end":I
    const/4 v2, 0x0

    .line 1461
    .local v2, "rangeStart":C
    const/4 v3, 0x0

    .line 1463
    .local v3, "inRange":Z
    iget v4, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v4, v4, 0x8

    .line 1464
    .local v4, "byteLength":I
    new-array v5, v4, [B

    iput-object v5, p1, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    .line 1466
    if-ne v0, v1, :cond_0

    return-void

    .line 1468
    :cond_0
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v5, v5, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v5, v5, v0

    const/16 v6, 0x5e

    if-ne v5, v6, :cond_2

    .line 1469
    iget-boolean v5, p1, Lorg/mozilla/javascript/regexp/RECharSet;->sense:Z

    if-nez v5, :cond_1

    .line 1470
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1469
    :cond_1
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    .line 1472
    :cond_2
    iget-boolean v5, p1, Lorg/mozilla/javascript/regexp/RECharSet;->sense:Z

    if-eqz v5, :cond_20

    .line 1475
    :cond_3
    :goto_0
    if-eq v0, v1, :cond_1f

    .line 1476
    const/4 v5, 0x2

    .line 1477
    .local v5, "nDigits":I
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v6, v6, v0

    const/16 v7, 0x2d

    packed-switch v6, :pswitch_data_0

    .line 1613
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v8, v0, 0x1

    .end local v0    # "src":I
    .local v8, "src":I
    aget-char v6, v6, v0

    move v0, v8

    .local v6, "thisCh":C
    goto/16 :goto_8

    .line 1479
    .end local v6    # "thisCh":C
    .end local v8    # "src":I
    .restart local v0    # "src":I
    :pswitch_0
    add-int/lit8 v0, v0, 0x1

    .line 1480
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v8, v0, 0x1

    .end local v0    # "src":I
    .restart local v8    # "src":I
    aget-char v0, v6, v0

    .line 1481
    .local v0, "c":C
    const/16 v6, 0x30

    sparse-switch v0, :sswitch_data_0

    .line 1607
    move v6, v0

    .line 1608
    .restart local v6    # "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1591
    .end local v6    # "thisCh":C
    :sswitch_0
    if-eqz v3, :cond_4

    .line 1592
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1593
    const/4 v3, 0x0

    .line 1595
    :cond_4
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_1
    if-ltz v6, :cond_6

    .line 1596
    int-to-char v7, v6

    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v7

    if-eqz v7, :cond_5

    int-to-char v7, v6

    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1595
    :cond_5
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    :cond_6
    move v0, v8

    goto :goto_0

    .line 1498
    .end local v6    # "i":I
    :sswitch_1
    const/16 v6, 0xb

    .line 1499
    .local v6, "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1509
    .end local v6    # "thisCh":C
    :sswitch_2
    add-int/lit8 v5, v5, 0x2

    .line 1512
    :sswitch_3
    const/4 v6, 0x0

    .line 1513
    .local v6, "n":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    if-ge v9, v5, :cond_8

    if-ge v8, v1, :cond_8

    .line 1514
    iget-object v10, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v10, v10, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v11, v8, 0x1

    .end local v8    # "src":I
    .local v11, "src":I
    aget-char v0, v10, v8

    .line 1515
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->toASCIIHexDigit(I)I

    move-result v8

    .line 1516
    .local v8, "digit":I
    if-gez v8, :cond_7

    .line 1520
    add-int/lit8 v10, v9, 0x1

    sub-int v10, v11, v10

    .line 1521
    .end local v11    # "src":I
    .local v10, "src":I
    const/16 v6, 0x5c

    .line 1522
    move v8, v10

    goto :goto_3

    .line 1524
    .end local v10    # "src":I
    .restart local v11    # "src":I
    :cond_7
    shl-int/lit8 v10, v6, 0x4

    or-int v6, v10, v8

    .line 1513
    .end local v8    # "digit":I
    add-int/lit8 v9, v9, 0x1

    move v8, v11

    goto :goto_2

    .line 1526
    .end local v11    # "src":I
    .local v8, "src":I
    :cond_8
    :goto_3
    int-to-char v10, v6

    .line 1527
    .local v10, "thisCh":C
    move v0, v8

    move v6, v10

    goto/16 :goto_8

    .line 1495
    .end local v6    # "n":I
    .end local v9    # "i":I
    .end local v10    # "thisCh":C
    :sswitch_4
    const/16 v6, 0x9

    .line 1496
    .local v6, "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1575
    .end local v6    # "thisCh":C
    :sswitch_5
    if-eqz v3, :cond_9

    .line 1576
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1577
    const/4 v3, 0x0

    .line 1579
    :cond_9
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_4
    if-ltz v6, :cond_b

    .line 1580
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v7

    if-eqz v7, :cond_a

    int-to-char v7, v6

    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1579
    :cond_a
    add-int/lit8 v6, v6, -0x1

    goto :goto_4

    :cond_b
    move v0, v8

    goto/16 :goto_0

    .line 1492
    .end local v6    # "i":I
    :sswitch_6
    const/16 v6, 0xd

    .line 1493
    .local v6, "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1489
    .end local v6    # "thisCh":C
    :sswitch_7
    const/16 v6, 0xa

    .line 1490
    .restart local v6    # "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1486
    .end local v6    # "thisCh":C
    :sswitch_8
    const/16 v6, 0xc

    .line 1487
    .restart local v6    # "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1559
    .end local v6    # "thisCh":C
    :sswitch_9
    if-eqz v3, :cond_c

    .line 1560
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1561
    const/4 v3, 0x0

    .line 1563
    :cond_c
    const/16 v7, 0x39

    invoke-static {p1, v6, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1564
    move v0, v8

    goto/16 :goto_0

    .line 1501
    :sswitch_a
    if-ge v8, v1, :cond_d

    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v6, v6, v8

    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isControlLetter(C)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 1502
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v9, v8, 0x1

    .end local v8    # "src":I
    .local v9, "src":I
    aget-char v6, v6, v8

    and-int/lit8 v6, v6, 0x1f

    int-to-char v6, v6

    move v0, v9

    .restart local v6    # "thisCh":C
    goto/16 :goto_8

    .line 1504
    .end local v6    # "thisCh":C
    .end local v9    # "src":I
    .restart local v8    # "src":I
    :cond_d
    add-int/lit8 v8, v8, -0x1

    .line 1505
    const/16 v6, 0x5c

    .line 1507
    .restart local v6    # "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1483
    .end local v6    # "thisCh":C
    :sswitch_b
    const/16 v6, 0x8

    .line 1484
    .restart local v6    # "thisCh":C
    move v0, v8

    goto/16 :goto_8

    .line 1599
    .end local v6    # "thisCh":C
    :sswitch_c
    if-eqz v3, :cond_e

    .line 1600
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1601
    const/4 v3, 0x0

    .line 1603
    :cond_e
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_5
    if-ltz v6, :cond_10

    .line 1604
    int-to-char v7, v6

    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v7

    if-nez v7, :cond_f

    int-to-char v7, v6

    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1603
    :cond_f
    add-int/lit8 v6, v6, -0x1

    goto :goto_5

    :cond_10
    move v0, v8

    goto/16 :goto_0

    .line 1583
    .end local v6    # "i":I
    :sswitch_d
    if-eqz v3, :cond_11

    .line 1584
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1585
    const/4 v3, 0x0

    .line 1587
    :cond_11
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .restart local v6    # "i":I
    :goto_6
    if-ltz v6, :cond_13

    .line 1588
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v7

    if-nez v7, :cond_12

    int-to-char v7, v6

    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1587
    :cond_12
    add-int/lit8 v6, v6, -0x1

    goto :goto_6

    :cond_13
    move v0, v8

    goto/16 :goto_0

    .line 1566
    .end local v6    # "i":I
    :sswitch_e
    if-eqz v3, :cond_14

    .line 1567
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1568
    const/4 v3, 0x0

    .line 1570
    :cond_14
    const/4 v6, 0x0

    const/16 v7, 0x2f

    invoke-static {p1, v6, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1571
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    int-to-char v6, v6

    const/16 v7, 0x3a

    invoke-static {p1, v7, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1573
    move v0, v8

    goto/16 :goto_0

    .line 1542
    :sswitch_f
    add-int/lit8 v9, v0, -0x30

    .line 1543
    .local v9, "n":I
    iget-object v10, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v10, v10, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v0, v10, v8

    .line 1544
    if-gt v6, v0, :cond_16

    const/16 v10, 0x37

    if-gt v0, v10, :cond_16

    .line 1545
    add-int/lit8 v8, v8, 0x1

    .line 1546
    mul-int/lit8 v11, v9, 0x8

    add-int/lit8 v12, v0, -0x30

    add-int v9, v11, v12

    .line 1547
    iget-object v11, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v11, v11, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v0, v11, v8

    .line 1548
    if-gt v6, v0, :cond_16

    if-gt v0, v10, :cond_16

    .line 1549
    add-int/lit8 v8, v8, 0x1

    .line 1550
    mul-int/lit8 v6, v9, 0x8

    add-int/lit8 v10, v0, -0x30

    add-int/2addr v6, v10

    .line 1551
    .restart local v6    # "i":I
    const/16 v10, 0xff

    if-gt v6, v10, :cond_15

    move v9, v6

    goto :goto_7

    .line 1552
    :cond_15
    add-int/lit8 v8, v8, -0x1

    .line 1555
    .end local v6    # "i":I
    :cond_16
    :goto_7
    int-to-char v6, v9

    .line 1556
    .local v6, "thisCh":C
    move v0, v8

    .line 1616
    .end local v8    # "src":I
    .end local v9    # "n":I
    .local v0, "src":I
    :goto_8
    if-eqz v3, :cond_1d

    .line 1617
    iget-object v7, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v7, v7, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_1b

    .line 1618
    if-gt v2, v6, :cond_1a

    .line 1619
    move v7, v2

    .local v7, "c":C
    :goto_9
    if-gt v7, v6, :cond_1c

    .line 1620
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1621
    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v8

    .line 1622
    .local v8, "uch":C
    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->downcase(C)C

    move-result v9

    .line 1623
    .local v9, "dch":C
    if-eq v7, v8, :cond_17

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1624
    :cond_17
    if-eq v7, v9, :cond_18

    invoke-static {p1, v9}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1625
    :cond_18
    add-int/lit8 v10, v7, 0x1

    int-to-char v7, v10

    if-nez v7, :cond_19

    goto :goto_a

    .line 1626
    .end local v8    # "uch":C
    .end local v9    # "dch":C
    :cond_19
    goto :goto_9

    .line 1618
    .end local v7    # "c":C
    :cond_1a
    new-instance v7, Ljava/lang/AssertionError;

    invoke-direct {v7}, Ljava/lang/AssertionError;-><init>()V

    throw v7

    .line 1628
    :cond_1b
    invoke-static {p1, v2, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1630
    :cond_1c
    :goto_a
    const/4 v3, 0x0

    goto/16 :goto_0

    .line 1632
    :cond_1d
    iget-object v8, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v8, v8, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v8, v8, 0x2

    if-eqz v8, :cond_1e

    .line 1633
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v8

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1634
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->downcase(C)C

    move-result v8

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    goto :goto_b

    .line 1636
    :cond_1e
    invoke-static {p1, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1638
    :goto_b
    add-int/lit8 v8, v1, -0x1

    if-ge v0, v8, :cond_3

    .line 1639
    iget-object v8, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v8, v8, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v8, v8, v0

    if-ne v8, v7, :cond_3

    .line 1640
    add-int/lit8 v0, v0, 0x1

    .line 1641
    const/4 v3, 0x1

    .line 1642
    move v2, v6

    goto/16 :goto_0

    .line 1647
    .end local v5    # "nDigits":I
    .end local v6    # "thisCh":C
    :cond_1f
    return-void

    .line 1472
    :cond_20
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    :pswitch_data_0
    .packed-switch 0x5c
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x30 -> :sswitch_f
        0x31 -> :sswitch_f
        0x32 -> :sswitch_f
        0x33 -> :sswitch_f
        0x34 -> :sswitch_f
        0x35 -> :sswitch_f
        0x36 -> :sswitch_f
        0x37 -> :sswitch_f
        0x44 -> :sswitch_e
        0x53 -> :sswitch_d
        0x57 -> :sswitch_c
        0x62 -> :sswitch_b
        0x63 -> :sswitch_a
        0x64 -> :sswitch_9
        0x66 -> :sswitch_8
        0x6e -> :sswitch_7
        0x72 -> :sswitch_6
        0x73 -> :sswitch_5
        0x74 -> :sswitch_4
        0x75 -> :sswitch_2
        0x76 -> :sswitch_1
        0x77 -> :sswitch_0
        0x78 -> :sswitch_3
    .end sparse-switch
.end method

.method private static pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V
    .locals 9
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "op"    # B
    .param p2, "pc"    # I

    .line 1320
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1321
    .local v0, "state":Lorg/mozilla/javascript/regexp/REProgState;
    new-instance v8, Lorg/mozilla/javascript/regexp/REBackTrackData;

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v6, v0, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v7, v0, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move v4, p2

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/javascript/regexp/REBackTrackData;-><init>(Lorg/mozilla/javascript/regexp/REGlobalData;IIIII)V

    iput-object v8, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 1324
    return-void
.end method

.method private static pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BIIII)V
    .locals 8
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "op"    # B
    .param p2, "pc"    # I
    .param p3, "cp"    # I
    .param p4, "continuationOp"    # I
    .param p5, "continuationPc"    # I

    .line 1328
    new-instance v7, Lorg/mozilla/javascript/regexp/REBackTrackData;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/REBackTrackData;-><init>(Lorg/mozilla/javascript/regexp/REGlobalData;IIIII)V

    iput-object v7, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 1330
    return-void
.end method

.method private static pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V
    .locals 9
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "min"    # I
    .param p2, "max"    # I
    .param p3, "cp"    # I
    .param p4, "backTrackLastToSave"    # Lorg/mozilla/javascript/regexp/REBackTrackData;
    .param p5, "continuationOp"    # I
    .param p6, "continuationPc"    # I

    .line 1302
    new-instance v8, Lorg/mozilla/javascript/regexp/REProgState;

    iget-object v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    move-object v0, v8

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/javascript/regexp/REProgState;-><init>(Lorg/mozilla/javascript/regexp/REProgState;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    iput-object v8, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1311
    return-void
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 2781
    const-class v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    invoke-static {p0, v0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    return-object v0
.end method

.method private static reopIsSimple(I)Z
    .locals 2
    .param p0, "op"    # I

    .line 1666
    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/16 v1, 0x17

    if-gt p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static reportError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "messageId"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;

    .line 2527
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2528
    .local v0, "msg":Ljava/lang/String;
    const-string v1, "SyntaxError"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static reportWarning(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;

    .line 2520
    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2521
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2522
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportWarning(Ljava/lang/String;)V

    .line 2524
    .end local v0    # "msg":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method private static resolveForwardJump([BII)V
    .locals 1
    .param p0, "array"    # [B
    .param p1, "from"    # I
    .param p2, "pc"    # I

    .line 1145
    if-gt p1, p2, :cond_0

    .line 1146
    sub-int v0, p2, p1

    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    .line 1147
    return-void

    .line 1145
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private setLastIndex(Ljava/lang/Object;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/Object;

    .line 2652
    iget v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 2655
    iput-object p1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 2656
    return-void

    .line 2653
    :cond_0
    const-string v0, "lastIndex"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.modify.readonly"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I
    .locals 7
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "op"    # I
    .param p3, "program"    # [B
    .param p4, "pc"    # I
    .param p5, "end"    # I
    .param p6, "updatecp"    # Z

    .line 1683
    const/4 v0, 0x0

    .line 1687
    .local v0, "result":Z
    iget v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1689
    .local v1, "startcp":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch p2, :pswitch_data_0

    .line 1850
    :pswitch_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1836
    :pswitch_1
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1837
    .local v2, "index":I
    add-int/lit8 p4, p4, 0x2

    .line 1838
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_10

    .line 1839
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v4, v4, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    aget-object v4, v4, v2

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1840
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1839
    invoke-static {p0, v4, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->classMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;C)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1841
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1842
    const/4 v0, 0x1

    .line 1843
    goto/16 :goto_5

    .line 1821
    .end local v2    # "index":I
    :pswitch_2
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    int-to-char v2, v2

    .line 1822
    .local v2, "matchCh":C
    add-int/lit8 p4, p4, 0x2

    .line 1823
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_10

    .line 1824
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1825
    .local v4, "c":C
    if-eq v2, v4, :cond_0

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v5

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    if-ne v5, v6, :cond_1

    .line 1826
    :cond_0
    const/4 v0, 0x1

    .line 1827
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v5, v3

    iput v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1829
    .end local v4    # "c":C
    :cond_1
    goto/16 :goto_5

    .line 1811
    .end local v2    # "matchCh":C
    :pswitch_3
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    int-to-char v2, v2

    .line 1812
    .restart local v2    # "matchCh":C
    add-int/lit8 p4, p4, 0x2

    .line 1813
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_10

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_10

    .line 1814
    const/4 v0, 0x1

    .line 1815
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1799
    .end local v2    # "matchCh":C
    :pswitch_4
    add-int/lit8 v2, p4, 0x1

    .end local p4    # "pc":I
    .local v2, "pc":I
    aget-byte p4, p3, p4

    and-int/lit16 p4, p4, 0xff

    int-to-char p4, p4

    .line 1800
    .local p4, "matchCh":C
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_4

    .line 1801
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1802
    .restart local v4    # "c":C
    if-eq p4, v4, :cond_2

    invoke-static {p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v5

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    if-ne v5, v6, :cond_3

    .line 1803
    :cond_2
    const/4 v0, 0x1

    .line 1804
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v5, v3

    iput v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1806
    .end local v4    # "c":C
    :cond_3
    move p4, v2

    goto/16 :goto_5

    .line 1800
    :cond_4
    move p4, v2

    goto/16 :goto_5

    .line 1790
    .end local v2    # "pc":I
    .local p4, "pc":I
    :pswitch_5
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1791
    .local v2, "offset":I
    add-int/lit8 p4, p4, 0x2

    .line 1792
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v3

    .line 1793
    .local v3, "length":I
    add-int/lit8 p4, p4, 0x2

    .line 1794
    invoke-static {p0, v2, v3, p1, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->flatNIMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z

    move-result v0

    .line 1796
    goto/16 :goto_5

    .line 1781
    .end local v2    # "offset":I
    .end local v3    # "length":I
    :pswitch_6
    add-int/lit8 v2, p4, 0x1

    .end local p4    # "pc":I
    .local v2, "pc":I
    aget-byte p4, p3, p4

    and-int/lit16 p4, p4, 0xff

    int-to-char p4, p4

    .line 1782
    .local p4, "matchCh":C
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_5

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, p4, :cond_5

    .line 1783
    const/4 v0, 0x1

    .line 1784
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    move p4, v2

    goto/16 :goto_5

    .line 1852
    .end local p4    # "matchCh":C
    :cond_5
    move p4, v2

    goto/16 :goto_5

    .line 1772
    .end local v2    # "pc":I
    .local p4, "pc":I
    :pswitch_7
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1773
    .local v2, "offset":I
    add-int/lit8 p4, p4, 0x2

    .line 1774
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v3

    .line 1775
    .restart local v3    # "length":I
    add-int/lit8 p4, p4, 0x2

    .line 1776
    invoke-static {p0, v2, v3, p1, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->flatNMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z

    move-result v0

    .line 1778
    goto/16 :goto_5

    .line 1765
    .end local v2    # "offset":I
    .end local v3    # "length":I
    :pswitch_8
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1766
    .local v2, "parenIndex":I
    add-int/lit8 p4, p4, 0x2

    .line 1767
    invoke-static {p0, v2, p1, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->backrefMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;ILjava/lang/String;I)Z

    move-result v0

    .line 1769
    goto/16 :goto_5

    .line 1758
    .end local v2    # "parenIndex":I
    :pswitch_9
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1759
    const/4 v0, 0x1

    .line 1760
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1752
    :pswitch_a
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1753
    const/4 v0, 0x1

    .line 1754
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1746
    :pswitch_b
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1747
    const/4 v0, 0x1

    .line 1748
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1740
    :pswitch_c
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1741
    const/4 v0, 0x1

    .line 1742
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1734
    :pswitch_d
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1735
    const/4 v0, 0x1

    .line 1736
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1728
    :pswitch_e
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1729
    const/4 v0, 0x1

    .line 1730
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1720
    :pswitch_f
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget-object v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_6

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1722
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isLineTerm(C)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1723
    :cond_6
    const/4 v0, 0x1

    .line 1724
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1715
    :pswitch_10
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eqz v4, :cond_8

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v4, v3

    .line 1716
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_0

    :cond_7
    move v4, v2

    goto :goto_1

    :cond_8
    :goto_0
    move v4, v3

    :goto_1
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-ge v5, p5, :cond_9

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1717
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v5

    if-eqz v5, :cond_9

    move v2, v3

    goto :goto_2

    :cond_9
    nop

    :goto_2
    xor-int v0, v4, v2

    .line 1718
    goto :goto_5

    .line 1710
    :pswitch_11
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eqz v4, :cond_b

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v4, v3

    .line 1711
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_3

    :cond_a
    move v4, v2

    goto :goto_4

    :cond_b
    :goto_3
    move v4, v3

    :goto_4
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-ge v5, p5, :cond_c

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1712
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v5

    if-nez v5, :cond_d

    :cond_c
    move v2, v3

    :cond_d
    xor-int v0, v4, v2

    .line 1713
    goto :goto_5

    .line 1702
    :pswitch_12
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_e

    .line 1703
    iget-boolean v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    if-eqz v2, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isLineTerm(C)Z

    move-result v2

    if-nez v2, :cond_e

    .line 1704
    goto :goto_5

    .line 1707
    :cond_e
    const/4 v0, 0x1

    .line 1708
    goto :goto_5

    .line 1694
    :pswitch_13
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eqz v2, :cond_f

    .line 1695
    iget-boolean v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    if-eqz v2, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isLineTerm(C)Z

    move-result v2

    if-nez v2, :cond_f

    .line 1696
    goto :goto_5

    .line 1699
    :cond_f
    const/4 v0, 0x1

    .line 1700
    goto :goto_5

    .line 1691
    :pswitch_14
    const/4 v0, 0x1

    .line 1692
    nop

    .line 1852
    :cond_10
    :goto_5
    if-eqz v0, :cond_12

    .line 1853
    if-nez p6, :cond_11

    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1854
    :cond_11
    return p4

    .line 1856
    :cond_12
    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1857
    const/4 v2, -0x1

    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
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
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private static toASCIIHexDigit(I)I
    .locals 2
    .param p0, "c"    # I

    .line 433
    const/16 v0, 0x30

    const/4 v1, -0x1

    if-ge p0, v0, :cond_0

    return v1

    .line 434
    :cond_0
    const/16 v0, 0x39

    if-gt p0, v0, :cond_1

    .line 435
    add-int/lit8 v0, p0, -0x30

    return v0

    .line 437
    :cond_1
    or-int/lit8 p0, p0, 0x20

    .line 438
    const/16 v0, 0x61

    if-gt v0, p0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    .line 439
    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 441
    :cond_2
    return v1
.end method

.method private static upcase(C)C
    .locals 2
    .param p0, "ch"    # C

    .line 408
    const/16 v0, 0x80

    if-ge p0, v0, :cond_1

    .line 409
    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_0

    .line 410
    add-int/lit8 v0, p0, -0x20

    int-to-char v0, v0

    return v0

    .line 412
    :cond_0
    return p0

    .line 414
    :cond_1
    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    .line 415
    .local v1, "cu":C
    if-ge v1, v0, :cond_2

    move v0, p0

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0
.end method


# virtual methods
.method compile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 165
    array-length v0, p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_2

    aget-object v0, p3, v2

    instance-of v0, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v0, :cond_2

    .line 166
    array-length v0, p3

    if-le v0, v1, :cond_1

    aget-object v0, p3, v1

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    const-string v0, "msg.bad.regexp.compile"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 170
    :cond_1
    :goto_0
    aget-object v0, p3, v2

    check-cast v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    .line 171
    .local v0, "thatObj":Lorg/mozilla/javascript/regexp/NativeRegExp;
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iput-object v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 172
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 173
    return-object p0

    .line 175
    .end local v0    # "thatObj":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :cond_2
    array-length v0, p3

    if-eqz v0, :cond_4

    aget-object v0, p3, v2

    instance-of v0, v0, Lorg/mozilla/javascript/Undefined;

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    aget-object v0, p3, v2

    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->escapeRegExp(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    :goto_1
    const-string v0, ""

    .line 176
    .local v0, "s":Ljava/lang/String;
    :goto_2
    array-length v3, p3

    if-le v3, v1, :cond_5

    aget-object v3, p3, v1

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v3, v4, :cond_5

    aget-object v1, p3, v1

    .line 178
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    .line 180
    .local v1, "global":Ljava/lang/String;
    :goto_3
    invoke-static {p1, v0, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 181
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 182
    return-object p0
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 2733
    sget-object v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2734
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 2736
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 2737
    .local v0, "id":I
    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    .line 2777
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2773
    :pswitch_0
    nop

    .line 2774
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    invoke-virtual {v2, p2, p3, p5, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 2775
    .local v1, "scriptable":Lorg/mozilla/javascript/Scriptable;
    if-nez v1, :cond_1

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, "index"

    invoke-interface {v1, v2, v1}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    :goto_0
    return-object v2

    .line 2770
    .end local v1    # "scriptable":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    invoke-virtual {v2, p2, p3, p5, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2767
    :pswitch_2
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, p2, p3, p5, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2762
    :pswitch_3
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p2, p3, p5, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    .line 2763
    .local v1, "x":Ljava/lang/Object;
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_2
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    return-object v2

    .line 2758
    .end local v1    # "x":Ljava/lang/Object;
    :pswitch_4
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    invoke-virtual {v2, p2, p3, p5, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2755
    :pswitch_5
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 2743
    :pswitch_6
    if-eq p4, p3, :cond_5

    instance-of v1, p4, Lorg/mozilla/javascript/NativeObject;

    if-eqz v1, :cond_5

    .line 2744
    const-string v1, "source"

    invoke-interface {p4, v1, p4}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 2745
    .local v1, "sourceObj":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/regexp/NativeRegExp;->NOT_FOUND:Ljava/lang/Object;

    .line 2746
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "undefined"

    if-eqz v2, :cond_3

    move-object v2, v3

    goto :goto_2

    :cond_3
    invoke-static {v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->escapeRegExp(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 2747
    .local v2, "source":Ljava/lang/String;
    :goto_2
    const-string v4, "flags"

    invoke-interface {p4, v4, p4}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v4

    .line 2748
    .local v4, "flagsObj":Ljava/lang/Object;
    sget-object v5, Lorg/mozilla/javascript/regexp/NativeRegExp;->NOT_FOUND:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2750
    .local v3, "flags":Ljava/lang/String;
    :goto_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 2752
    .end local v1    # "sourceObj":Ljava/lang/Object;
    .end local v2    # "source":Ljava/lang/String;
    .end local v3    # "flags":Ljava/lang/String;
    .end local v4    # "flagsObj":Ljava/lang/Object;
    :cond_5
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 2739
    :pswitch_7
    invoke-static {p4, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    invoke-virtual {v1, p2, p3, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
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

.method execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 16
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scopeObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "matchType"    # I

    .line 239
    move-object/from16 v7, p0

    move-object/from16 v8, p3

    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getImpl(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/regexp/RegExpImpl;

    move-result-object v9

    .line 241
    .local v9, "reImpl":Lorg/mozilla/javascript/regexp/RegExpImpl;
    array-length v0, v8

    const/4 v10, 0x0

    if-nez v0, :cond_1

    .line 242
    iget-object v0, v9, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    .line 243
    .local v0, "str":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 244
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    goto :goto_0

    .line 243
    :cond_0
    move-object v11, v0

    goto :goto_0

    .line 247
    .end local v0    # "str":Ljava/lang/String;
    :cond_1
    aget-object v0, v8, v10

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    .line 250
    .local v11, "str":Ljava/lang/String;
    :goto_0
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_3

    iget-object v0, v7, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v10

    :cond_3
    :goto_1
    move v12, v1

    .line 251
    .local v12, "globalOrSticky":Z
    const-wide/16 v0, 0x0

    .line 252
    .local v0, "d":D
    if-eqz v12, :cond_6

    .line 253
    iget-object v2, v7, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v0

    .line 255
    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-ltz v2, :cond_5

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v2

    int-to-double v2, v2

    cmpg-double v2, v2, v0

    if-gez v2, :cond_4

    goto :goto_2

    :cond_4
    move-wide v13, v0

    goto :goto_3

    .line 256
    :cond_5
    :goto_2
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    invoke-direct {v7, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 257
    const/4 v2, 0x0

    return-object v2

    .line 252
    :cond_6
    move-wide v13, v0

    .line 261
    .end local v0    # "d":D
    .local v13, "d":D
    :goto_3
    double-to-int v0, v13

    filled-new-array {v0}, [I

    move-result-object v0

    move-object v15, v0

    .line 262
    .local v15, "indexp":[I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v9

    move-object v4, v11

    move-object v5, v15

    move/from16 v6, p4

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v0

    .line 263
    .local v0, "rval":Ljava/lang/Object;
    if-eqz v12, :cond_9

    .line 264
    if-eqz v0, :cond_8

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_7

    goto :goto_4

    .line 267
    :cond_7
    aget v1, v15, v10

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    goto :goto_5

    .line 265
    :cond_8
    :goto_4
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    invoke-direct {v7, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 270
    :cond_9
    :goto_5
    return-object v0
.end method

.method executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;
    .locals 18
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "res"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p4, "str"    # Ljava/lang/String;
    .param p5, "indexp"    # [I
    .param p6, "matchType"    # I

    .line 2401
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v9, p4

    move/from16 v10, p6

    new-instance v2, Lorg/mozilla/javascript/regexp/REGlobalData;

    invoke-direct {v2}, Lorg/mozilla/javascript/regexp/REGlobalData;-><init>()V

    move-object v11, v2

    .line 2403
    .local v11, "gData":Lorg/mozilla/javascript/regexp/REGlobalData;
    const/4 v12, 0x0

    aget v2, p5, v12

    .line 2404
    .local v2, "start":I
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v13

    .line 2405
    .local v13, "end":I
    if-le v2, v13, :cond_0

    move v2, v13

    :cond_0
    move v14, v2

    .line 2409
    .end local v2    # "start":I
    .local v14, "start":I
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-boolean v8, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    move-object/from16 v2, p1

    move-object v3, v11

    move-object/from16 v5, p4

    move v6, v14

    move v7, v13

    invoke-static/range {v2 .. v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->matchRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECompiled;Ljava/lang/String;IIZ)Z

    move-result v2

    .line 2410
    .local v2, "matches":Z
    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 2411
    const/4 v4, 0x2

    if-eq v10, v4, :cond_1

    return-object v3

    .line 2412
    :cond_1
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v3

    .line 2414
    :cond_2
    iget v4, v11, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2415
    .local v4, "index":I
    aput v4, p5, v12

    move v5, v4

    .line 2416
    .local v5, "ep":I
    iget v6, v11, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v6, v14

    sub-int v6, v5, v6

    .line 2417
    .local v6, "matchlen":I
    sub-int/2addr v4, v6

    .line 2421
    if-nez v10, :cond_3

    .line 2426
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2427
    .local v7, "result":Ljava/lang/Object;
    const/4 v8, 0x0

    move/from16 v17, v2

    move-object v15, v7

    move-object v3, v8

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    .local v8, "obj":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0

    .line 2435
    .end local v7    # "result":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_3
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    invoke-virtual {v7, v8, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v15

    .line 2436
    .local v15, "result":Ljava/lang/Object;
    move-object v3, v15

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    .line 2438
    .local v3, "obj":Lorg/mozilla/javascript/Scriptable;
    add-int v12, v4, v6

    invoke-virtual {v9, v4, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 2439
    .local v12, "matchstr":Ljava/lang/String;
    move/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "matches":Z
    .local v17, "matches":Z
    invoke-interface {v3, v2, v3, v12}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2442
    .end local v12    # "matchstr":Ljava/lang/String;
    :goto_0
    iget-object v2, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    if-nez v2, :cond_4

    .line 2443
    const/4 v2, 0x0

    iput-object v2, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 2444
    new-instance v2, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v2}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v2, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    goto :goto_4

    .line 2446
    :cond_4
    const/4 v2, 0x0

    .line 2448
    .local v2, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    iget-object v12, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v12, v12, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    new-array v12, v12, [Lorg/mozilla/javascript/regexp/SubString;

    iput-object v12, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 2449
    const/4 v12, 0x0

    .local v12, "num":I
    :goto_1
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v7, v7, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    if-ge v12, v7, :cond_8

    .line 2450
    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensIndex(I)I

    move-result v7

    .line 2451
    .local v7, "cap_index":I
    const/4 v0, -0x1

    if-eq v7, v0, :cond_6

    .line 2452
    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensLength(I)I

    move-result v0

    .line 2453
    .local v0, "cap_length":I
    new-instance v8, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v8, v9, v7, v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    move-object v2, v8

    .line 2454
    iget-object v8, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    aput-object v2, v8, v12

    .line 2455
    if-eqz v10, :cond_5

    add-int/lit8 v8, v12, 0x1

    move/from16 v16, v0

    .end local v0    # "cap_length":I
    .local v16, "cap_length":I
    invoke-virtual {v2}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v8, v3, v0}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_2

    .end local v16    # "cap_length":I
    .restart local v0    # "cap_length":I
    :cond_5
    move/from16 v16, v0

    .line 2456
    .end local v0    # "cap_length":I
    :goto_2
    goto :goto_3

    .line 2457
    :cond_6
    if-eqz v10, :cond_7

    add-int/lit8 v0, v12, 0x1

    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-interface {v3, v0, v3, v8}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2449
    .end local v7    # "cap_index":I
    :cond_7
    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    goto :goto_1

    .line 2460
    :cond_8
    iput-object v2, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    .line 2463
    .end local v2    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    .end local v12    # "num":I
    :goto_4
    if-eqz v10, :cond_9

    .line 2468
    iget v0, v11, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v0, v14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "index"

    invoke-interface {v3, v2, v3, v0}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2469
    const-string v0, "input"

    invoke-interface {v3, v0, v3, v9}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2472
    :cond_9
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    if-nez v0, :cond_a

    .line 2473
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 2474
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 2475
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 2477
    :cond_a
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iput-object v9, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    .line 2478
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iput v4, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2479
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iput v6, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 2481
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iput-object v9, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    .line 2482
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v2, 0x78

    if-ne v0, v2, :cond_b

    .line 2496
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iput v14, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2497
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v2, v11, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    iput v2, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    goto :goto_5

    .line 2504
    :cond_b
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    const/4 v2, 0x0

    iput v2, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2505
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v2, v11, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v2, v14

    iput v2, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 2508
    :goto_5
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    iput-object v9, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    .line 2509
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    iput v5, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2510
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    sub-int v2, v13, v5

    iput v2, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 2512
    return-object v15
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 2549
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "lastIndex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "ignoreCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "flags"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string v0, "sticky"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_4
    const-string v0, "source"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string v0, "multiline"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_6
    const-string v0, "global"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_7
    const-string v0, "dotAll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2575
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 2572
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x8

    .line 2573
    .restart local v0    # "id":I
    goto :goto_2

    .line 2569
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x7

    .line 2570
    .restart local v0    # "id":I
    goto :goto_2

    .line 2566
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x6

    .line 2567
    .restart local v0    # "id":I
    goto :goto_2

    .line 2563
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x5

    .line 2564
    .restart local v0    # "id":I
    goto :goto_2

    .line 2560
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x4

    .line 2561
    .restart local v0    # "id":I
    goto :goto_2

    .line 2557
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x3

    .line 2558
    .restart local v0    # "id":I
    goto :goto_2

    .line 2554
    .end local v0    # "id":I
    :pswitch_6
    const/4 v0, 0x2

    .line 2555
    .restart local v0    # "id":I
    goto :goto_2

    .line 2551
    .end local v0    # "id":I
    :pswitch_7
    const/4 v0, 0x1

    .line 2552
    .restart local v0    # "id":I
    nop

    .line 2579
    :goto_2
    if-nez v0, :cond_1

    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 2582
    :cond_1
    packed-switch v0, :pswitch_data_1

    .line 2596
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 2593
    :pswitch_8
    const/4 v1, 0x7

    .line 2594
    .local v1, "attr":I
    goto :goto_3

    .line 2584
    .end local v1    # "attr":I
    :pswitch_9
    iget v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 2585
    .restart local v1    # "attr":I
    nop

    .line 2598
    :goto_3
    invoke-static {v1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->instanceIdInfo(II)I

    move-result v2

    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4f097468 -> :sswitch_7
        -0x4a16fc5d -> :sswitch_6
        -0x47e5bf53 -> :sswitch_5
        -0x356f97e5 -> :sswitch_4
        -0x352ece17 -> :sswitch_3
        0x5cfee87 -> :sswitch_2
        0x3474b422 -> :sswitch_1
        0x76c7d3dc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 2798
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "compile"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "test"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "exec"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "prefix"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_4
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2818
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 2815
    .end local v0    # "id":I
    :pswitch_0
    const/4 v0, 0x6

    .line 2816
    .restart local v0    # "id":I
    goto :goto_2

    .line 2812
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x5

    .line 2813
    .restart local v0    # "id":I
    goto :goto_2

    .line 2809
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x4

    .line 2810
    .restart local v0    # "id":I
    goto :goto_2

    .line 2806
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x3

    .line 2807
    .restart local v0    # "id":I
    goto :goto_2

    .line 2803
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x2

    .line 2804
    .restart local v0    # "id":I
    goto :goto_2

    .line 2800
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x1

    .line 2801
    .restart local v0    # "id":I
    nop

    .line 2821
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a2ea58a -> :sswitch_5
        -0x69e9ad94 -> :sswitch_4
        -0x3a6b4d6e -> :sswitch_3
        0x2fb891 -> :sswitch_2
        0x364492 -> :sswitch_1
        0x38a75a33 -> :sswitch_0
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

    .line 2786
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->MATCH:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2787
    const/4 v0, 0x7

    return v0

    .line 2789
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->SEARCH:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2790
    const/16 v0, 0x8

    return v0

    .line 2792
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 150
    const-string v0, "RegExp"

    return-object v0
.end method

.method getFlags()I
    .locals 1

    .line 2516
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    return v0
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 2603
    packed-switch p1, :pswitch_data_0

    .line 2621
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2619
    :pswitch_0
    const-string v0, "sticky"

    return-object v0

    .line 2617
    :pswitch_1
    const-string v0, "dotAll"

    return-object v0

    .line 2615
    :pswitch_2
    const-string v0, "multiline"

    return-object v0

    .line 2613
    :pswitch_3
    const-string v0, "ignoreCase"

    return-object v0

    .line 2611
    :pswitch_4
    const-string v0, "global"

    return-object v0

    .line 2609
    :pswitch_5
    const-string v0, "flags"

    return-object v0

    .line 2607
    :pswitch_6
    const-string v0, "source"

    return-object v0

    .line 2605
    :pswitch_7
    const-string v0, "lastIndex"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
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

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I

    .line 2626
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    .line 2648
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 2646
    :pswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2644
    :pswitch_1
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_1

    move v0, v1

    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2642
    :pswitch_2
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_2

    move v0, v1

    :cond_2
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2640
    :pswitch_3
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_3

    move v0, v1

    :cond_3
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2638
    :pswitch_4
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_4

    move v0, v1

    :cond_4
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2633
    :pswitch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2634
    .local v0, "buf":Ljava/lang/StringBuilder;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->appendFlags(Ljava/lang/StringBuilder;)V

    .line 2635
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 2630
    .end local v0    # "buf":Ljava/lang/StringBuilder;
    :pswitch_6
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v1, v1, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0

    .line 2628
    :pswitch_7
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method protected getMaxInstanceId()I
    .locals 1

    .line 2543
    const/16 v0, 0x8

    return v0
.end method

.method public getTypeOf()Ljava/lang/String;
    .locals 1

    .line 161
    const-string v0, "object"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 7
    .param p1, "id"    # I

    .line 2688
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 2689
    sget-object v2, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->MATCH:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.match]"

    const/4 v6, 0x1

    move-object v1, p0

    move v3, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2690
    return-void

    .line 2692
    :cond_0
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    .line 2693
    sget-object v2, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->SEARCH:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.search]"

    const/4 v6, 0x1

    move-object v1, p0

    move v3, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2694
    return-void

    .line 2699
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 2725
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2721
    :pswitch_0
    const/4 v0, 0x1

    .line 2722
    .local v0, "arity":I
    const-string v1, "prefix"

    .line 2723
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 2717
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x1

    .line 2718
    .restart local v0    # "arity":I
    const-string v1, "test"

    .line 2719
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2713
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x1

    .line 2714
    .restart local v0    # "arity":I
    const-string v1, "exec"

    .line 2715
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2709
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x0

    .line 2710
    .restart local v0    # "arity":I
    const-string v1, "toSource"

    .line 2711
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2705
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x0

    .line 2706
    .restart local v0    # "arity":I
    const-string v1, "toString"

    .line 2707
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2701
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x2

    .line 2702
    .restart local v0    # "arity":I
    const-string v1, "compile"

    .line 2703
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 2727
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2728
    return-void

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

.method protected setInstanceIdAttributes(II)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "attr"    # I

    .line 2678
    packed-switch p1, :pswitch_data_0

    .line 2683
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdAttributes(II)V

    .line 2684
    return-void

    .line 2680
    :pswitch_0
    iput p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 2681
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method protected setInstanceIdValue(ILjava/lang/Object;)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 2660
    packed-switch p1, :pswitch_data_0

    .line 2673
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdValue(ILjava/lang/Object;)V

    .line 2674
    return-void

    .line 2671
    :pswitch_0
    return-void

    .line 2662
    :pswitch_1
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 2663
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 188
    .local v0, "buf":Ljava/lang/StringBuilder;
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 189
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    array-length v2, v2

    if-eqz v2, :cond_0

    .line 190
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 193
    :cond_0
    const-string v2, "(?:)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 196
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->appendFlags(Ljava/lang/StringBuilder;)V

    .line 197
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
