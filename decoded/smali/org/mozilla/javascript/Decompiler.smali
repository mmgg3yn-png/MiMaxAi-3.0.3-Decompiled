.class public Lorg/mozilla/javascript/Decompiler;
.super Ljava/lang/Object;
.source "Decompiler.java"


# static fields
.field public static final CASE_GAP_PROP:I = 0x3

.field private static final FUNCTION_END:I = 0xaf

.field public static final INDENT_GAP_PROP:I = 0x2

.field public static final INITIAL_INDENT_PROP:I = 0x1

.field public static final ONLY_BODY_FLAG:I = 0x1

.field public static final TO_SOURCE_FLAG:I = 0x2

.field private static final printSource:Z = false


# instance fields
.field private sourceBuffer:[C

.field private sourceTop:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 898
    const/16 v0, 0x80

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    return-void
.end method

.method private append(C)V
    .locals 2
    .param p1, "c"    # C

    .line 200
    iget v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    iget-object v1, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    array-length v1, v1

    if-ne v0, v1, :cond_0

    .line 201
    iget v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->increaseSourceCapacity(I)V

    .line 203
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    iget v1, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    aput-char p1, v0, v1

    .line 204
    iget v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    .line 205
    return-void
.end method

.method private appendString(Ljava/lang/String;)V
    .locals 7
    .param p1, "str"    # Ljava/lang/String;

    .line 178
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 179
    .local v0, "L":I
    const/4 v1, 0x1

    .line 180
    .local v1, "lengthEncodingSize":I
    const v2, 0x8000

    if-lt v0, v2, :cond_0

    .line 181
    const/4 v1, 0x2

    .line 183
    :cond_0
    iget v3, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    add-int/2addr v3, v1

    add-int/2addr v3, v0

    .line 184
    .local v3, "nextTop":I
    iget-object v4, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    array-length v4, v4

    if-le v3, v4, :cond_1

    .line 185
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Decompiler;->increaseSourceCapacity(I)V

    .line 187
    :cond_1
    if-lt v0, v2, :cond_2

    .line 190
    iget-object v4, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    iget v5, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    ushr-int/lit8 v6, v0, 0x10

    or-int/2addr v2, v6

    int-to-char v2, v2

    aput-char v2, v4, v5

    .line 191
    iget v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    .line 193
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    iget v4, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    int-to-char v5, v0

    aput-char v5, v2, v4

    .line 194
    iget v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    .line 195
    iget-object v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    iget v4, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v0, v2, v4}, Ljava/lang/String;->getChars(II[CI)V

    .line 196
    iput v3, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    .line 197
    return-void
.end method

.method public static decompile(Ljava/lang/String;ILorg/mozilla/javascript/UintMap;)Ljava/lang/String;
    .locals 19
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "flags"    # I
    .param p2, "properties"    # Lorg/mozilla/javascript/UintMap;

    .line 236
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 237
    .local v2, "length":I
    if-nez v2, :cond_0

    .line 238
    const-string v3, ""

    return-object v3

    .line 241
    :cond_0
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/UintMap;->getInt(II)I

    move-result v5

    .line 242
    .local v5, "indent":I
    if-ltz v5, :cond_1e

    .line 243
    const/4 v6, 0x4

    const/4 v7, 0x2

    invoke-virtual {v1, v7, v6}, Lorg/mozilla/javascript/UintMap;->getInt(II)I

    move-result v6

    .line 244
    .local v6, "indentGap":I
    if-ltz v6, :cond_1d

    .line 245
    const/4 v8, 0x3

    invoke-virtual {v1, v8, v7}, Lorg/mozilla/javascript/UintMap;->getInt(II)I

    move-result v8

    .line 246
    .local v8, "caseGap":I
    if-ltz v8, :cond_1c

    .line 248
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 249
    .local v9, "result":Ljava/lang/StringBuilder;
    and-int/lit8 v10, p1, 0x1

    if-eqz v10, :cond_1

    move v10, v3

    goto :goto_0

    :cond_1
    move v10, v4

    .line 250
    .local v10, "justFunctionBody":Z
    :goto_0
    and-int/lit8 v11, p1, 0x2

    if-eqz v11, :cond_2

    move v11, v3

    goto :goto_1

    :cond_2
    move v11, v4

    .line 278
    .local v11, "toSource":Z
    :goto_1
    const/4 v12, 0x0

    .line 279
    .local v12, "braceNesting":I
    const/4 v13, 0x0

    .line 280
    .local v13, "afterFirstEOL":Z
    const/4 v14, 0x0

    .line 282
    .local v14, "i":I
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v15

    const/16 v3, 0x8c

    if-ne v15, v3, :cond_3

    .line 283
    add-int/lit8 v14, v14, 0x1

    .line 284
    const/4 v3, -0x1

    .local v3, "topFunctionType":I
    goto :goto_2

    .line 286
    .end local v3    # "topFunctionType":I
    :cond_3
    add-int/lit8 v3, v14, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 289
    .restart local v3    # "topFunctionType":I
    :goto_2
    const/16 v4, 0xa

    const/16 v15, 0x20

    if-nez v11, :cond_5

    .line 291
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 292
    const/16 v16, 0x0

    move/from16 v4, v16

    .local v4, "j":I
    :goto_3
    if-ge v4, v5, :cond_4

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .end local v4    # "j":I
    :cond_4
    goto :goto_4

    .line 294
    :cond_5
    if-ne v3, v7, :cond_6

    .line 295
    const/16 v4, 0x28

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 299
    :cond_6
    :goto_4
    const/16 v4, 0x29

    if-ge v14, v2, :cond_19

    .line 300
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v16

    const/16 v7, 0x27

    packed-switch v16, :pswitch_data_0

    .line 801
    :pswitch_0
    move/from16 v17, v2

    .end local v2    # "length":I
    .local v17, "length":I
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Token: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/Token;->name(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 358
    .end local v17    # "length":I
    .restart local v2    # "length":I
    :pswitch_1
    goto/16 :goto_7

    .line 796
    :pswitch_2
    const-string v4, "..."

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 797
    goto/16 :goto_7

    .line 788
    :pswitch_3
    const-string v4, "${"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 789
    goto/16 :goto_7

    .line 792
    :pswitch_4
    add-int/lit8 v4, v14, 0x1

    const/4 v7, 0x0

    invoke-static {v0, v4, v7, v9}, Lorg/mozilla/javascript/Decompiler;->printSourceString(Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result v14

    .line 793
    const/4 v7, 0x2

    goto :goto_4

    .line 784
    :pswitch_5
    const-string v4, "`"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 785
    goto/16 :goto_7

    .line 708
    :pswitch_6
    const-string v4, "yield *"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 709
    goto/16 :goto_7

    .line 780
    :pswitch_7
    const-string v4, " => "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 781
    goto/16 :goto_7

    .line 776
    :pswitch_8
    const-string v4, "debugger;\n"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 777
    goto/16 :goto_7

    .line 700
    :pswitch_9
    const-string v4, "const "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 701
    goto/16 :goto_7

    .line 542
    :pswitch_a
    const-string v4, "let "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    goto/16 :goto_7

    .line 304
    :pswitch_b
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v7, 0x9b

    if-ne v4, v7, :cond_7

    .line 305
    const-string v4, "get "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 306
    :cond_7
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v7, 0x9c

    if-ne v4, v7, :cond_8

    .line 307
    const-string v4, "set "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    :cond_8
    :goto_5
    add-int/lit8 v14, v14, 0x1

    .line 310
    add-int/lit8 v4, v14, 0x1

    const/4 v7, 0x0

    invoke-static {v0, v4, v7, v9}, Lorg/mozilla/javascript/Decompiler;->printSourceString(Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result v4

    .line 312
    .end local v14    # "i":I
    .local v4, "i":I
    const/4 v7, 0x1

    add-int/lit8 v14, v4, 0x1

    .line 313
    .end local v4    # "i":I
    .restart local v14    # "i":I
    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 772
    :pswitch_c
    const/16 v4, 0x40

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 773
    goto/16 :goto_7

    .line 768
    :pswitch_d
    const-string v4, ".("

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 769
    goto/16 :goto_7

    .line 760
    :pswitch_e
    const-string v4, "::"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 761
    goto/16 :goto_7

    .line 764
    :pswitch_f
    const-string v4, ".."

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    goto/16 :goto_7

    .line 696
    :pswitch_10
    const-string v4, "void "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    goto/16 :goto_7

    .line 503
    :pswitch_11
    const-string v4, "finally "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 504
    goto/16 :goto_7

    .line 499
    :pswitch_12
    const-string v4, "catch "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    goto/16 :goto_7

    .line 483
    :pswitch_13
    const-string v4, "with "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    goto/16 :goto_7

    .line 538
    :pswitch_14
    const-string v4, "var "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    goto/16 :goto_7

    .line 520
    :pswitch_15
    const-string v4, "continue"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v4

    if-ne v7, v4, :cond_d

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    .line 515
    :pswitch_16
    const-string v4, "break"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v4

    if-ne v7, v4, :cond_d

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    .line 475
    :pswitch_17
    const-string v4, "for "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    goto/16 :goto_7

    .line 491
    :pswitch_18
    const-string v4, "do "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    goto/16 :goto_7

    .line 487
    :pswitch_19
    const-string v4, "while "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    goto/16 :goto_7

    .line 529
    :pswitch_1a
    const-string v4, "default"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    goto/16 :goto_7

    .line 525
    :pswitch_1b
    const-string v4, "case "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 526
    goto/16 :goto_7

    .line 511
    :pswitch_1c
    const-string v4, "switch "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    goto/16 :goto_7

    .line 471
    :pswitch_1d
    const-string v4, "else "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    goto/16 :goto_7

    .line 467
    :pswitch_1e
    const-string v4, "if "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    goto/16 :goto_7

    .line 349
    :pswitch_1f
    add-int/lit8 v14, v14, 0x1

    .line 350
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v7, 0x17

    if-ne v4, v7, :cond_9

    .line 351
    const-string v4, "function* "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    add-int/lit8 v14, v14, 0x1

    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 353
    :cond_9
    const-string v4, "function "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 455
    :pswitch_20
    const/16 v4, 0x2e

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 456
    goto/16 :goto_7

    .line 732
    :pswitch_21
    const-string v4, "--"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    goto/16 :goto_7

    .line 728
    :pswitch_22
    const-string v4, "++"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 729
    goto/16 :goto_7

    .line 628
    :pswitch_23
    const-string v4, " && "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 629
    goto/16 :goto_7

    .line 624
    :pswitch_24
    const-string v4, " || "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 625
    goto/16 :goto_7

    .line 615
    :pswitch_25
    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v4

    const/4 v7, 0x1

    if-ne v7, v4, :cond_a

    .line 617
    const/16 v4, 0x3a

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    .line 620
    :cond_a
    const-string v4, " : "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 621
    goto/16 :goto_7

    .line 602
    :pswitch_26
    const-string v4, " ? "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 603
    goto/16 :goto_7

    .line 574
    :pswitch_27
    const-string v4, " %= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    goto/16 :goto_7

    .line 570
    :pswitch_28
    const-string v4, " /= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 571
    goto/16 :goto_7

    .line 566
    :pswitch_29
    const-string v4, " *= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 567
    goto/16 :goto_7

    .line 562
    :pswitch_2a
    const-string v4, " -= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 563
    goto/16 :goto_7

    .line 558
    :pswitch_2b
    const-string v4, " += "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    goto/16 :goto_7

    .line 598
    :pswitch_2c
    const-string v4, " >>>= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 599
    goto/16 :goto_7

    .line 594
    :pswitch_2d
    const-string v4, " >>= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 595
    goto/16 :goto_7

    .line 590
    :pswitch_2e
    const-string v4, " <<= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    goto/16 :goto_7

    .line 586
    :pswitch_2f
    const-string v4, " &= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    goto/16 :goto_7

    .line 582
    :pswitch_30
    const-string v4, " ^= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 583
    goto/16 :goto_7

    .line 578
    :pswitch_31
    const-string v4, " |= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 579
    goto/16 :goto_7

    .line 554
    :pswitch_32
    const-string v4, " = "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    goto/16 :goto_7

    .line 361
    :pswitch_33
    const-string v4, ", "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    goto/16 :goto_7

    .line 398
    :pswitch_34
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 399
    const/16 v4, 0x58

    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v7

    if-ne v4, v7, :cond_d

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    .line 394
    :pswitch_35
    const/16 v4, 0x28

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 395
    goto/16 :goto_7

    .line 372
    :pswitch_36
    const/16 v4, 0x28

    add-int/lit8 v12, v12, -0x1

    .line 377
    if-eqz v10, :cond_b

    if-nez v12, :cond_b

    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 379
    :cond_b
    const/16 v7, 0x7d

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 380
    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    goto :goto_6

    .line 387
    :sswitch_0
    sub-int/2addr v5, v6

    .line 388
    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 383
    :sswitch_1
    sub-int/2addr v5, v6

    .line 384
    nop

    .line 391
    :goto_6
    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 365
    :pswitch_37
    const/16 v4, 0x28

    add-int/lit8 v12, v12, 0x1

    .line 366
    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v7

    const/4 v4, 0x1

    if-ne v4, v7, :cond_c

    add-int/2addr v5, v6

    .line 367
    :cond_c
    const/16 v4, 0x7b

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 368
    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 407
    :pswitch_38
    const/16 v4, 0x5d

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 408
    goto/16 :goto_7

    .line 403
    :pswitch_39
    const/16 v4, 0x5b

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 404
    goto/16 :goto_7

    .line 546
    :pswitch_3a
    const/16 v4, 0x3b

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 547
    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v4

    const/4 v7, 0x1

    if-eq v7, v4, :cond_d

    .line 549
    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    .line 495
    :pswitch_3b
    const-string v4, "try "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 496
    goto/16 :goto_7

    .line 329
    :pswitch_3c
    add-int/lit8 v4, v14, 0x1

    invoke-static {v0, v4, v9}, Lorg/mozilla/javascript/Decompiler;->printSourceBigInt(Ljava/lang/String;ILjava/lang/StringBuilder;)I

    move-result v14

    .line 330
    const/4 v7, 0x2

    goto/16 :goto_4

    .line 756
    :pswitch_3d
    const-string v4, " ** "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 757
    goto/16 :goto_7

    .line 704
    :pswitch_3e
    const-string v4, "yield "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 705
    goto/16 :goto_7

    .line 611
    :pswitch_3f
    const-string v4, ": "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    goto/16 :goto_7

    .line 676
    :pswitch_40
    const-string v4, " instanceof "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 677
    goto/16 :goto_7

    .line 479
    :pswitch_41
    const-string v4, " in "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    goto/16 :goto_7

    .line 507
    :pswitch_42
    const-string v4, "throw "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 508
    goto/16 :goto_7

    .line 648
    :pswitch_43
    const-string v4, " !== "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 649
    goto/16 :goto_7

    .line 644
    :pswitch_44
    const-string v4, " === "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 645
    goto/16 :goto_7

    .line 333
    :pswitch_45
    const-string v4, "true"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    goto/16 :goto_7

    .line 337
    :pswitch_46
    const-string v4, "false"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    goto/16 :goto_7

    .line 345
    :pswitch_47
    const-string v4, "this"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    goto/16 :goto_7

    .line 341
    :pswitch_48
    const-string v4, "null"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    goto/16 :goto_7

    .line 321
    :pswitch_49
    add-int/lit8 v4, v14, 0x1

    const/4 v7, 0x1

    invoke-static {v0, v4, v7, v9}, Lorg/mozilla/javascript/Decompiler;->printSourceString(Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result v14

    .line 322
    const/4 v7, 0x2

    goto/16 :goto_4

    .line 325
    :pswitch_4a
    add-int/lit8 v4, v14, 0x1

    invoke-static {v0, v4, v9}, Lorg/mozilla/javascript/Decompiler;->printSourceNumber(Ljava/lang/String;ILjava/lang/StringBuilder;)I

    move-result v14

    .line 326
    const/4 v7, 0x2

    goto/16 :goto_4

    .line 317
    :pswitch_4b
    add-int/lit8 v4, v14, 0x1

    const/4 v7, 0x0

    invoke-static {v0, v4, v7, v9}, Lorg/mozilla/javascript/Decompiler;->printSourceString(Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result v14

    .line 318
    const/4 v7, 0x2

    goto/16 :goto_4

    .line 692
    :pswitch_4c
    const-string v4, "typeof "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 693
    goto/16 :goto_7

    .line 463
    :pswitch_4d
    const-string v4, "delete "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    goto/16 :goto_7

    .line 459
    :pswitch_4e
    const-string v4, "new "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    goto/16 :goto_7

    .line 724
    :pswitch_4f
    const/16 v4, 0x2d

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 725
    goto/16 :goto_7

    .line 720
    :pswitch_50
    const/16 v4, 0x2b

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 721
    goto/16 :goto_7

    .line 716
    :pswitch_51
    const/16 v4, 0x7e

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 717
    goto/16 :goto_7

    .line 712
    :pswitch_52
    const/16 v4, 0x21

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 713
    goto/16 :goto_7

    .line 752
    :pswitch_53
    const-string v4, " % "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 753
    goto/16 :goto_7

    .line 748
    :pswitch_54
    const-string v4, " / "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 749
    goto/16 :goto_7

    .line 744
    :pswitch_55
    const-string v4, " * "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 745
    goto/16 :goto_7

    .line 740
    :pswitch_56
    const-string v4, " - "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 741
    goto/16 :goto_7

    .line 736
    :pswitch_57
    const-string v4, " + "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    goto :goto_7

    .line 688
    :pswitch_58
    const-string v4, " >>> "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 689
    goto :goto_7

    .line 684
    :pswitch_59
    const-string v4, " >> "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    goto :goto_7

    .line 680
    :pswitch_5a
    const-string v4, " << "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 681
    goto :goto_7

    .line 668
    :pswitch_5b
    const-string v4, " >= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    goto :goto_7

    .line 672
    :pswitch_5c
    const-string v4, " > "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 673
    goto :goto_7

    .line 660
    :pswitch_5d
    const-string v4, " <= "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    goto :goto_7

    .line 664
    :pswitch_5e
    const-string v4, " < "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    goto :goto_7

    .line 656
    :pswitch_5f
    const-string v4, " != "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 657
    goto :goto_7

    .line 652
    :pswitch_60
    const-string v4, " == "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    goto :goto_7

    .line 640
    :pswitch_61
    const-string v4, " & "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 641
    goto :goto_7

    .line 636
    :pswitch_62
    const-string v4, " ^ "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 637
    goto :goto_7

    .line 632
    :pswitch_63
    const-string v4, " | "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 633
    goto :goto_7

    .line 533
    :pswitch_64
    const-string v4, "return"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 534
    const/16 v4, 0x55

    invoke-static {v0, v2, v14}, Lorg/mozilla/javascript/Decompiler;->getNext(Ljava/lang/String;II)I

    move-result v7

    if-eq v4, v7, :cond_d

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 412
    :pswitch_65
    if-eqz v11, :cond_e

    .line 803
    :cond_d
    :goto_7
    move/from16 v17, v2

    move v1, v15

    goto/16 :goto_b

    .line 413
    :cond_e
    const/4 v4, 0x1

    .line 414
    .local v4, "newLine":Z
    if-nez v13, :cond_10

    .line 415
    const/4 v13, 0x1

    .line 416
    if-eqz v10, :cond_f

    .line 420
    const/4 v15, 0x0

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 421
    sub-int/2addr v5, v6

    .line 422
    const/4 v4, 0x0

    goto :goto_8

    .line 416
    :cond_f
    const/4 v15, 0x0

    goto :goto_8

    .line 414
    :cond_10
    const/4 v15, 0x0

    .line 425
    :goto_8
    if-eqz v4, :cond_11

    .line 426
    const/16 v15, 0xa

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 433
    :cond_11
    add-int/lit8 v15, v14, 0x1

    if-ge v15, v2, :cond_18

    .line 434
    const/4 v15, 0x0

    .line 435
    .local v15, "less":I
    add-int/lit8 v7, v14, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 436
    .local v7, "nextToken":I
    const/16 v1, 0x77

    if-eq v7, v1, :cond_15

    const/16 v1, 0x78

    if-ne v7, v1, :cond_12

    move/from16 v17, v2

    goto :goto_9

    .line 438
    :cond_12
    const/16 v1, 0x59

    if-ne v7, v1, :cond_13

    .line 439
    move v15, v6

    move/from16 v17, v2

    goto :goto_a

    .line 445
    :cond_13
    const/16 v1, 0x27

    if-ne v7, v1, :cond_14

    .line 446
    add-int/lit8 v1, v14, 0x2

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Decompiler;->getSourceStringEnd(Ljava/lang/String;I)I

    move-result v1

    .line 447
    .local v1, "afterName":I
    move/from16 v17, v2

    .end local v2    # "length":I
    .restart local v17    # "length":I
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    move/from16 v18, v1

    .end local v1    # "afterName":I
    .local v18, "afterName":I
    const/16 v1, 0x6b

    if-ne v2, v1, :cond_16

    move v15, v6

    goto :goto_a

    .line 445
    .end local v17    # "length":I
    .end local v18    # "afterName":I
    .restart local v2    # "length":I
    :cond_14
    move/from16 v17, v2

    .end local v2    # "length":I
    .restart local v17    # "length":I
    goto :goto_a

    .line 436
    .end local v17    # "length":I
    .restart local v2    # "length":I
    :cond_15
    move/from16 v17, v2

    .line 437
    .end local v2    # "length":I
    .restart local v17    # "length":I
    :goto_9
    sub-int v15, v6, v8

    .line 450
    :cond_16
    :goto_a
    if-ge v15, v5, :cond_17

    const/16 v1, 0x20

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v15, 0x1

    goto :goto_a

    :cond_17
    const/16 v1, 0x20

    .line 451
    .end local v7    # "nextToken":I
    .end local v15    # "less":I
    goto :goto_b

    .line 433
    .end local v17    # "length":I
    .restart local v2    # "length":I
    :cond_18
    move/from16 v17, v2

    const/16 v1, 0x20

    .line 803
    .end local v2    # "length":I
    .end local v4    # "newLine":Z
    .restart local v17    # "length":I
    :goto_b
    const/4 v2, 0x1

    add-int/2addr v14, v2

    move v15, v1

    move/from16 v2, v17

    const/4 v7, 0x2

    move-object/from16 v1, p2

    goto/16 :goto_4

    .line 806
    .end local v17    # "length":I
    .restart local v2    # "length":I
    :cond_19
    move/from16 v17, v2

    .end local v2    # "length":I
    .restart local v17    # "length":I
    if-nez v11, :cond_1a

    .line 808
    if-nez v10, :cond_1b

    const/16 v1, 0xa

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_c

    .line 810
    :cond_1a
    const/4 v1, 0x2

    if-ne v3, v1, :cond_1b

    .line 811
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 815
    :cond_1b
    :goto_c
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 246
    .end local v3    # "topFunctionType":I
    .end local v9    # "result":Ljava/lang/StringBuilder;
    .end local v10    # "justFunctionBody":Z
    .end local v11    # "toSource":Z
    .end local v12    # "braceNesting":I
    .end local v13    # "afterFirstEOL":Z
    .end local v14    # "i":I
    .end local v17    # "length":I
    .restart local v2    # "length":I
    :cond_1c
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    .line 244
    .end local v8    # "caseGap":I
    :cond_1d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    .line 242
    .end local v6    # "indentGap":I
    :cond_1e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_65
        :pswitch_0
        :pswitch_0
        :pswitch_64
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_4b
        :pswitch_0
        :pswitch_42
        :pswitch_0
        :pswitch_41
        :pswitch_40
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
        :pswitch_3f
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3e
        :pswitch_0
        :pswitch_3d
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_0
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_0
        :pswitch_0
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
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
        :pswitch_f
        :pswitch_e
        :pswitch_0
        :pswitch_d
        :pswitch_c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_b
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x75 -> :sswitch_0
        0x79 -> :sswitch_0
        0xaf -> :sswitch_1
    .end sparse-switch
.end method

.method private static getNext(Ljava/lang/String;II)I
    .locals 1
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "length"    # I
    .param p2, "i"    # I

    .line 819
    add-int/lit8 v0, p2, 0x1

    if-ge v0, p1, :cond_0

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static getSourceStringEnd(Ljava/lang/String;I)I
    .locals 2
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "offset"    # I

    .line 823
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lorg/mozilla/javascript/Decompiler;->printSourceString(Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result v0

    return v0
.end method

.method private increaseSourceCapacity(I)V
    .locals 5
    .param p1, "minimalCapacity"    # I

    .line 209
    iget-object v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    array-length v0, v0

    if-gt p1, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 210
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    .line 211
    .local v0, "newCapacity":I
    if-ge v0, p1, :cond_1

    .line 212
    move v0, p1

    .line 214
    :cond_1
    new-array v1, v0, [C

    .line 215
    .local v1, "tmp":[C
    iget-object v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    iget v3, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 216
    iput-object v1, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    .line 217
    return-void
.end method

.method private static printSourceBigInt(Ljava/lang/String;ILjava/lang/StringBuilder;)I
    .locals 3
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "offset"    # I
    .param p2, "sb"    # Ljava/lang/StringBuilder;

    .line 884
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 885
    .local v0, "length":I
    add-int/lit8 p1, p1, 0x1

    .line 886
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_0

    .line 887
    and-int/lit16 v1, v0, 0x7fff

    shl-int/lit8 v1, v1, 0x10

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    or-int v0, v1, v2

    .line 888
    add-int/lit8 p1, p1, 0x1

    .line 890
    :cond_0
    if-eqz p2, :cond_1

    .line 891
    add-int v1, p1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 892
    .local v1, "str":Ljava/lang/String;
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 893
    const/16 v2, 0x6e

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 895
    .end local v1    # "str":Ljava/lang/String;
    :cond_1
    add-int v1, p1, v0

    return v1
.end method

.method private static printSourceNumber(Ljava/lang/String;ILjava/lang/StringBuilder;)I
    .locals 9
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "offset"    # I
    .param p2, "sb"    # Ljava/lang/StringBuilder;

    .line 848
    const-wide/16 v0, 0x0

    .line 849
    .local v0, "number":D
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 850
    .local v2, "type":C
    add-int/lit8 p1, p1, 0x1

    .line 851
    const/16 v3, 0x53

    if-ne v2, v3, :cond_1

    .line 852
    if-eqz p2, :cond_0

    .line 853
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-double v0, v3

    .line 855
    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 856
    :cond_1
    const/16 v3, 0x4a

    if-eq v2, v3, :cond_3

    const/16 v4, 0x44

    if-ne v2, v4, :cond_2

    goto :goto_0

    .line 872
    :cond_2
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3}, Ljava/lang/RuntimeException;-><init>()V

    throw v3

    .line 857
    :cond_3
    :goto_0
    if-eqz p2, :cond_5

    .line 859
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-long v4, v4

    const/16 v6, 0x30

    shl-long/2addr v4, v6

    .line 860
    .local v4, "lbits":J
    add-int/lit8 v6, p1, 0x1

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    int-to-long v6, v6

    const/16 v8, 0x20

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    .line 861
    add-int/lit8 v6, p1, 0x2

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    int-to-long v6, v6

    const/16 v8, 0x10

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    .line 862
    add-int/lit8 v6, p1, 0x3

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    int-to-long v6, v6

    or-long/2addr v4, v6

    .line 863
    if-ne v2, v3, :cond_4

    .line 864
    long-to-double v0, v4

    goto :goto_1

    .line 866
    :cond_4
    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    .line 869
    .end local v4    # "lbits":J
    :cond_5
    :goto_1
    add-int/lit8 p1, p1, 0x4

    .line 874
    :goto_2
    if-eqz p2, :cond_6

    .line 875
    const/16 v3, 0xa

    invoke-static {v0, v1, v3}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 877
    :cond_6
    return p1
.end method

.method private static printSourceString(Ljava/lang/String;IZLjava/lang/StringBuilder;)I
    .locals 4
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "offset"    # I
    .param p2, "asQuotedString"    # Z
    .param p3, "sb"    # Ljava/lang/StringBuilder;

    .line 828
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 829
    .local v0, "length":I
    add-int/lit8 p1, p1, 0x1

    .line 830
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_0

    .line 831
    and-int/lit16 v1, v0, 0x7fff

    shl-int/lit8 v1, v1, 0x10

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    or-int v0, v1, v2

    .line 832
    add-int/lit8 p1, p1, 0x1

    .line 834
    :cond_0
    if-eqz p3, :cond_2

    .line 835
    add-int v1, p1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 836
    .local v1, "str":Ljava/lang/String;
    if-nez p2, :cond_1

    .line 837
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 839
    :cond_1
    const/16 v2, 0x22

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 840
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 841
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 844
    .end local v1    # "str":Ljava/lang/String;
    :cond_2
    :goto_0
    add-int v1, p1, v0

    return v1
.end method

.method private sourceToString(I)Ljava/lang/String;
    .locals 3
    .param p1, "offset"    # I

    .line 220
    if-ltz p1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    if-ge v0, p1, :cond_1

    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 221
    :cond_1
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/Decompiler;->sourceBuffer:[C

    iget v2, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    sub-int/2addr v2, p1

    invoke-direct {v0, v1, p1, v2}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method


# virtual methods
.method addBigInt(Ljava/math/BigInteger;)V
    .locals 1
    .param p1, "n"    # Ljava/math/BigInteger;

    .line 173
    const/16 v0, 0x53

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 174
    invoke-virtual {p1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->appendString(Ljava/lang/String;)V

    .line 175
    return-void
.end method

.method addEOL(I)V
    .locals 1
    .param p1, "token"    # I

    .line 96
    if-ltz p1, :cond_0

    const/16 v0, 0xae

    if-gt p1, v0, :cond_0

    .line 98
    int-to-char v0, p1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 99
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 100
    return-void

    .line 96
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method addName(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 103
    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 104
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Decompiler;->appendString(Ljava/lang/String;)V

    .line 105
    return-void
.end method

.method addNumber(D)V
    .locals 8
    .param p1, "n"    # D

    .line 123
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 142
    double-to-long v0, p1

    .line 143
    .local v0, "lbits":J
    long-to-double v2, v0

    cmpl-double v2, v2, p1

    const/16 v3, 0x10

    const/16 v4, 0x20

    const/16 v5, 0x30

    if-eqz v2, :cond_0

    .line 146
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 147
    const/16 v2, 0x44

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 148
    shr-long v5, v0, v5

    long-to-int v2, v5

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 149
    shr-long v4, v0, v4

    long-to-int v2, v4

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 150
    shr-long v2, v0, v3

    long-to-int v2, v2

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 151
    long-to-int v2, v0

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    goto :goto_0

    .line 155
    :cond_0
    const-wide/16 v6, 0x0

    cmp-long v2, v0, v6

    if-gez v2, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 159
    :cond_1
    const-wide/32 v6, 0xffff

    cmp-long v2, v0, v6

    if-gtz v2, :cond_2

    .line 160
    const/16 v2, 0x53

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 161
    long-to-int v2, v0

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    goto :goto_0

    .line 163
    :cond_2
    const/16 v2, 0x4a

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 164
    shr-long v5, v0, v5

    long-to-int v2, v5

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 165
    shr-long v4, v0, v4

    long-to-int v2, v4

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 166
    shr-long v2, v0, v3

    long-to-int v2, v2

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 167
    long-to-int v2, v0

    int-to-char v2, v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 170
    :goto_0
    return-void
.end method

.method addRegexp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "regexp"    # Ljava/lang/String;
    .param p2, "flags"    # Ljava/lang/String;

    .line 118
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->appendString(Ljava/lang/String;)V

    .line 120
    return-void
.end method

.method addString(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 108
    const/16 v0, 0x29

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 109
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Decompiler;->appendString(Ljava/lang/String;)V

    .line 110
    return-void
.end method

.method addTemplateLiteral(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 113
    const/16 v0, 0xab

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 114
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Decompiler;->appendString(Ljava/lang/String;)V

    .line 115
    return-void
.end method

.method addToken(I)V
    .locals 1
    .param p1, "token"    # I

    .line 90
    if-ltz p1, :cond_0

    const/16 v0, 0xae

    if-gt p1, v0, :cond_0

    .line 92
    int-to-char v0, p1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 93
    return-void

    .line 90
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method getCurrentOffset()I
    .locals 1

    .line 64
    iget v0, p0, Lorg/mozilla/javascript/Decompiler;->sourceTop:I

    return v0
.end method

.method getEncodedSource()Ljava/lang/String;
    .locals 1

    .line 60
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Decompiler;->sourceToString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method markFunctionEnd(I)I
    .locals 2
    .param p1, "functionStart"    # I

    .line 84
    invoke-virtual {p0}, Lorg/mozilla/javascript/Decompiler;->getCurrentOffset()I

    move-result v0

    .line 85
    .local v0, "offset":I
    const/16 v1, 0xaf

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 86
    return v0
.end method

.method markFunctionStart(I)I
    .locals 1
    .param p1, "functionType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 80
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Decompiler;->markFunctionStart(IZ)I

    move-result v0

    return v0
.end method

.method markFunctionStart(IZ)I
    .locals 2
    .param p1, "functionType"    # I
    .param p2, "isGenerator"    # Z

    .line 68
    invoke-virtual {p0}, Lorg/mozilla/javascript/Decompiler;->getCurrentOffset()I

    move-result v0

    .line 69
    .local v0, "savedOffset":I
    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    .line 70
    const/16 v1, 0x71

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 71
    if-eqz p2, :cond_0

    const/16 v1, 0x17

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 72
    :cond_0
    int-to-char v1, p1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Decompiler;->append(C)V

    .line 74
    :cond_1
    return v0
.end method
