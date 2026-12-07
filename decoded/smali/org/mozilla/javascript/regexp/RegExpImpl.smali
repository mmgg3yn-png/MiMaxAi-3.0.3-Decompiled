.class public Lorg/mozilla/javascript/regexp/RegExpImpl;
.super Ljava/lang/Object;
.source "RegExpImpl.java"

# interfaces
.implements Lorg/mozilla/javascript/RegExpProxy;


# instance fields
.field protected input:Ljava/lang/String;

.field protected lastMatch:Lorg/mozilla/javascript/regexp/SubString;

.field protected lastParen:Lorg/mozilla/javascript/regexp/SubString;

.field protected leftContext:Lorg/mozilla/javascript/regexp/SubString;

.field protected multiline:Z

.field protected parens:[Lorg/mozilla/javascript/regexp/SubString;

.field protected rightContext:Lorg/mozilla/javascript/regexp/SubString;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "optarg"    # I
    .param p4, "forceFlat"    # Z

    .line 172
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 173
    .local v0, "topScope":Lorg/mozilla/javascript/Scriptable;
    array-length v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    aget-object v1, p2, v2

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v1, v3, :cond_0

    goto :goto_1

    .line 178
    :cond_0
    aget-object v1, p2, v2

    instance-of v1, v1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v1, :cond_1

    .line 179
    aget-object v1, p2, v2

    check-cast v1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    .local v1, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    goto :goto_2

    .line 181
    .end local v1    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :cond_1
    aget-object v1, p2, v2

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 183
    .local v1, "src":Ljava/lang/String;
    array-length v3, p2

    if-ge p3, v3, :cond_2

    .line 184
    aput-object v1, p2, v2

    .line 185
    aget-object v2, p2, p3

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .local v2, "opt":Ljava/lang/String;
    goto :goto_0

    .line 187
    .end local v2    # "opt":Ljava/lang/String;
    :cond_2
    const/4 v2, 0x0

    .line 189
    .restart local v2    # "opt":Ljava/lang/String;
    :goto_0
    invoke-static {p0, v1, v2, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v3

    .line 190
    .local v3, "compiled":Lorg/mozilla/javascript/regexp/RECompiled;
    nop

    .line 192
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    .line 191
    invoke-static {v4, v0, v3}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersionScopeCompiled(ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v4

    move-object v1, v4

    .local v4, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    goto :goto_2

    .line 174
    .end local v1    # "src":Ljava/lang/String;
    .end local v2    # "opt":Ljava/lang/String;
    .end local v3    # "compiled":Lorg/mozilla/javascript/regexp/RECompiled;
    .end local v4    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :cond_3
    :goto_1
    const-string v1, ""

    invoke-static {p0, v1, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v1

    .line 175
    .local v1, "compiled":Lorg/mozilla/javascript/regexp/RECompiled;
    nop

    .line 177
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    .line 176
    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersionScopeCompiled(ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    .line 178
    .local v1, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    nop

    .line 194
    :goto_2
    return-object v1
.end method

.method private static do_replace(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;)V
    .locals 10
    .param p0, "rdata"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "regExpImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;

    .line 510
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    .line 511
    .local v0, "charBuf":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 512
    .local v1, "cp":I
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    .line 513
    .local v2, "da":Ljava/lang/String;
    iget v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    .line 514
    .local v3, "dp":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 515
    const/4 v4, 0x1

    new-array v4, v4, [I

    .line 517
    .local v4, "skip":[I
    :cond_0
    sub-int v5, v3, v1

    .line 518
    .local v5, "len":I
    invoke-virtual {v0, v2, v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 519
    move v1, v3

    .line 520
    invoke-static {p1, p2, v2, v3, v4}, Lorg/mozilla/javascript/regexp/RegExpImpl;->interpretDollar(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;I[I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v6

    .line 521
    .local v6, "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v6, :cond_2

    .line 522
    iget v5, v6, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 523
    if-lez v5, :cond_1

    .line 524
    iget-object v7, v6, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    iget v8, v6, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v9, v6, Lorg/mozilla/javascript/regexp/SubString;->index:I

    add-int/2addr v9, v5

    invoke-virtual {v0, v7, v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 526
    :cond_1
    const/4 v7, 0x0

    aget v8, v4, v7

    add-int/2addr v1, v8

    .line 527
    aget v7, v4, v7

    add-int/2addr v3, v7

    goto :goto_0

    .line 529
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 531
    :goto_0
    const/16 v7, 0x24

    invoke-virtual {v2, v7, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 532
    .end local v5    # "len":I
    .end local v6    # "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-gez v3, :cond_0

    .line 534
    .end local v4    # "skip":[I
    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    .line 535
    .local v4, "daL":I
    if-le v4, v1, :cond_4

    .line 536
    invoke-virtual {v0, v2, v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 538
    :cond_4
    return-void
.end method

.method private static find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/javascript/RegExpProxy;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I
    .locals 15
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "target"    # Ljava/lang/String;
    .param p3, "separator"    # Ljava/lang/String;
    .param p4, "version"    # I
    .param p5, "reProxy"    # Lorg/mozilla/javascript/RegExpProxy;
    .param p6, "re"    # Lorg/mozilla/javascript/Scriptable;
    .param p7, "ip"    # [I
    .param p8, "matchlen"    # [I
    .param p9, "matched"    # [Z
    .param p10, "parensp"    # [[Ljava/lang/String;

    .line 659
    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move/from16 v12, p4

    const/4 v0, 0x0

    aget v13, p7, v0

    .line 660
    .local v13, "i":I
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v14

    .line 667
    .local v14, "length":I
    const/4 v1, -0x1

    const/4 v2, 0x1

    const/16 v3, 0x78

    if-ne v12, v3, :cond_5

    if-nez p6, :cond_5

    .line 669
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v2, :cond_5

    .line 670
    invoke-virtual {v11, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_5

    .line 672
    if-nez v13, :cond_1

    .line 673
    :goto_0
    if-ge v13, v14, :cond_0

    invoke-virtual {v10, v13}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 674
    :cond_0
    aput v13, p7, v0

    .line 678
    :cond_1
    if-ne v13, v14, :cond_2

    return v1

    .line 681
    :cond_2
    :goto_1
    if-ge v13, v14, :cond_3

    invoke-virtual {v10, v13}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-nez v1, :cond_3

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 684
    :cond_3
    move v1, v13

    .line 685
    .local v1, "j":I
    :goto_2
    if-ge v1, v14, :cond_4

    invoke-virtual {v10, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 688
    :cond_4
    sub-int v2, v1, v13

    aput v2, p8, v0

    .line 689
    return v13

    .line 702
    .end local v1    # "j":I
    :cond_5
    if-le v13, v14, :cond_6

    return v1

    .line 709
    :cond_6
    if-eqz p6, :cond_7

    .line 710
    move-object/from16 v0, p5

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    invoke-interface/range {v0 .. v9}, Lorg/mozilla/javascript/RegExpProxy;->find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I

    move-result v0

    return v0

    .line 719
    :cond_7
    if-eqz v12, :cond_8

    const/16 v4, 0x82

    if-ge v12, v4, :cond_8

    if-nez v14, :cond_8

    .line 720
    return v1

    .line 732
    :cond_8
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_c

    .line 733
    if-ne v12, v3, :cond_a

    .line 734
    if-ne v13, v14, :cond_9

    .line 735
    aput v2, p8, v0

    .line 736
    return v13

    .line 738
    :cond_9
    add-int/lit8 v0, v13, 0x1

    return v0

    .line 740
    :cond_a
    if-ne v13, v14, :cond_b

    goto :goto_3

    :cond_b
    add-int/lit8 v1, v13, 0x1

    :goto_3
    return v1

    .line 746
    :cond_c
    aget v2, p7, v0

    if-lt v2, v14, :cond_d

    return v14

    .line 748
    :cond_d
    aget v0, p7, v0

    invoke-virtual {v10, v11, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 750
    .end local v13    # "i":I
    .local v0, "i":I
    if-eq v0, v1, :cond_e

    move v1, v0

    goto :goto_4

    :cond_e
    move v1, v14

    :goto_4
    return v1
.end method

.method private static interpretDollar(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;I[I)Lorg/mozilla/javascript/regexp/SubString;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "res"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p2, "da"    # Ljava/lang/String;
    .param p3, "dp"    # I
    .param p4, "skip"    # [I

    .line 434
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x24

    if-eq v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 437
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    .line 438
    .local v0, "version":I
    const/16 v1, 0x8c

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-gt v0, v1, :cond_1

    .line 439
    if-lez p3, :cond_1

    add-int/lit8 v3, p3, -0x1

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_1

    return-object v2

    .line 441
    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    .line 442
    .local v3, "daL":I
    add-int/lit8 v4, p3, 0x1

    if-lt v4, v3, :cond_2

    return-object v2

    .line 444
    :cond_2
    add-int/lit8 v4, p3, 0x1

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 445
    .local v4, "dc":C
    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_b

    .line 447
    if-eqz v0, :cond_5

    if-gt v0, v1, :cond_5

    .line 448
    const/16 v1, 0x30

    if-ne v4, v1, :cond_3

    return-object v2

    .line 450
    :cond_3
    const/4 v1, 0x0

    .line 451
    .local v1, "num":I
    move v2, p3

    .line 452
    .local v2, "cp":I
    :goto_0
    add-int/lit8 v2, v2, 0x1

    if-ge v2, v3, :cond_a

    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move v4, v5

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 453
    mul-int/lit8 v5, v1, 0xa

    add-int/lit8 v7, v4, -0x30

    add-int/2addr v5, v7

    .line 454
    .local v5, "tmp":I
    if-ge v5, v1, :cond_4

    goto :goto_2

    .line 455
    :cond_4
    move v1, v5

    goto :goto_0

    .line 459
    .end local v1    # "num":I
    .end local v2    # "cp":I
    .end local v5    # "tmp":I
    :cond_5
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    if-nez v1, :cond_6

    move v1, v6

    goto :goto_1

    :cond_6
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    array-length v1, v1

    .line 460
    .local v1, "parenCount":I
    :goto_1
    add-int/lit8 v5, v4, -0x30

    .line 461
    .local v5, "num":I
    if-le v5, v1, :cond_7

    return-object v2

    .line 462
    :cond_7
    add-int/lit8 v7, p3, 0x2

    .line 463
    .local v7, "cp":I
    add-int/lit8 v8, p3, 0x2

    if-ge v8, v3, :cond_8

    .line 464
    add-int/lit8 v8, p3, 0x2

    invoke-virtual {p2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 465
    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 466
    mul-int/lit8 v8, v5, 0xa

    add-int/lit8 v9, v4, -0x30

    add-int/2addr v8, v9

    .line 467
    .local v8, "tmp":I
    if-gt v8, v1, :cond_8

    .line 468
    add-int/lit8 v7, v7, 0x1

    .line 469
    move v5, v8

    .line 473
    .end local v8    # "tmp":I
    :cond_8
    if-nez v5, :cond_9

    return-object v2

    :cond_9
    move v1, v5

    move v2, v7

    .line 476
    .end local v5    # "num":I
    .end local v7    # "cp":I
    .local v1, "num":I
    .restart local v2    # "cp":I
    :cond_a
    :goto_2
    add-int/lit8 v1, v1, -0x1

    .line 477
    sub-int v5, v2, p3

    aput v5, p4, v6

    .line 478
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/regexp/RegExpImpl;->getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v5

    return-object v5

    .line 481
    .end local v1    # "num":I
    .end local v2    # "cp":I
    :cond_b
    const/4 v1, 0x2

    aput v1, p4, v6

    .line 482
    sparse-switch v4, :sswitch_data_0

    .line 505
    return-object v2

    .line 490
    :sswitch_0
    const/16 v1, 0x78

    if-ne v0, v1, :cond_c

    .line 498
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iput v6, v1, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 499
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget-object v2, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iget v2, v2, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iput v2, v1, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 501
    :cond_c
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 488
    :sswitch_1
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 503
    :sswitch_2
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 486
    :sswitch_3
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 484
    :sswitch_4
    new-instance v1, Lorg/mozilla/javascript/regexp/SubString;

    const-string v2, "$"

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;)V

    return-object v1

    :sswitch_data_0
    .sparse-switch
        0x24 -> :sswitch_4
        0x26 -> :sswitch_3
        0x27 -> :sswitch_2
        0x2b -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch
.end method

.method private static matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;
    .locals 19
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "reImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p5, "data"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p6, "re"    # Lorg/mozilla/javascript/regexp/NativeRegExp;

    .line 206
    move-object/from16 v7, p4

    move-object/from16 v8, p5

    iget-object v9, v8, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    .line 207
    .local v9, "str":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getFlags()I

    move-result v0

    const/4 v10, 0x1

    and-int/2addr v0, v10

    const/4 v11, 0x0

    if-eqz v0, :cond_0

    move v0, v10

    goto :goto_0

    :cond_0
    move v0, v11

    :goto_0
    iput-boolean v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->global:Z

    .line 208
    filled-new-array {v11}, [I

    move-result-object v0

    move-object v12, v0

    .line 209
    .local v12, "indexp":[I
    const/4 v13, 0x0

    .line 210
    .local v13, "result":Ljava/lang/Object;
    iget v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    .line 211
    const/4 v6, 0x0

    move-object/from16 v0, p6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object v4, v9

    move-object v5, v12

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v0

    .line 212
    .end local v13    # "result":Ljava/lang/Object;
    .local v0, "result":Ljava/lang/Object;
    if-eqz v0, :cond_1

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 213
    iget-object v1, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v1, v1, Lorg/mozilla/javascript/regexp/SubString;->length:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v15, p6

    goto/16 :goto_5

    .line 214
    :cond_1
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v15, p6

    goto/16 :goto_5

    .line 215
    .end local v0    # "result":Ljava/lang/Object;
    .restart local v13    # "result":Ljava/lang/Object;
    :cond_2
    iget-boolean v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->global:Z

    const/4 v14, 0x2

    if-eqz v0, :cond_a

    .line 216
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Double;

    move-object/from16 v15, p6

    iput-object v0, v15, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 217
    const/4 v0, 0x0

    move-object/from16 v16, v13

    move v13, v0

    .local v13, "count":I
    .local v16, "result":Ljava/lang/Object;
    :goto_1
    aget v0, v12, v11

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v0, v1, :cond_9

    .line 218
    const/4 v6, 0x0

    move-object/from16 v0, p6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object v4, v9

    move-object v5, v12

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v6

    .line 219
    .end local v16    # "result":Ljava/lang/Object;
    .local v6, "result":Ljava/lang/Object;
    if-eqz v6, :cond_8

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    .line 220
    :cond_3
    iget v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    if-ne v0, v10, :cond_4

    .line 221
    move-object/from16 v5, p0

    move-object/from16 v4, p1

    invoke-static {v8, v5, v4, v13, v7}, Lorg/mozilla/javascript/regexp/RegExpImpl;->match_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/regexp/RegExpImpl;)V

    goto :goto_2

    .line 223
    :cond_4
    move-object/from16 v5, p0

    move-object/from16 v4, p1

    iget v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    if-eq v0, v14, :cond_5

    iget v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 224
    :cond_5
    iget-object v3, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 225
    .local v3, "lastMatch":Lorg/mozilla/javascript/regexp/SubString;
    iget v2, v8, Lorg/mozilla/javascript/regexp/GlobData;->leftIndex:I

    .line 226
    .local v2, "leftIndex":I
    iget v0, v3, Lorg/mozilla/javascript/regexp/SubString;->index:I

    sub-int v16, v0, v2

    .line 227
    .local v16, "leftlen":I
    iget v0, v3, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v1, v3, Lorg/mozilla/javascript/regexp/SubString;->length:I

    add-int/2addr v0, v1

    iput v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->leftIndex:I

    .line 228
    move-object/from16 v0, p5

    move-object/from16 v1, p0

    move/from16 v17, v2

    .end local v2    # "leftIndex":I
    .local v17, "leftIndex":I
    move-object/from16 v2, p1

    move-object/from16 v18, v3

    .end local v3    # "lastMatch":Lorg/mozilla/javascript/regexp/SubString;
    .local v18, "lastMatch":Lorg/mozilla/javascript/regexp/SubString;
    move-object/from16 v3, p4

    move/from16 v4, v17

    move/from16 v5, v16

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/RegExpImpl;->replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V

    .line 230
    .end local v16    # "leftlen":I
    .end local v17    # "leftIndex":I
    .end local v18    # "lastMatch":Lorg/mozilla/javascript/regexp/SubString;
    :goto_2
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iget v0, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    if-nez v0, :cond_7

    .line 231
    aget v0, v12, v11

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_6

    goto :goto_3

    .line 232
    :cond_6
    aget v0, v12, v11

    add-int/2addr v0, v10

    aput v0, v12, v11

    .line 217
    :cond_7
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v16, v6

    goto :goto_1

    .end local v13    # "count":I
    :cond_8
    :goto_3
    move-object v0, v6

    goto :goto_5

    .end local v6    # "result":Ljava/lang/Object;
    .restart local v13    # "count":I
    .local v16, "result":Ljava/lang/Object;
    :cond_9
    move-object/from16 v0, v16

    goto :goto_5

    .line 236
    .end local v16    # "result":Ljava/lang/Object;
    .local v13, "result":Ljava/lang/Object;
    :cond_a
    move-object/from16 v15, p6

    iget v0, v8, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    if-ne v0, v14, :cond_b

    move v6, v11

    goto :goto_4

    :cond_b
    move v6, v10

    .line 237
    :goto_4
    move-object/from16 v0, p6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object v4, v9

    move-object v5, v12

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v0

    .line 246
    .end local v13    # "result":Ljava/lang/Object;
    .restart local v0    # "result":Ljava/lang/Object;
    :goto_5
    return-object v0
.end method

.method private static match_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/regexp/RegExpImpl;)V
    .locals 4
    .param p0, "mdata"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "count"    # I
    .param p4, "reImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;

    .line 339
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    if-nez v0, :cond_0

    .line 340
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    .line 342
    :cond_0
    iget-object v0, p4, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 343
    .local v0, "matchsub":Lorg/mozilla/javascript/regexp/SubString;
    invoke-virtual {v0}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v1

    .line 344
    .local v1, "matchstr":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    iget-object v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, p3, v3, v1}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 345
    return-void
.end method

.method private static replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V
    .locals 8
    .param p0, "rdata"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "reImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p4, "leftIndex"    # I
    .param p5, "leftlen"    # I

    .line 359
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 362
    iget-object v0, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 363
    .local v0, "parens":[Lorg/mozilla/javascript/regexp/SubString;
    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    array-length v2, v0

    .line 364
    .local v2, "parenCount":I
    :goto_0
    add-int/lit8 v3, v2, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    .line 365
    .local v3, "args":[Ljava/lang/Object;
    iget-object v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    invoke-virtual {v4}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    .line 366
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-ge v1, v2, :cond_2

    .line 367
    aget-object v4, v0, v1

    .line 368
    .local v4, "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v4, :cond_1

    .line 369
    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v4}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    goto :goto_2

    .line 371
    :cond_1
    add-int/lit8 v5, v1, 0x1

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    aput-object v6, v3, v5

    .line 366
    .end local v4    # "sub":Lorg/mozilla/javascript/regexp/SubString;
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 374
    .end local v1    # "i":I
    :cond_2
    add-int/lit8 v1, v2, 0x1

    iget-object v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v4, v4, Lorg/mozilla/javascript/regexp/SubString;->length:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 375
    add-int/lit8 v1, v2, 0x2

    iget-object v4, p0, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    aput-object v4, v3, v1

    .line 380
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v1

    if-eq p3, v1, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 381
    :cond_3
    new-instance v1, Lorg/mozilla/javascript/regexp/RegExpImpl;

    invoke-direct {v1}, Lorg/mozilla/javascript/regexp/RegExpImpl;-><init>()V

    .line 382
    .local v1, "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    iget-boolean v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    iput-boolean v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    .line 383
    iget-object v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    iput-object v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    .line 384
    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setRegExpProxy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/RegExpProxy;)V

    .line 386
    :try_start_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 387
    .local v4, "parent":Lorg/mozilla/javascript/Scriptable;
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    invoke-interface {v5, p1, v4, v4, v3}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 388
    .local v5, "result":Ljava/lang/Object;
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v6

    .line 390
    .end local v5    # "result":Ljava/lang/Object;
    .local v4, "lambdaStr":Ljava/lang/String;
    invoke-static {p1, p3}, Lorg/mozilla/javascript/ScriptRuntime;->setRegExpProxy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/RegExpProxy;)V

    .line 391
    nop

    .line 392
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    .line 393
    .end local v1    # "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    .end local v2    # "parenCount":I
    .end local v3    # "args":[Ljava/lang/Object;
    .local v0, "replen":I
    goto :goto_4

    .line 390
    .end local v4    # "lambdaStr":Ljava/lang/String;
    .local v0, "parens":[Lorg/mozilla/javascript/regexp/SubString;
    .restart local v1    # "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    .restart local v2    # "parenCount":I
    .restart local v3    # "args":[Ljava/lang/Object;
    :catchall_0
    move-exception v4

    invoke-static {p1, p3}, Lorg/mozilla/javascript/ScriptRuntime;->setRegExpProxy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/RegExpProxy;)V

    .line 391
    throw v4

    .line 394
    .end local v0    # "parens":[Lorg/mozilla/javascript/regexp/SubString;
    .end local v1    # "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    .end local v2    # "parenCount":I
    .end local v3    # "args":[Ljava/lang/Object;
    :cond_4
    const/4 v4, 0x0

    .line 395
    .restart local v4    # "lambdaStr":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 396
    .local v0, "replen":I
    iget v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    if-ltz v2, :cond_7

    .line 397
    const/4 v2, 0x1

    new-array v2, v2, [I

    .line 398
    .local v2, "skip":[I
    iget v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    .line 400
    .local v3, "dp":I
    :cond_5
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    invoke-static {p1, p3, v5, v3, v2}, Lorg/mozilla/javascript/regexp/RegExpImpl;->interpretDollar(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;I[I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v5

    .line 401
    .local v5, "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v5, :cond_6

    .line 402
    iget v6, v5, Lorg/mozilla/javascript/regexp/SubString;->length:I

    aget v7, v2, v1

    sub-int/2addr v6, v7

    add-int/2addr v0, v6

    .line 403
    aget v6, v2, v1

    add-int/2addr v3, v6

    goto :goto_3

    .line 405
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 407
    :goto_3
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    const/16 v7, 0x24

    invoke-virtual {v6, v7, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 408
    .end local v5    # "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-gez v3, :cond_5

    .line 412
    .end local v2    # "skip":[I
    .end local v3    # "dp":I
    :cond_7
    :goto_4
    add-int v1, p5, v0

    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v2, v2, Lorg/mozilla/javascript/regexp/SubString;->length:I

    add-int/2addr v1, v2

    .line 413
    .local v1, "growth":I
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    .line 414
    .local v2, "charBuf":Ljava/lang/StringBuilder;
    if-nez v2, :cond_8

    .line 415
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v2, v3

    .line 416
    iput-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    goto :goto_5

    .line 418
    :cond_8
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->ensureCapacity(I)V

    .line 421
    :goto_5
    iget-object v3, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget-object v3, v3, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    add-int v5, p4, p5

    invoke-virtual {v2, v3, p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 422
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_9

    .line 423
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 425
    :cond_9
    invoke-static {p0, p1, p3}, Lorg/mozilla/javascript/regexp/RegExpImpl;->do_replace(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;)V

    .line 427
    :goto_6
    return-void
.end method


# virtual methods
.method public action(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 27
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;
    .param p5, "actionType"    # I

    .line 40
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    move/from16 v11, p5

    new-instance v0, Lorg/mozilla/javascript/regexp/GlobData;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/GlobData;-><init>()V

    move-object v12, v0

    .line 41
    .local v12, "data":Lorg/mozilla/javascript/regexp/GlobData;
    iput v11, v12, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    .line 42
    invoke-static/range {p3 .. p3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    .line 44
    const/16 v0, 0xa0

    const/4 v6, 0x0

    packed-switch v11, :pswitch_data_0

    .line 165
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 59
    :pswitch_0
    const v1, 0x7fffffff

    .line 60
    .local v1, "optarg":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    if-ge v2, v0, :cond_0

    .line 61
    const/4 v1, 0x1

    move v13, v1

    goto :goto_0

    .line 60
    :cond_0
    move v13, v1

    .line 64
    .end local v1    # "optarg":I
    .local v13, "optarg":I
    :goto_0
    invoke-static {v8, v9, v10, v13, v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v14

    .line 65
    .local v14, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p0

    move-object v5, v12

    move-object v6, v14

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 71
    .end local v13    # "optarg":I
    .end local v14    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :pswitch_1
    array-length v1, v10

    const/4 v2, 0x1

    if-lez v1, :cond_1

    aget-object v1, v10, v6

    instance-of v1, v1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v6

    .line 74
    .local v1, "useRE":Z
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v0, :cond_3

    .line 75
    array-length v0, v10

    if-le v0, v4, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v6

    :goto_2
    or-int/2addr v1, v0

    move v13, v1

    goto :goto_3

    .line 74
    :cond_3
    move v13, v1

    .line 78
    .end local v1    # "useRE":Z
    .local v13, "useRE":Z
    :goto_3
    const/4 v0, 0x0

    .line 79
    .local v0, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    const/4 v1, 0x0

    .line 80
    .local v1, "search":Ljava/lang/String;
    const/4 v14, 0x3

    if-eqz v13, :cond_6

    .line 81
    invoke-static {v8, v9, v10, v4, v2}, Lorg/mozilla/javascript/regexp/RegExpImpl;->createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    .line 82
    if-ne v14, v11, :cond_5

    .line 83
    invoke-virtual {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getFlags()I

    move-result v3

    and-int/2addr v3, v2

    if-eqz v3, :cond_4

    goto :goto_4

    .line 84
    :cond_4
    const-string v2, "replaceAll must be called with a global RegExp"

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 92
    :cond_5
    :goto_4
    move-object v15, v0

    move-object v5, v1

    goto :goto_6

    .line 88
    :cond_6
    array-length v3, v10

    if-ge v3, v2, :cond_7

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_5

    :cond_7
    aget-object v3, v10, v6

    .line 89
    .local v3, "arg0":Ljava/lang/Object;
    :goto_5
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v15, v0

    move-object v5, v1

    .line 92
    .end local v0    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .end local v1    # "search":Ljava/lang/String;
    .end local v3    # "arg0":Ljava/lang/Object;
    .local v5, "search":Ljava/lang/String;
    .local v15, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :goto_6
    array-length v0, v10

    if-ge v0, v4, :cond_8

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_7

    :cond_8
    aget-object v0, v10, v2

    :goto_7
    move-object v4, v0

    .line 93
    .local v4, "arg1":Ljava/lang/Object;
    const/4 v0, 0x0

    .line 94
    .local v0, "repstr":Ljava/lang/String;
    const/4 v1, 0x0

    .line 95
    .local v1, "lambda":Lorg/mozilla/javascript/Function;
    instance-of v2, v4, Lorg/mozilla/javascript/Function;

    if-eqz v2, :cond_a

    .line 96
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_9

    instance-of v2, v4, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-nez v2, :cond_a

    .line 98
    :cond_9
    move-object v1, v4

    check-cast v1, Lorg/mozilla/javascript/Function;

    move-object v3, v0

    move-object v2, v1

    goto :goto_8

    .line 100
    :cond_a
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    move-object v2, v1

    .line 103
    .end local v0    # "repstr":Ljava/lang/String;
    .end local v1    # "lambda":Lorg/mozilla/javascript/Function;
    .local v2, "lambda":Lorg/mozilla/javascript/Function;
    .local v3, "repstr":Ljava/lang/String;
    :goto_8
    iput-object v2, v12, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    .line 104
    iput-object v3, v12, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    .line 105
    const/4 v1, -0x1

    if-nez v3, :cond_b

    move v0, v1

    goto :goto_9

    :cond_b
    const/16 v0, 0x24

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :goto_9
    iput v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    .line 106
    const/4 v0, 0x0

    iput-object v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    .line 107
    iput v6, v12, Lorg/mozilla/javascript/regexp/GlobData;->leftIndex:I

    .line 110
    if-eqz v13, :cond_f

    .line 111
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v16, v2

    .end local v2    # "lambda":Lorg/mozilla/javascript/Function;
    .local v16, "lambda":Lorg/mozilla/javascript/Function;
    move-object/from16 v2, p3

    move-object/from16 v17, v3

    .end local v3    # "repstr":Ljava/lang/String;
    .local v17, "repstr":Ljava/lang/String;
    move-object/from16 v3, p4

    move-object/from16 v18, v4

    .end local v4    # "arg1":Ljava/lang/Object;
    .local v18, "arg1":Ljava/lang/Object;
    move-object/from16 v4, p0

    move-object v14, v5

    .end local v5    # "search":Ljava/lang/String;
    .local v14, "search":Ljava/lang/String;
    move-object v5, v12

    move-object v6, v15

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;

    move-result-object v6

    .line 112
    .local v6, "result":Ljava/lang/Object;
    iget-object v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    if-nez v0, :cond_e

    .line 113
    iget-boolean v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->global:Z

    if-nez v0, :cond_d

    if-eqz v6, :cond_d

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_a

    .line 117
    :cond_c
    iget-object v5, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 118
    .local v5, "lc":Lorg/mozilla/javascript/regexp/SubString;
    iget v4, v5, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v3, v5, Lorg/mozilla/javascript/regexp/SubString;->length:I

    move-object v0, v12

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v19, v3

    move-object/from16 v3, p0

    move-object/from16 v20, v5

    .end local v5    # "lc":Lorg/mozilla/javascript/regexp/SubString;
    .local v20, "lc":Lorg/mozilla/javascript/regexp/SubString;
    move/from16 v5, v19

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/RegExpImpl;->replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V

    goto :goto_b

    .line 115
    .end local v20    # "lc":Lorg/mozilla/javascript/regexp/SubString;
    :cond_d
    :goto_a
    iget-object v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    return-object v0

    .line 120
    .end local v6    # "result":Ljava/lang/Object;
    :cond_e
    :goto_b
    move-object/from16 v26, v14

    goto/16 :goto_f

    .line 121
    .end local v14    # "search":Ljava/lang/String;
    .end local v16    # "lambda":Lorg/mozilla/javascript/Function;
    .end local v17    # "repstr":Ljava/lang/String;
    .end local v18    # "arg1":Ljava/lang/Object;
    .restart local v2    # "lambda":Lorg/mozilla/javascript/Function;
    .restart local v3    # "repstr":Ljava/lang/String;
    .restart local v4    # "arg1":Ljava/lang/Object;
    .local v5, "search":Ljava/lang/String;
    :cond_f
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    .end local v2    # "lambda":Lorg/mozilla/javascript/Function;
    .end local v3    # "repstr":Ljava/lang/String;
    .end local v4    # "arg1":Ljava/lang/Object;
    .restart local v16    # "lambda":Lorg/mozilla/javascript/Function;
    .restart local v17    # "repstr":Ljava/lang/String;
    .restart local v18    # "arg1":Ljava/lang/Object;
    iget-object v4, v12, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    .line 122
    .local v4, "str":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    .local v3, "strLen":I
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    .line 123
    .local v2, "searchLen":I
    const/16 v19, -0x1

    .local v19, "index":I
    const/16 v20, 0x0

    move/from16 v14, v19

    move/from16 v6, v20

    .line 125
    .end local v19    # "index":I
    .local v6, "lastIndex":I
    .local v14, "index":I
    :goto_c
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v20

    if-eqz v20, :cond_12

    .line 126
    if-ne v14, v1, :cond_10

    .line 127
    const/4 v14, 0x0

    goto :goto_e

    .line 129
    :cond_10
    if-ge v6, v3, :cond_11

    add-int/lit8 v20, v6, 0x1

    goto :goto_d

    :cond_11
    move/from16 v20, v1

    :goto_d
    move/from16 v14, v20

    goto :goto_e

    .line 132
    :cond_12
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v14

    .line 135
    :goto_e
    if-ne v14, v1, :cond_14

    .line 136
    iget-object v0, v12, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    if-nez v0, :cond_13

    .line 137
    return-object v4

    .line 136
    :cond_13
    move-object/from16 v26, v5

    goto :goto_f

    .line 142
    :cond_14
    iput-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 143
    iput-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    .line 144
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    const/4 v1, 0x0

    invoke-direct {v0, v4, v1, v14}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    iput-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 145
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0, v4, v14, v2}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    iput-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 146
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    add-int v1, v14, v2

    sub-int v22, v3, v14

    move/from16 v23, v3

    .end local v3    # "strLen":I
    .local v23, "strLen":I
    sub-int v3, v22, v2

    invoke-direct {v0, v4, v1, v3}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    iput-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 150
    sub-int v22, v14, v6

    const/16 v20, 0x0

    move-object v0, v12

    const/16 v21, -0x1

    move-object/from16 v1, p1

    move/from16 v24, v2

    .end local v2    # "searchLen":I
    .local v24, "searchLen":I
    move-object/from16 v2, p2

    move-object/from16 v3, p0

    move-object/from16 v25, v4

    .end local v4    # "str":Ljava/lang/String;
    .local v25, "str":Ljava/lang/String;
    move v4, v6

    move-object/from16 v26, v5

    .end local v5    # "search":Ljava/lang/String;
    .local v26, "search":Ljava/lang/String;
    move/from16 v5, v22

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/RegExpImpl;->replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V

    .line 151
    add-int v6, v14, v24

    .line 153
    const/4 v1, 0x3

    if-eq v11, v1, :cond_15

    .line 154
    nop

    .line 159
    .end local v6    # "lastIndex":I
    .end local v14    # "index":I
    .end local v23    # "strLen":I
    .end local v24    # "searchLen":I
    .end local v25    # "str":Ljava/lang/String;
    :goto_f
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 160
    .local v0, "rc":Lorg/mozilla/javascript/regexp/SubString;
    iget-object v1, v12, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    iget-object v2, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    iget v3, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v4, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v5, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    add-int/2addr v4, v5

    invoke-virtual {v1, v2, v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 161
    iget-object v1, v12, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 153
    .end local v0    # "rc":Lorg/mozilla/javascript/regexp/SubString;
    .restart local v6    # "lastIndex":I
    .restart local v14    # "index":I
    .restart local v23    # "strLen":I
    .restart local v24    # "searchLen":I
    .restart local v25    # "str":Ljava/lang/String;
    :cond_15
    move-object/from16 v0, v20

    move/from16 v1, v21

    move/from16 v3, v23

    move/from16 v2, v24

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    goto/16 :goto_c

    .line 47
    .end local v6    # "lastIndex":I
    .end local v13    # "useRE":Z
    .end local v14    # "index":I
    .end local v15    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .end local v16    # "lambda":Lorg/mozilla/javascript/Function;
    .end local v17    # "repstr":Ljava/lang/String;
    .end local v18    # "arg1":Ljava/lang/Object;
    .end local v23    # "strLen":I
    .end local v24    # "searchLen":I
    .end local v25    # "str":Ljava/lang/String;
    .end local v26    # "search":Ljava/lang/String;
    :pswitch_2
    const v1, 0x7fffffff

    .line 48
    .local v1, "optarg":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    if-ge v2, v0, :cond_16

    .line 49
    const/4 v1, 0x1

    move v13, v1

    goto :goto_10

    .line 48
    :cond_16
    move v13, v1

    .line 52
    .end local v1    # "optarg":I
    .local v13, "optarg":I
    :goto_10
    const/4 v0, 0x0

    invoke-static {v8, v9, v10, v13, v0}, Lorg/mozilla/javascript/regexp/RegExpImpl;->createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v14

    .line 53
    .local v14, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p0

    move-object v5, v12

    move-object v6, v14

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    .local v0, "rval":Ljava/lang/Object;
    iget-object v1, v12, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    if-nez v1, :cond_17

    move-object v1, v0

    goto :goto_11

    :cond_17
    iget-object v1, v12, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    :goto_11
    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public compileRegExp(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "flags"    # Ljava/lang/String;

    .line 28
    const/4 v0, 0x0

    invoke-static {p1, p2, p3, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v0

    return-object v0
.end method

.method public find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I
    .locals 14
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "target"    # Ljava/lang/String;
    .param p4, "separator"    # Ljava/lang/String;
    .param p5, "reObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p6, "ip"    # [I
    .param p7, "matchlen"    # [I
    .param p8, "matched"    # [Z
    .param p9, "parensp"    # [[Ljava/lang/String;

    .line 260
    move-object v7, p0

    const/4 v8, 0x0

    aget v0, p6, v8

    .line 261
    .local v0, "i":I
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v9

    .line 264
    .local v9, "length":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v10

    .line 265
    .local v10, "version":I
    move-object/from16 v11, p5

    check-cast v11, Lorg/mozilla/javascript/regexp/NativeRegExp;

    move v12, v0

    .line 269
    .end local v0    # "i":I
    .local v11, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .local v12, "i":I
    :goto_0
    aget v13, p6, v8

    .line 270
    .local v13, "ipsave":I
    aput v12, p6, v8

    .line 271
    const/4 v6, 0x0

    move-object v0, v11

    move-object v1, p1

    move-object/from16 v2, p2

    move-object v3, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v0

    .line 272
    .local v0, "ret":Ljava/lang/Object;
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 274
    aput v13, p6, v8

    .line 275
    aput v2, p7, v8

    .line 276
    aput-boolean v8, p8, v8

    .line 277
    return v9

    .line 279
    :cond_0
    aget v1, p6, v8

    .line 280
    .end local v12    # "i":I
    .local v1, "i":I
    aput v13, p6, v8

    .line 281
    aput-boolean v2, p8, v8

    .line 283
    iget-object v3, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 284
    .local v3, "sep":Lorg/mozilla/javascript/regexp/SubString;
    iget v4, v3, Lorg/mozilla/javascript/regexp/SubString;->length:I

    aput v4, p7, v8

    .line 285
    aget v4, p7, v8

    if-nez v4, :cond_3

    .line 292
    aget v4, p6, v8

    if-ne v1, v4, :cond_3

    .line 299
    if-ne v1, v9, :cond_2

    .line 300
    const/16 v4, 0x78

    if-ne v10, v4, :cond_1

    .line 301
    aput v2, p7, v8

    .line 302
    move v2, v1

    .local v2, "result":I
    goto :goto_1

    .line 303
    .end local v2    # "result":I
    :cond_1
    const/4 v2, -0x1

    .line 304
    .restart local v2    # "result":I
    goto :goto_1

    .line 306
    .end local v2    # "result":I
    :cond_2
    add-int/lit8 v12, v1, 0x1

    .line 307
    .end local v1    # "i":I
    .restart local v12    # "i":I
    goto :goto_0

    .line 311
    .end local v12    # "i":I
    .restart local v1    # "i":I
    :cond_3
    aget v2, p7, v8

    sub-int v2, v1, v2

    .line 312
    .restart local v2    # "result":I
    nop

    .line 314
    .end local v0    # "ret":Ljava/lang/Object;
    .end local v3    # "sep":Lorg/mozilla/javascript/regexp/SubString;
    .end local v13    # "ipsave":I
    :goto_1
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    if-nez v0, :cond_4

    move v0, v8

    goto :goto_2

    :cond_4
    iget-object v0, v7, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    array-length v0, v0

    .line 315
    .local v0, "size":I
    :goto_2
    new-array v3, v0, [Ljava/lang/String;

    aput-object v3, p9, v8

    .line 316
    const/4 v3, 0x0

    .local v3, "num":I
    :goto_3
    if-ge v3, v0, :cond_5

    .line 317
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/regexp/RegExpImpl;->getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v4

    .line 318
    .local v4, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    aget-object v5, p9, v8

    invoke-virtual {v4}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    .line 316
    .end local v4    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 320
    .end local v3    # "num":I
    :cond_5
    return v2
.end method

.method getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;
    .locals 1
    .param p1, "i"    # I

    .line 325
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 326
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    aget-object v0, v0, p1

    .line 327
    .local v0, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v0, :cond_0

    .line 328
    return-object v0

    .line 331
    .end local v0    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    return-object v0
.end method

.method public isRegExp(Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 23
    instance-of v0, p1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    return v0
.end method

.method public js_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "target"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 548
    move-object/from16 v11, p3

    move-object/from16 v12, p4

    const/4 v13, 0x0

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    invoke-virtual {v14, v15, v13}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .line 551
    .local v10, "result":Lorg/mozilla/javascript/Scriptable;
    array-length v0, v12

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    aget-object v0, v12, v1

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v13

    :goto_0
    move/from16 v16, v0

    .line 552
    .local v16, "limited":Z
    const-wide/16 v2, 0x0

    .line 553
    .local v2, "limit":J
    if-eqz v16, :cond_3

    .line 555
    aget-object v0, v12, v1

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(Ljava/lang/Object;)J

    move-result-wide v2

    .line 556
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    .line 557
    return-object v10

    .line 559
    :cond_1
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    .line 560
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v1

    int-to-long v2, v0

    move-wide/from16 v17, v2

    goto :goto_1

    .line 559
    :cond_2
    move-wide/from16 v17, v2

    goto :goto_1

    .line 553
    :cond_3
    move-wide/from16 v17, v2

    .line 565
    .end local v2    # "limit":J
    .local v17, "limit":J
    :goto_1
    array-length v0, v12

    if-lt v0, v1, :cond_10

    aget-object v0, v12, v13

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v2, :cond_4

    move-object v14, v10

    goto/16 :goto_b

    .line 570
    :cond_4
    const/4 v0, 0x0

    .line 571
    .local v0, "separator":Ljava/lang/String;
    new-array v9, v1, [I

    .line 572
    .local v9, "matchlen":[I
    const/4 v2, 0x0

    .line 573
    .local v2, "re":Lorg/mozilla/javascript/Scriptable;
    const/4 v3, 0x0

    .line 574
    .local v3, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    aget-object v4, v12, v13

    instance-of v4, v4, Lorg/mozilla/javascript/Scriptable;

    if-eqz v4, :cond_6

    .line 575
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v3

    .line 576
    if-eqz v3, :cond_5

    .line 577
    aget-object v4, v12, v13

    check-cast v4, Lorg/mozilla/javascript/Scriptable;

    .line 578
    .local v4, "test":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v3, v4}, Lorg/mozilla/javascript/RegExpProxy;->isRegExp(Lorg/mozilla/javascript/Scriptable;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 579
    move-object v2, v4

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    goto :goto_2

    .line 583
    .end local v4    # "test":Lorg/mozilla/javascript/Scriptable;
    :cond_5
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    goto :goto_2

    .line 574
    :cond_6
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    .line 583
    .end local v2    # "re":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .local v19, "re":Lorg/mozilla/javascript/Scriptable;
    .local v20, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    :goto_2
    if-nez v19, :cond_7

    .line 584
    aget-object v2, v12, v13

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 585
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    aput v2, v9, v13

    move-object/from16 v21, v0

    goto :goto_3

    .line 583
    :cond_7
    move-object/from16 v21, v0

    .line 589
    .end local v0    # "separator":Ljava/lang/String;
    .local v21, "separator":Ljava/lang/String;
    :goto_3
    filled-new-array {v13}, [I

    move-result-object v0

    move-object/from16 v22, v0

    .line 591
    .local v22, "ip":[I
    const/4 v0, 0x0

    .line 592
    .local v0, "len":I
    new-array v2, v1, [Z

    aput-boolean v13, v2, v13

    move-object/from16 v23, v2

    .line 593
    .local v23, "matched":[Z
    new-array v1, v1, [[Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v2, v1, v13

    move-object/from16 v24, v1

    .line 594
    .local v24, "parens":[[Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    move v7, v0

    .line 595
    .end local v0    # "len":I
    .local v7, "len":I
    .local v8, "version":I
    :goto_4
    nop

    .line 596
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, v21

    move v4, v8

    move-object/from16 v5, v20

    move-object/from16 v6, v19

    move v13, v7

    .end local v7    # "len":I
    .local v13, "len":I
    move-object/from16 v7, v22

    move v12, v8

    .end local v8    # "version":I
    .local v12, "version":I
    move-object v8, v9

    move-object/from16 v25, v9

    .end local v9    # "matchlen":[I
    .local v25, "matchlen":[I
    move-object/from16 v9, v23

    move-object v14, v10

    .end local v10    # "result":Lorg/mozilla/javascript/Scriptable;
    .local v14, "result":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v10, v24

    invoke-static/range {v0 .. v10}, Lorg/mozilla/javascript/regexp/RegExpImpl;->find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/javascript/RegExpProxy;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I

    move-result v0

    move v1, v0

    .local v1, "match":I
    if-ltz v0, :cond_f

    .line 600
    if-eqz v16, :cond_8

    int-to-long v2, v13

    cmp-long v0, v2, v17

    if-gez v0, :cond_f

    :cond_8
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    if-le v1, v0, :cond_9

    goto/16 :goto_9

    .line 603
    :cond_9
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    move-object/from16 v0, p3

    move-object v2, v0

    const/4 v0, 0x0

    .local v0, "substr":Ljava/lang/String;
    goto :goto_5

    .line 604
    .end local v0    # "substr":Ljava/lang/String;
    :cond_a
    const/4 v0, 0x0

    aget v2, v22, v0

    invoke-virtual {v11, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 606
    .local v2, "substr":Ljava/lang/String;
    :goto_5
    invoke-interface {v14, v13, v14, v2}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 607
    add-int/lit8 v7, v13, 0x1

    .line 613
    .end local v13    # "len":I
    .restart local v7    # "len":I
    if-eqz v19, :cond_d

    aget-boolean v3, v23, v0

    if-eqz v3, :cond_d

    .line 614
    aget-object v3, v24, v0

    array-length v0, v3

    .line 615
    .local v0, "size":I
    const/4 v3, 0x0

    .local v3, "num":I
    :goto_6
    if-ge v3, v0, :cond_c

    .line 616
    if-eqz v16, :cond_b

    int-to-long v4, v7

    cmp-long v4, v4, v17

    if-ltz v4, :cond_b

    goto :goto_7

    .line 617
    :cond_b
    const/4 v4, 0x0

    aget-object v5, v24, v4

    aget-object v4, v5, v3

    invoke-interface {v14, v7, v14, v4}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 618
    add-int/lit8 v7, v7, 0x1

    .line 615
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 620
    .end local v3    # "num":I
    :cond_c
    :goto_7
    const/4 v3, 0x0

    aput-boolean v3, v23, v3

    goto :goto_8

    .line 613
    .end local v0    # "size":I
    :cond_d
    move v3, v0

    .line 622
    :goto_8
    aget v0, v25, v3

    add-int/2addr v0, v1

    aput v0, v22, v3

    .line 624
    const/16 v0, 0x82

    if-ge v12, v0, :cond_e

    if-eqz v12, :cond_e

    .line 629
    if-nez v16, :cond_e

    aget v0, v22, v3

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v0, v3, :cond_e

    goto :goto_a

    .line 631
    .end local v2    # "substr":Ljava/lang/String;
    :cond_e
    move v8, v12

    move-object v10, v14

    move-object/from16 v9, v25

    const/4 v13, 0x0

    move-object/from16 v14, p1

    move-object/from16 v12, p4

    goto/16 :goto_4

    .line 632
    .end local v7    # "len":I
    .restart local v13    # "len":I
    :cond_f
    :goto_9
    move v7, v13

    .end local v13    # "len":I
    .restart local v7    # "len":I
    :goto_a
    return-object v14

    .line 565
    .end local v1    # "match":I
    .end local v7    # "len":I
    .end local v12    # "version":I
    .end local v14    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v19    # "re":Lorg/mozilla/javascript/Scriptable;
    .end local v20    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v21    # "separator":Ljava/lang/String;
    .end local v22    # "ip":[I
    .end local v23    # "matched":[Z
    .end local v24    # "parens":[[Ljava/lang/String;
    .end local v25    # "matchlen":[I
    .restart local v10    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_10
    move-object v14, v10

    .line 566
    .end local v10    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v14    # "result":Lorg/mozilla/javascript/Scriptable;
    :goto_b
    const/4 v0, 0x0

    invoke-interface {v14, v0, v14, v11}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 567
    return-object v14
.end method

.method public wrapRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "compiled"    # Ljava/lang/Object;

    .line 33
    nop

    .line 34
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    move-object v1, p3

    check-cast v1, Lorg/mozilla/javascript/regexp/RECompiled;

    .line 33
    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersionScopeCompiled(ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    return-object v0
.end method
