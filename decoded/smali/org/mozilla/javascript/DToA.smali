.class Lorg/mozilla/javascript/DToA;
.super Ljava/lang/Object;
.source "DToA.java"


# static fields
.field private static final Bias:I = 0x3ff

.field private static final Bletch:I = 0x10

.field private static final Bndry_mask:I = 0xfffff

.field static final DTOSTR_EXPONENTIAL:I = 0x3

.field static final DTOSTR_FIXED:I = 0x2

.field static final DTOSTR_PRECISION:I = 0x4

.field static final DTOSTR_STANDARD:I = 0x0

.field static final DTOSTR_STANDARD_EXPONENTIAL:I = 0x1

.field private static final Exp_11:I = 0x3ff00000

.field private static final Exp_mask:I = 0x7ff00000

.field private static final Exp_mask_shifted:I = 0x7ff

.field private static final Exp_msk1:I = 0x100000

.field private static final Exp_msk1L:J = 0x10000000000000L

.field private static final Exp_shift:I = 0x14

.field private static final Exp_shift1:I = 0x14

.field private static final Exp_shiftL:I = 0x34

.field private static final Frac_mask:I = 0xfffff

.field private static final Frac_mask1:I = 0xfffff

.field private static final Frac_maskL:J = 0xfffffffffffffL

.field private static final Int_max:I = 0xe

.field private static final Log2P:I = 0x1

.field private static final P:I = 0x35

.field private static final Quick_max:I = 0xe

.field private static final Sign_bit:I = -0x80000000

.field private static final Ten_pmax:I = 0x16

.field private static final bigtens:[D

.field private static final dtoaModes:[I

.field private static final n_bigtens:I = 0x5

.field private static final tens:[D


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 69
    const/16 v0, 0x17

    new-array v0, v0, [D

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/javascript/DToA;->tens:[D

    .line 75
    const/4 v0, 0x5

    new-array v0, v0, [D

    fill-array-data v0, :array_1

    sput-object v0, Lorg/mozilla/javascript/DToA;->bigtens:[D

    .line 1055
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    filled-new-array {v2, v2, v0, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/DToA;->dtoaModes:[I

    return-void

    nop

    :array_0
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x4024000000000000L    # 10.0
        0x4059000000000000L    # 100.0
        0x408f400000000000L    # 1000.0
        0x40c3880000000000L    # 10000.0
        0x40f86a0000000000L    # 100000.0
        0x412e848000000000L    # 1000000.0
        0x416312d000000000L    # 1.0E7
        0x4197d78400000000L    # 1.0E8
        0x41cdcd6500000000L    # 1.0E9
        0x4202a05f20000000L    # 1.0E10
        0x42374876e8000000L    # 1.0E11
        0x426d1a94a2000000L    # 1.0E12
        0x42a2309ce5400000L    # 1.0E13
        0x42d6bcc41e900000L    # 1.0E14
        0x430c6bf526340000L    # 1.0E15
        0x4341c37937e08000L    # 1.0E16
        0x4376345785d8a000L    # 1.0E17
        0x43abc16d674ec800L    # 1.0E18
        0x43e158e460913d00L    # 1.0E19
        0x4415af1d78b58c40L    # 1.0E20
        0x444b1ae4d6e2ef50L    # 1.0E21
        0x4480f0cf064dd592L    # 1.0E22
    .end array-data

    :array_1
    .array-data 8
        0x4341c37937e08000L    # 1.0E16
        0x4693b8b5b5056e17L    # 1.0E32
        0x4d384f03e93ff9f5L    # 1.0E64
        0x5a827748f9301d32L    # 1.0E128
        0x75154fdd7f73bf3cL    # 1.0E256
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static BASEDIGIT(I)C
    .locals 1
    .param p0, "digit"    # I

    .line 32
    const/16 v0, 0xa

    if-lt p0, v0, :cond_0

    add-int/lit8 v0, p0, 0x57

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p0, 0x30

    :goto_0
    int-to-char v0, v0

    return v0
.end method

.method static JS_dtoa(DIZI[ZLjava/lang/StringBuilder;)I
    .locals 59
    .param p0, "d"    # D
    .param p2, "mode"    # I
    .param p3, "biasUp"    # Z
    .param p4, "ndigits"    # I
    .param p5, "sign"    # [Z
    .param p6, "buf"    # Ljava/lang/StringBuilder;

    .line 458
    move/from16 v0, p2

    move-object/from16 v1, p6

    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 459
    .local v3, "be":[I
    new-array v4, v2, [I

    .line 463
    .local v4, "bbits":[I
    invoke-static/range {p0 .. p1}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v5

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    .line 465
    aput-boolean v2, p5, v6

    .line 467
    invoke-static/range {p0 .. p1}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v5

    const v7, 0x7fffffff

    and-int/2addr v5, v7

    move-wide/from16 v7, p0

    invoke-static {v7, v8, v5}, Lorg/mozilla/javascript/DToA;->setWord0(DI)D

    move-result-wide v7

    .end local p0    # "d":D
    .local v7, "d":D
    goto :goto_0

    .line 468
    .end local v7    # "d":D
    .restart local p0    # "d":D
    :cond_0
    move-wide/from16 v7, p0

    aput-boolean v6, p5, v6

    .line 470
    .end local p0    # "d":D
    .restart local v7    # "d":D
    :goto_0
    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v5

    const/high16 v9, 0x7ff00000

    and-int/2addr v5, v9

    const v10, 0xfffff

    if-ne v5, v9, :cond_2

    .line 472
    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v2

    and-int/2addr v2, v10

    if-nez v2, :cond_1

    const-string v2, "Infinity"

    goto :goto_1

    :cond_1
    const-string v2, "NaN"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    const/16 v2, 0x270f

    return v2

    .line 475
    :cond_2
    const-wide/16 v11, 0x0

    cmpl-double v5, v7, v11

    const/16 v9, 0x30

    if-nez v5, :cond_3

    .line 477
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 478
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 479
    return v2

    .line 482
    :cond_3
    invoke-static {v7, v8, v3, v4}, Lorg/mozilla/javascript/DToA;->d2b(D[I[I)Ljava/math/BigInteger;

    move-result-object v5

    .line 483
    .local v5, "b":Ljava/math/BigInteger;
    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v13

    ushr-int/lit8 v13, v13, 0x14

    and-int/lit16 v13, v13, 0x7ff

    move v14, v13

    .local v14, "i":I
    const/16 v15, 0x20

    if-eqz v13, :cond_4

    .line 484
    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v13

    and-int/2addr v13, v10

    const/high16 v16, 0x3ff00000    # 1.875f

    or-int v13, v13, v16

    invoke-static {v7, v8, v13}, Lorg/mozilla/javascript/DToA;->setWord0(DI)D

    move-result-wide v16

    .line 506
    .local v16, "d2":D
    add-int/lit16 v14, v14, -0x3ff

    .line 507
    const/4 v13, 0x0

    move-wide/from16 v18, v7

    move-wide/from16 v6, v16

    move-object/from16 v16, v3

    .local v13, "denorm":Z
    goto :goto_3

    .line 510
    .end local v13    # "denorm":Z
    .end local v16    # "d2":D
    :cond_4
    aget v13, v4, v6

    aget v16, v3, v6

    add-int v13, v13, v16

    add-int/lit16 v13, v13, 0x432

    .line 511
    .end local v14    # "i":I
    .local v13, "i":I
    if-le v13, v15, :cond_5

    .line 513
    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v14

    int-to-long v9, v14

    rsub-int/lit8 v14, v13, 0x40

    shl-long/2addr v9, v14

    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v14

    add-int/lit8 v16, v13, -0x20

    ushr-int v14, v14, v16

    move-object/from16 v16, v3

    .end local v3    # "be":[I
    .local v16, "be":[I
    int-to-long v2, v14

    or-long/2addr v2, v9

    goto :goto_2

    .line 514
    .end local v16    # "be":[I
    .restart local v3    # "be":[I
    :cond_5
    move-object/from16 v16, v3

    .end local v3    # "be":[I
    .restart local v16    # "be":[I
    invoke-static {v7, v8}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v2

    int-to-long v2, v2

    rsub-int/lit8 v9, v13, 0x20

    shl-long/2addr v2, v9

    :goto_2
    nop

    .line 517
    .local v2, "x":J
    long-to-double v9, v2

    move-wide/from16 v18, v7

    .end local v7    # "d":D
    .local v18, "d":D
    long-to-double v6, v2

    invoke-static {v6, v7}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v6

    const/high16 v7, 0x1f00000

    sub-int/2addr v6, v7

    invoke-static {v9, v10, v6}, Lorg/mozilla/javascript/DToA;->setWord0(DI)D

    move-result-wide v6

    .line 518
    .local v6, "d2":D
    add-int/lit16 v14, v13, -0x433

    .line 519
    .end local v13    # "i":I
    .restart local v14    # "i":I
    const/4 v13, 0x1

    .line 522
    .end local v2    # "x":J
    .local v13, "denorm":Z
    :goto_3
    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    sub-double v2, v6, v2

    const-wide v9, 0x3fd287a7636f4361L    # 0.289529654602168

    mul-double/2addr v2, v9

    const-wide v9, 0x3fc68a288b60c8b3L    # 0.1760912590558

    add-double/2addr v2, v9

    int-to-double v9, v14

    const-wide v20, 0x3fd34413509f79fbL    # 0.301029995663981

    mul-double v9, v9, v20

    add-double/2addr v2, v9

    .line 523
    .local v2, "ds":D
    double-to-int v9, v2

    .line 524
    .local v9, "k":I
    cmpg-double v10, v2, v11

    if-gez v10, :cond_6

    int-to-double v11, v9

    cmpl-double v10, v2, v11

    if-eqz v10, :cond_6

    add-int/lit8 v9, v9, -0x1

    .line 525
    :cond_6
    const/4 v10, 0x1

    .line 526
    .local v10, "k_check":Z
    if-ltz v9, :cond_8

    const/16 v11, 0x16

    if-gt v9, v11, :cond_8

    .line 527
    sget-object v11, Lorg/mozilla/javascript/DToA;->tens:[D

    aget-wide v22, v11, v9

    cmpg-double v11, v18, v22

    if-gez v11, :cond_7

    add-int/lit8 v9, v9, -0x1

    .line 528
    :cond_7
    const/4 v10, 0x0

    .line 532
    :cond_8
    const/4 v8, 0x0

    aget v11, v4, v8

    sub-int/2addr v11, v14

    const/4 v12, 0x1

    sub-int/2addr v11, v12

    .line 534
    .local v11, "j":I
    if-ltz v11, :cond_9

    .line 535
    const/4 v12, 0x0

    .line 536
    .local v12, "b2":I
    move/from16 v22, v11

    .local v22, "s2":I
    goto :goto_4

    .line 538
    .end local v12    # "b2":I
    .end local v22    # "s2":I
    :cond_9
    neg-int v12, v11

    .line 539
    .restart local v12    # "b2":I
    const/16 v22, 0x0

    .line 541
    .restart local v22    # "s2":I
    :goto_4
    if-ltz v9, :cond_a

    .line 542
    const/16 v23, 0x0

    .line 543
    .local v23, "b5":I
    move/from16 v24, v9

    .line 544
    .local v24, "s5":I
    add-int v22, v22, v9

    move/from16 v25, v24

    move/from16 v24, v23

    goto :goto_5

    .line 546
    .end local v23    # "b5":I
    .end local v24    # "s5":I
    :cond_a
    sub-int/2addr v12, v9

    .line 547
    neg-int v8, v9

    .line 548
    .local v8, "b5":I
    const/16 v24, 0x0

    move/from16 v25, v24

    move/from16 v24, v8

    .line 552
    .end local v8    # "b5":I
    .local v24, "b5":I
    .local v25, "s5":I
    :goto_5
    if-ltz v0, :cond_b

    const/16 v8, 0x9

    if-le v0, v8, :cond_c

    :cond_b
    const/4 v0, 0x0

    .line 553
    .end local p2    # "mode":I
    .local v0, "mode":I
    :cond_c
    const/4 v8, 0x1

    .line 554
    .local v8, "try_quick":Z
    const/4 v15, 0x5

    if-le v0, v15, :cond_d

    .line 555
    add-int/lit8 v0, v0, -0x4

    .line 556
    const/4 v8, 0x0

    move v15, v8

    goto :goto_6

    .line 554
    :cond_d
    move v15, v8

    .line 558
    .end local v8    # "try_quick":Z
    .local v15, "try_quick":Z
    :goto_6
    const/16 v27, 0x1

    .line 559
    .local v27, "leftright":Z
    const/4 v8, 0x0

    move/from16 v23, v8

    .local v23, "ilim1":I
    move/from16 v28, v8

    .line 560
    .local v28, "ilim":I
    packed-switch v0, :pswitch_data_0

    move/from16 v29, p4

    move/from16 v8, v28

    goto :goto_8

    .line 575
    :pswitch_0
    const/16 v27, 0x0

    .line 578
    :pswitch_1
    add-int v29, p4, v9

    const/16 v17, 0x1

    add-int/lit8 v14, v29, 0x1

    .line 579
    move/from16 v28, v14

    .line 580
    add-int/lit8 v23, v14, -0x1

    .line 581
    if-gtz v14, :cond_e

    const/4 v14, 0x1

    :cond_e
    move/from16 v29, p4

    move/from16 v8, v28

    goto :goto_8

    .line 568
    :pswitch_2
    const/16 v27, 0x0

    .line 571
    :pswitch_3
    if-gtz p4, :cond_f

    const/16 v29, 0x1

    .end local p4    # "ndigits":I
    .local v29, "ndigits":I
    goto :goto_7

    .end local v29    # "ndigits":I
    .restart local p4    # "ndigits":I
    :cond_f
    move/from16 v29, p4

    .line 572
    .end local p4    # "ndigits":I
    .restart local v29    # "ndigits":I
    :goto_7
    move/from16 v14, v29

    move/from16 v23, v29

    move/from16 v28, v29

    .line 573
    move/from16 v8, v28

    goto :goto_8

    .line 563
    .end local v29    # "ndigits":I
    .restart local p4    # "ndigits":I
    :pswitch_4
    const/16 v29, -0x1

    move/from16 v23, v29

    move/from16 v28, v29

    .line 564
    const/16 v14, 0x12

    .line 565
    const/16 v29, 0x0

    .line 566
    .end local p4    # "ndigits":I
    .restart local v29    # "ndigits":I
    move/from16 v8, v28

    .line 587
    .end local v28    # "ilim":I
    .local v8, "ilim":I
    :goto_8
    const/16 v28, 0x0

    .line 588
    .local v28, "fast_failed":Z
    move-wide/from16 v30, v2

    .end local v2    # "ds":D
    .local v30, "ds":D
    const/16 v2, 0xe

    const-wide/high16 v32, 0x4014000000000000L    # 5.0

    const-wide/16 v34, 0x30

    const-wide/high16 v36, 0x4024000000000000L    # 10.0

    if-ltz v8, :cond_29

    if-gt v8, v2, :cond_29

    if-eqz v15, :cond_29

    .line 592
    const/4 v14, 0x0

    .line 593
    move-wide/from16 v6, v18

    .line 594
    move/from16 v39, v9

    .line 595
    .local v39, "k0":I
    move/from16 v40, v8

    .line 596
    .local v40, "ilim0":I
    const/16 v41, 0x2

    .line 598
    .local v41, "ieps":I
    if-lez v9, :cond_13

    .line 599
    sget-object v42, Lorg/mozilla/javascript/DToA;->tens:[D

    and-int/lit8 v43, v9, 0xf

    aget-wide v30, v42, v43

    .line 600
    shr-int/lit8 v11, v9, 0x4

    .line 601
    and-int/lit8 v42, v11, 0x10

    if-eqz v42, :cond_10

    .line 603
    and-int/lit8 v11, v11, 0xf

    .line 604
    sget-object v42, Lorg/mozilla/javascript/DToA;->bigtens:[D

    const/16 v38, 0x4

    aget-wide v43, v42, v38

    div-double v18, v18, v43

    .line 605
    add-int/lit8 v41, v41, 0x1

    .line 607
    :cond_10
    :goto_9
    if-eqz v11, :cond_12

    .line 608
    and-int/lit8 v42, v11, 0x1

    if-eqz v42, :cond_11

    .line 609
    add-int/lit8 v41, v41, 0x1

    .line 610
    sget-object v42, Lorg/mozilla/javascript/DToA;->bigtens:[D

    aget-wide v43, v42, v14

    mul-double v30, v30, v43

    .line 607
    :cond_11
    shr-int/lit8 v11, v11, 0x1

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 612
    :cond_12
    div-double v18, v18, v30

    goto :goto_b

    .line 613
    :cond_13
    neg-int v2, v9

    move/from16 v43, v2

    .local v43, "j1":I
    if-eqz v2, :cond_16

    .line 614
    sget-object v2, Lorg/mozilla/javascript/DToA;->tens:[D

    and-int/lit8 v44, v43, 0xf

    aget-wide v44, v2, v44

    mul-double v18, v18, v44

    .line 615
    shr-int/lit8 v2, v43, 0x4

    .end local v11    # "j":I
    .local v2, "j":I
    :goto_a
    if-eqz v2, :cond_15

    .line 616
    and-int/lit8 v11, v2, 0x1

    if-eqz v11, :cond_14

    .line 617
    add-int/lit8 v41, v41, 0x1

    .line 618
    sget-object v11, Lorg/mozilla/javascript/DToA;->bigtens:[D

    aget-wide v44, v11, v14

    mul-double v18, v18, v44

    .line 615
    :cond_14
    shr-int/lit8 v2, v2, 0x1

    add-int/lit8 v14, v14, 0x1

    goto :goto_a

    :cond_15
    move v11, v2

    .line 622
    .end local v2    # "j":I
    .end local v43    # "j1":I
    .restart local v11    # "j":I
    :cond_16
    :goto_b
    if-eqz v10, :cond_18

    const-wide/high16 v43, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, v18, v43

    if-gez v2, :cond_18

    if-lez v8, :cond_18

    .line 623
    if-gtz v23, :cond_17

    const/16 v28, 0x1

    move v2, v8

    move/from16 v8, v41

    goto :goto_c

    .line 625
    :cond_17
    move/from16 v2, v23

    .line 626
    .end local v8    # "ilim":I
    .local v2, "ilim":I
    add-int/lit8 v9, v9, -0x1

    .line 627
    mul-double v18, v18, v36

    .line 628
    add-int/lit8 v41, v41, 0x1

    move/from16 v8, v41

    goto :goto_c

    .line 634
    .end local v2    # "ilim":I
    .restart local v8    # "ilim":I
    :cond_18
    move v2, v8

    move/from16 v8, v41

    .end local v41    # "ieps":I
    .restart local v2    # "ilim":I
    .local v8, "ieps":I
    :goto_c
    move-object/from16 v41, v4

    .end local v4    # "bbits":[I
    .local v41, "bbits":[I
    int-to-double v3, v8

    mul-double v3, v3, v18

    const-wide/high16 v44, 0x401c000000000000L    # 7.0

    add-double v3, v3, v44

    .line 635
    .local v3, "eps":D
    invoke-static {v3, v4}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v44

    const/high16 v45, 0x3400000

    move/from16 v46, v8

    .end local v8    # "ieps":I
    .local v46, "ieps":I
    sub-int v8, v44, v45

    invoke-static {v3, v4, v8}, Lorg/mozilla/javascript/DToA;->setWord0(DI)D

    move-result-wide v3

    .line 636
    if-nez v2, :cond_1b

    .line 637
    const/4 v8, 0x0

    move-object/from16 v44, v8

    .local v44, "mhi":Ljava/math/BigInteger;
    move-object/from16 v45, v8

    .line 638
    .local v45, "S":Ljava/math/BigInteger;
    sub-double v18, v18, v32

    .line 639
    cmpl-double v8, v18, v3

    if-lez v8, :cond_19

    .line 640
    const/16 v8, 0x31

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 641
    const/4 v8, 0x1

    add-int/2addr v9, v8

    .line 642
    add-int/lit8 v8, v9, 0x1

    return v8

    .line 644
    :cond_19
    move/from16 v48, v14

    move/from16 v47, v15

    .end local v14    # "i":I
    .end local v15    # "try_quick":Z
    .local v47, "try_quick":Z
    .local v48, "i":I
    neg-double v14, v3

    cmpg-double v8, v18, v14

    if-gez v8, :cond_1a

    .line 645
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 646
    const/16 v8, 0x30

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 647
    const/4 v8, 0x1

    return v8

    .line 649
    :cond_1a
    move/from16 v14, v46

    .end local v46    # "ieps":I
    .local v14, "ieps":I
    const/16 v28, 0x1

    goto :goto_d

    .line 636
    .end local v44    # "mhi":Ljava/math/BigInteger;
    .end local v45    # "S":Ljava/math/BigInteger;
    .end local v47    # "try_quick":Z
    .end local v48    # "i":I
    .local v14, "i":I
    .restart local v15    # "try_quick":Z
    .restart local v46    # "ieps":I
    :cond_1b
    move/from16 v48, v14

    move/from16 v47, v15

    move/from16 v14, v46

    .line 651
    .end local v15    # "try_quick":Z
    .end local v46    # "ieps":I
    .local v14, "ieps":I
    .restart local v47    # "try_quick":Z
    .restart local v48    # "i":I
    :goto_d
    if-nez v28, :cond_27

    .line 652
    const/4 v15, 0x1

    .line 653
    .end local v28    # "fast_failed":Z
    .local v15, "fast_failed":Z
    const-wide/high16 v44, 0x3fe0000000000000L    # 0.5

    if-eqz v27, :cond_21

    .line 657
    sget-object v28, Lorg/mozilla/javascript/DToA;->tens:[D

    add-int/lit8 v46, v2, -0x1

    aget-wide v49, v28, v46

    div-double v44, v44, v49

    sub-double v44, v44, v3

    .line 658
    .end local v3    # "eps":D
    .local v44, "eps":D
    const/4 v3, 0x0

    move/from16 p2, v9

    move-wide/from16 v8, v18

    move/from16 v18, v3

    move-wide/from16 v3, v44

    .line 659
    .end local v9    # "k":I
    .end local v44    # "eps":D
    .end local v48    # "i":I
    .restart local v3    # "eps":D
    .local v8, "d":D
    .local v18, "i":I
    .local p2, "k":I
    :goto_e
    move/from16 v49, v14

    move/from16 v50, v15

    .end local v14    # "ieps":I
    .end local v15    # "fast_failed":Z
    .local v49, "ieps":I
    .local v50, "fast_failed":Z
    double-to-long v14, v8

    .line 660
    .local v14, "L":J
    move/from16 v51, v10

    move/from16 v52, v11

    .end local v10    # "k_check":Z
    .end local v11    # "j":I
    .local v51, "k_check":Z
    .local v52, "j":I
    long-to-double v10, v14

    sub-double/2addr v8, v10

    .line 661
    add-long v10, v14, v34

    long-to-int v10, v10

    int-to-char v10, v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 662
    cmpg-double v10, v8, v3

    if-gez v10, :cond_1c

    .line 663
    add-int/lit8 v10, p2, 0x1

    return v10

    .line 665
    :cond_1c
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v10, v8

    cmpg-double v10, v10, v3

    if-gez v10, :cond_1f

    .line 669
    :goto_f
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    .line 670
    .local v10, "lastCh":C
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v17

    move-wide/from16 v44, v14

    .end local v14    # "L":J
    .local v44, "L":J
    add-int/lit8 v14, v17, -0x1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 671
    const/16 v11, 0x39

    if-eq v10, v11, :cond_1d

    move/from16 v11, p2

    goto :goto_10

    .line 672
    :cond_1d
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-nez v11, :cond_1e

    .line 673
    add-int/lit8 v11, p2, 0x1

    .line 674
    .end local p2    # "k":I
    .local v11, "k":I
    const/16 v10, 0x30

    .line 675
    nop

    .line 678
    :goto_10
    add-int/lit8 v14, v10, 0x1

    int-to-char v14, v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 679
    add-int/lit8 v14, v11, 0x1

    return v14

    .line 672
    .end local v11    # "k":I
    .restart local p2    # "k":I
    :cond_1e
    move-wide/from16 v14, v44

    goto :goto_f

    .line 681
    .end local v10    # "lastCh":C
    .end local v44    # "L":J
    .restart local v14    # "L":J
    :cond_1f
    move-wide/from16 v44, v14

    .end local v14    # "L":J
    .restart local v44    # "L":J
    add-int/lit8 v10, v18, 0x1

    .end local v18    # "i":I
    .local v10, "i":I
    if-lt v10, v2, :cond_20

    move-object/from16 v53, v5

    move-wide v14, v8

    move/from16 v54, v12

    move/from16 v28, v50

    goto/16 :goto_13

    .line 682
    :cond_20
    mul-double v3, v3, v36

    .line 683
    mul-double v8, v8, v36

    move/from16 v18, v10

    move/from16 v14, v49

    move/from16 v15, v50

    move/from16 v10, v51

    move/from16 v11, v52

    goto :goto_e

    .line 687
    .end local v8    # "d":D
    .end local v44    # "L":J
    .end local v49    # "ieps":I
    .end local v50    # "fast_failed":Z
    .end local v51    # "k_check":Z
    .end local v52    # "j":I
    .end local p2    # "k":I
    .restart local v9    # "k":I
    .local v10, "k_check":Z
    .local v11, "j":I
    .local v14, "ieps":I
    .restart local v15    # "fast_failed":Z
    .local v18, "d":D
    .restart local v48    # "i":I
    :cond_21
    move/from16 p2, v9

    move/from16 v51, v10

    move/from16 v52, v11

    move/from16 v49, v14

    move/from16 v50, v15

    .end local v9    # "k":I
    .end local v10    # "k_check":Z
    .end local v11    # "j":I
    .end local v14    # "ieps":I
    .end local v15    # "fast_failed":Z
    .restart local v49    # "ieps":I
    .restart local v50    # "fast_failed":Z
    .restart local v51    # "k_check":Z
    .restart local v52    # "j":I
    .restart local p2    # "k":I
    sget-object v8, Lorg/mozilla/javascript/DToA;->tens:[D

    add-int/lit8 v9, v2, -0x1

    aget-wide v9, v8, v9

    mul-double/2addr v9, v3

    .line 688
    .end local v3    # "eps":D
    .local v9, "eps":D
    const/4 v3, 0x1

    move-wide/from16 v14, v18

    .line 689
    .end local v18    # "d":D
    .end local v48    # "i":I
    .local v3, "i":I
    .local v14, "d":D
    :goto_11
    move-object/from16 v53, v5

    .end local v5    # "b":Ljava/math/BigInteger;
    .local v53, "b":Ljava/math/BigInteger;
    double-to-long v4, v14

    .line 690
    .local v4, "L":J
    move/from16 v54, v12

    .end local v12    # "b2":I
    .local v54, "b2":I
    long-to-double v11, v4

    sub-double/2addr v14, v11

    .line 691
    add-long v11, v4, v34

    long-to-int v8, v11

    int-to-char v8, v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 692
    if-ne v3, v2, :cond_26

    .line 693
    add-double v11, v9, v44

    cmpl-double v8, v14, v11

    if-lez v8, :cond_24

    .line 697
    :cond_22
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    const/4 v11, 0x1

    sub-int/2addr v8, v11

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v8

    .line 698
    .local v8, "lastCh":C
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    sub-int/2addr v12, v11

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 699
    const/16 v11, 0x39

    if-eq v8, v11, :cond_23

    move/from16 v11, p2

    goto :goto_12

    .line 700
    :cond_23
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-nez v11, :cond_22

    .line 701
    add-int/lit8 v11, p2, 0x1

    .line 702
    .end local p2    # "k":I
    .local v11, "k":I
    const/16 v8, 0x30

    .line 703
    nop

    .line 706
    :goto_12
    add-int/lit8 v12, v8, 0x1

    int-to-char v12, v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 707
    add-int/lit8 v12, v11, 0x1

    return v12

    .line 708
    .end local v8    # "lastCh":C
    .end local v11    # "k":I
    .restart local p2    # "k":I
    :cond_24
    sub-double v44, v44, v9

    cmpg-double v8, v14, v44

    if-gez v8, :cond_25

    .line 709
    invoke-static/range {p6 .. p6}, Lorg/mozilla/javascript/DToA;->stripTrailingZeroes(Ljava/lang/StringBuilder;)V

    .line 712
    add-int/lit8 v8, p2, 0x1

    return v8

    .line 708
    :cond_25
    move/from16 v28, v50

    move-wide/from16 v57, v9

    move v10, v3

    move-wide/from16 v3, v57

    goto :goto_13

    .line 688
    :cond_26
    add-int/lit8 v3, v3, 0x1

    mul-double v14, v14, v36

    move-object/from16 v5, v53

    move/from16 v12, v54

    goto :goto_11

    .line 651
    .end local v4    # "L":J
    .end local v49    # "ieps":I
    .end local v50    # "fast_failed":Z
    .end local v51    # "k_check":Z
    .end local v52    # "j":I
    .end local v53    # "b":Ljava/math/BigInteger;
    .end local v54    # "b2":I
    .end local p2    # "k":I
    .local v3, "eps":D
    .restart local v5    # "b":Ljava/math/BigInteger;
    .local v9, "k":I
    .restart local v10    # "k_check":Z
    .local v11, "j":I
    .restart local v12    # "b2":I
    .local v14, "ieps":I
    .restart local v18    # "d":D
    .restart local v28    # "fast_failed":Z
    .restart local v48    # "i":I
    :cond_27
    move-object/from16 v53, v5

    move/from16 p2, v9

    move/from16 v51, v10

    move/from16 v52, v11

    move/from16 v54, v12

    move/from16 v49, v14

    .end local v5    # "b":Ljava/math/BigInteger;
    .end local v9    # "k":I
    .end local v10    # "k_check":Z
    .end local v11    # "j":I
    .end local v12    # "b2":I
    .end local v14    # "ieps":I
    .restart local v49    # "ieps":I
    .restart local v51    # "k_check":Z
    .restart local v52    # "j":I
    .restart local v53    # "b":Ljava/math/BigInteger;
    .restart local v54    # "b2":I
    .restart local p2    # "k":I
    move-wide/from16 v14, v18

    move/from16 v10, v48

    .line 719
    .end local v18    # "d":D
    .end local v48    # "i":I
    .local v10, "i":I
    .local v14, "d":D
    :goto_13
    if-eqz v28, :cond_28

    .line 720
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 721
    move-wide v8, v6

    .line 722
    .end local v14    # "d":D
    .local v8, "d":D
    move/from16 v11, v39

    .line 723
    .end local p2    # "k":I
    .local v11, "k":I
    move/from16 v2, v40

    move v4, v2

    move-wide v14, v8

    move v9, v11

    move-wide/from16 v2, v30

    move/from16 v11, v52

    goto :goto_14

    .line 719
    .end local v8    # "d":D
    .end local v11    # "k":I
    .restart local v14    # "d":D
    .restart local p2    # "k":I
    :cond_28
    move/from16 v9, p2

    move v4, v2

    move-wide/from16 v2, v30

    move/from16 v11, v52

    goto :goto_14

    .line 588
    .end local v2    # "ilim":I
    .end local v3    # "eps":D
    .end local v39    # "k0":I
    .end local v40    # "ilim0":I
    .end local v41    # "bbits":[I
    .end local v47    # "try_quick":Z
    .end local v49    # "ieps":I
    .end local v51    # "k_check":Z
    .end local v52    # "j":I
    .end local v53    # "b":Ljava/math/BigInteger;
    .end local v54    # "b2":I
    .end local p2    # "k":I
    .local v4, "bbits":[I
    .restart local v5    # "b":Ljava/math/BigInteger;
    .local v8, "ilim":I
    .restart local v9    # "k":I
    .local v10, "k_check":Z
    .local v11, "j":I
    .restart local v12    # "b2":I
    .local v14, "i":I
    .local v15, "try_quick":Z
    .restart local v18    # "d":D
    :cond_29
    move-object/from16 v41, v4

    move-object/from16 v53, v5

    move/from16 v51, v10

    move/from16 v54, v12

    move/from16 v47, v15

    .line 729
    .end local v4    # "bbits":[I
    .end local v5    # "b":Ljava/math/BigInteger;
    .end local v10    # "k_check":Z
    .end local v12    # "b2":I
    .end local v15    # "try_quick":Z
    .restart local v41    # "bbits":[I
    .restart local v47    # "try_quick":Z
    .restart local v51    # "k_check":Z
    .restart local v53    # "b":Ljava/math/BigInteger;
    .restart local v54    # "b2":I
    move v4, v8

    move v10, v14

    move-wide/from16 v14, v18

    move-wide/from16 v2, v30

    .end local v8    # "ilim":I
    .end local v18    # "d":D
    .end local v30    # "ds":D
    .local v2, "ds":D
    .local v4, "ilim":I
    .local v10, "i":I
    .local v14, "d":D
    :goto_14
    const/4 v5, 0x0

    aget v12, v16, v5

    const-wide/16 v18, 0x1

    if-ltz v12, :cond_32

    const/16 v5, 0xe

    if-gt v9, v5, :cond_32

    .line 731
    sget-object v5, Lorg/mozilla/javascript/DToA;->tens:[D

    aget-wide v30, v5, v9

    .line 732
    .end local v2    # "ds":D
    .restart local v30    # "ds":D
    if-gez v29, :cond_2c

    if-gtz v4, :cond_2c

    .line 733
    const/4 v2, 0x0

    move-object v3, v2

    .line 734
    .local v2, "S":Ljava/math/BigInteger;
    .local v3, "mhi":Ljava/math/BigInteger;
    if-ltz v4, :cond_2b

    mul-double v18, v30, v32

    cmpg-double v5, v14, v18

    if-ltz v5, :cond_2b

    if-nez p3, :cond_2a

    mul-double v32, v32, v30

    cmpl-double v5, v14, v32

    if-nez v5, :cond_2a

    goto :goto_15

    .line 739
    :cond_2a
    const/16 v5, 0x31

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 740
    const/4 v5, 0x1

    add-int/2addr v9, v5

    .line 741
    add-int/lit8 v5, v9, 0x1

    return v5

    .line 735
    :cond_2b
    :goto_15
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 736
    const/16 v5, 0x30

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 737
    const/4 v5, 0x1

    return v5

    .line 743
    .end local v2    # "S":Ljava/math/BigInteger;
    .end local v3    # "mhi":Ljava/math/BigInteger;
    :cond_2c
    const/4 v2, 0x1

    .line 744
    .end local v10    # "i":I
    .local v2, "i":I
    :goto_16
    move-wide/from16 v32, v6

    .end local v6    # "d2":D
    .local v32, "d2":D
    div-double v5, v14, v30

    double-to-long v5, v5

    .line 745
    .local v5, "L":J
    long-to-double v7, v5

    mul-double v7, v7, v30

    sub-double/2addr v14, v7

    .line 746
    add-long v7, v5, v34

    long-to-int v3, v7

    int-to-char v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 747
    if-ne v2, v4, :cond_2f

    .line 748
    add-double v7, v14, v14

    .line 749
    .end local v14    # "d":D
    .restart local v7    # "d":D
    cmpl-double v3, v7, v30

    if-gtz v3, :cond_2d

    cmpl-double v3, v7, v30

    if-nez v3, :cond_30

    and-long v14, v5, v18

    const-wide/16 v18, 0x0

    cmp-long v3, v14, v18

    if-nez v3, :cond_2d

    if-eqz p3, :cond_30

    .line 760
    :cond_2d
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/4 v10, 0x1

    sub-int/2addr v3, v10

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    .line 761
    .local v3, "lastCh":C
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    sub-int/2addr v12, v10

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 762
    const/16 v10, 0x39

    if-eq v3, v10, :cond_2e

    goto :goto_17

    .line 763
    :cond_2e
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-nez v10, :cond_2d

    .line 764
    add-int/lit8 v9, v9, 0x1

    .line 765
    const/16 v3, 0x30

    .line 766
    nop

    .line 769
    :goto_17
    add-int/lit8 v10, v3, 0x1

    int-to-char v10, v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 770
    .end local v3    # "lastCh":C
    goto :goto_18

    .line 773
    .end local v7    # "d":D
    .restart local v14    # "d":D
    :cond_2f
    mul-double v14, v14, v36

    .line 774
    const-wide/16 v20, 0x0

    cmpl-double v3, v14, v20

    if-nez v3, :cond_31

    move-wide v7, v14

    .line 776
    .end local v14    # "d":D
    .restart local v7    # "d":D
    :cond_30
    :goto_18
    add-int/lit8 v3, v9, 0x1

    return v3

    .line 743
    .end local v7    # "d":D
    .restart local v14    # "d":D
    :cond_31
    add-int/lit8 v2, v2, 0x1

    move-wide/from16 v6, v32

    goto :goto_16

    .line 729
    .end local v5    # "L":J
    .end local v30    # "ds":D
    .end local v32    # "d2":D
    .local v2, "ds":D
    .restart local v6    # "d2":D
    .restart local v10    # "i":I
    :cond_32
    move-wide/from16 v32, v6

    .line 779
    .end local v6    # "d2":D
    .restart local v32    # "d2":D
    move/from16 v5, v54

    .line 780
    .local v5, "m2":I
    move/from16 v6, v24

    .line 781
    .local v6, "m5":I
    const/4 v7, 0x0

    move-object v12, v7

    .line 782
    .local v7, "mhi":Ljava/math/BigInteger;
    .local v12, "mlo":Ljava/math/BigInteger;
    const/4 v8, 0x2

    if-eqz v27, :cond_37

    .line 783
    if-ge v0, v8, :cond_34

    .line 784
    if-eqz v13, :cond_33

    const/16 v20, 0x0

    aget v8, v16, v20

    add-int/lit16 v8, v8, 0x433

    goto :goto_19

    :cond_33
    const/16 v20, 0x0

    aget v8, v41, v20

    rsub-int/lit8 v8, v8, 0x36

    :goto_19
    move v10, v8

    .end local v10    # "i":I
    .local v8, "i":I
    goto :goto_1b

    .line 788
    .end local v8    # "i":I
    .restart local v10    # "i":I
    :cond_34
    add-int/lit8 v8, v4, -0x1

    .line 789
    .end local v11    # "j":I
    .local v8, "j":I
    if-lt v6, v8, :cond_35

    sub-int/2addr v6, v8

    goto :goto_1a

    .line 791
    :cond_35
    sub-int v11, v8, v6

    move v8, v11

    add-int v25, v25, v11

    .line 792
    add-int v24, v24, v8

    .line 793
    const/4 v6, 0x0

    .line 795
    :goto_1a
    move v10, v4

    if-gez v4, :cond_36

    .line 796
    sub-int/2addr v5, v10

    .line 797
    const/4 v10, 0x0

    move v11, v8

    goto :goto_1b

    .line 795
    :cond_36
    move v11, v8

    .line 801
    .end local v8    # "j":I
    .restart local v11    # "j":I
    :goto_1b
    add-int v8, v54, v10

    .line 802
    .end local v54    # "b2":I
    .local v8, "b2":I
    add-int v22, v22, v10

    .line 803
    invoke-static/range {v18 .. v19}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v7

    move/from16 v54, v8

    move/from16 v8, v22

    move-wide/from16 v21, v2

    move/from16 v2, v24

    move/from16 v3, v25

    goto :goto_1c

    .line 782
    .end local v8    # "b2":I
    .restart local v54    # "b2":I
    :cond_37
    move/from16 v8, v22

    move-wide/from16 v21, v2

    move/from16 v2, v24

    move/from16 v3, v25

    .line 809
    .end local v22    # "s2":I
    .end local v24    # "b5":I
    .end local v25    # "s5":I
    .local v2, "b5":I
    .local v3, "s5":I
    .local v8, "s2":I
    .local v21, "ds":D
    :goto_1c
    if-lez v5, :cond_39

    if-lez v8, :cond_39

    .line 810
    if-ge v5, v8, :cond_38

    move/from16 v24, v5

    goto :goto_1d

    :cond_38
    move/from16 v24, v8

    :goto_1d
    move/from16 v10, v24

    .line 811
    sub-int v54, v54, v10

    .line 812
    sub-int/2addr v5, v10

    .line 813
    sub-int/2addr v8, v10

    .line 817
    :cond_39
    if-lez v2, :cond_3c

    .line 818
    if-eqz v27, :cond_3b

    .line 819
    if-lez v6, :cond_3a

    .line 820
    invoke-static {v7, v6}, Lorg/mozilla/javascript/DToA;->pow5mult(Ljava/math/BigInteger;I)Ljava/math/BigInteger;

    move-result-object v7

    .line 821
    move/from16 p4, v4

    move-object/from16 v4, v53

    .end local v53    # "b":Ljava/math/BigInteger;
    .local v4, "b":Ljava/math/BigInteger;
    .local p4, "ilim":I
    invoke-virtual {v7, v4}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v24

    .line 822
    .local v24, "b1":Ljava/math/BigInteger;
    move-object/from16 v4, v24

    goto :goto_1e

    .line 819
    .end local v24    # "b1":Ljava/math/BigInteger;
    .end local p4    # "ilim":I
    .local v4, "ilim":I
    .restart local v53    # "b":Ljava/math/BigInteger;
    :cond_3a
    move/from16 p4, v4

    move-object/from16 v4, v53

    .line 824
    .end local v53    # "b":Ljava/math/BigInteger;
    .local v4, "b":Ljava/math/BigInteger;
    .restart local p4    # "ilim":I
    :goto_1e
    sub-int v24, v2, v6

    move/from16 v11, v24

    if-eqz v24, :cond_3d

    invoke-static {v4, v11}, Lorg/mozilla/javascript/DToA;->pow5mult(Ljava/math/BigInteger;I)Ljava/math/BigInteger;

    move-result-object v4

    goto :goto_1f

    .line 825
    .end local p4    # "ilim":I
    .local v4, "ilim":I
    .restart local v53    # "b":Ljava/math/BigInteger;
    :cond_3b
    move/from16 p4, v4

    move-object/from16 v4, v53

    .end local v53    # "b":Ljava/math/BigInteger;
    .local v4, "b":Ljava/math/BigInteger;
    .restart local p4    # "ilim":I
    invoke-static {v4, v2}, Lorg/mozilla/javascript/DToA;->pow5mult(Ljava/math/BigInteger;I)Ljava/math/BigInteger;

    move-result-object v4

    goto :goto_1f

    .line 817
    .end local p4    # "ilim":I
    .local v4, "ilim":I
    .restart local v53    # "b":Ljava/math/BigInteger;
    :cond_3c
    move/from16 p4, v4

    move-object/from16 v4, v53

    .line 830
    .end local v53    # "b":Ljava/math/BigInteger;
    .local v4, "b":Ljava/math/BigInteger;
    .restart local p4    # "ilim":I
    :cond_3d
    :goto_1f
    move/from16 v24, v2

    .end local v2    # "b5":I
    .local v24, "b5":I
    invoke-static/range {v18 .. v19}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v2

    .line 831
    .local v2, "S":Ljava/math/BigInteger;
    if-lez v3, :cond_3e

    invoke-static {v2, v3}, Lorg/mozilla/javascript/DToA;->pow5mult(Ljava/math/BigInteger;I)Ljava/math/BigInteger;

    move-result-object v2

    .line 836
    :cond_3e
    const/16 v18, 0x0

    .line 837
    .local v18, "spec_case":Z
    move/from16 v19, v6

    const/4 v6, 0x2

    .end local v6    # "m5":I
    .local v19, "m5":I
    if-ge v0, v6, :cond_3f

    .line 838
    invoke-static {v14, v15}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v6

    if-nez v6, :cond_3f

    .line 839
    invoke-static {v14, v15}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v6

    const v25, 0xfffff

    and-int v6, v6, v25

    if-nez v6, :cond_3f

    .line 840
    invoke-static {v14, v15}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v6

    const/high16 v25, 0x7fe00000

    and-int v6, v6, v25

    if-eqz v6, :cond_3f

    .line 843
    add-int/lit8 v54, v54, 0x1

    .line 844
    add-int/lit8 v8, v8, 0x1

    .line 845
    const/16 v18, 0x1

    .line 856
    :cond_3f
    invoke-virtual {v2}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v6

    .line 857
    .local v6, "S_bytes":[B
    const/16 v25, 0x0

    .line 858
    .local v25, "S_hiWord":I
    const/16 v30, 0x0

    move/from16 p0, v10

    move/from16 v10, v30

    .local v10, "idx":I
    .local p0, "i":I
    :goto_20
    move/from16 v30, v11

    const/4 v11, 0x4

    .end local v11    # "j":I
    .local v30, "j":I
    if-ge v10, v11, :cond_41

    .line 859
    shl-int/lit8 v11, v25, 0x8

    .line 860
    .end local v25    # "S_hiWord":I
    .local v11, "S_hiWord":I
    move-object/from16 v31, v12

    .end local v12    # "mlo":Ljava/math/BigInteger;
    .local v31, "mlo":Ljava/math/BigInteger;
    array-length v12, v6

    if-ge v10, v12, :cond_40

    aget-byte v12, v6, v10

    and-int/lit16 v12, v12, 0xff

    or-int/2addr v11, v12

    :cond_40
    move/from16 v25, v11

    .line 858
    .end local v11    # "S_hiWord":I
    .restart local v25    # "S_hiWord":I
    add-int/lit8 v10, v10, 0x1

    move/from16 v11, v30

    move-object/from16 v12, v31

    goto :goto_20

    .end local v31    # "mlo":Ljava/math/BigInteger;
    .restart local v12    # "mlo":Ljava/math/BigInteger;
    :cond_41
    move-object/from16 v31, v12

    .line 862
    .end local v10    # "idx":I
    .end local v12    # "mlo":Ljava/math/BigInteger;
    .restart local v31    # "mlo":Ljava/math/BigInteger;
    if-eqz v3, :cond_42

    invoke-static/range {v25 .. v25}, Lorg/mozilla/javascript/DToA;->hi0bits(I)I

    move-result v10

    const/16 v11, 0x20

    rsub-int/lit8 v10, v10, 0x20

    goto :goto_21

    :cond_42
    const/4 v10, 0x1

    :goto_21
    add-int/2addr v10, v8

    and-int/lit8 v10, v10, 0x1f

    move v11, v10

    .end local p0    # "i":I
    .local v11, "i":I
    if-eqz v10, :cond_43

    rsub-int/lit8 v11, v11, 0x20

    .line 864
    :cond_43
    const/4 v10, 0x4

    if-le v11, v10, :cond_44

    .line 865
    add-int/lit8 v11, v11, -0x4

    .line 866
    add-int v54, v54, v11

    .line 867
    add-int/2addr v5, v11

    .line 868
    add-int/2addr v8, v11

    move v10, v8

    move/from16 v12, v54

    goto :goto_22

    .line 869
    :cond_44
    const/4 v10, 0x4

    if-ge v11, v10, :cond_45

    .line 870
    add-int/lit8 v11, v11, 0x1c

    .line 871
    add-int v54, v54, v11

    .line 872
    add-int/2addr v5, v11

    .line 873
    add-int/2addr v8, v11

    move v10, v8

    move/from16 v12, v54

    goto :goto_22

    .line 869
    :cond_45
    move v10, v8

    move/from16 v12, v54

    .line 876
    .end local v8    # "s2":I
    .end local v54    # "b2":I
    .local v10, "s2":I
    .local v12, "b2":I
    :goto_22
    if-lez v12, :cond_46

    invoke-virtual {v4, v12}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v4

    .line 877
    :cond_46
    if-lez v10, :cond_47

    invoke-virtual {v2, v10}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v2

    .line 880
    :cond_47
    const-wide/16 v34, 0xa

    if-eqz v51, :cond_49

    .line 881
    invoke-virtual {v4, v2}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v8

    if-gez v8, :cond_49

    .line 882
    add-int/lit8 v9, v9, -0x1

    .line 883
    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    .line 884
    if-eqz v27, :cond_48

    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v7

    .line 885
    :cond_48
    move/from16 v8, v23

    move/from16 v26, v9

    move-object v9, v7

    move-object v7, v4

    move v4, v8

    .end local p4    # "ilim":I
    .local v8, "ilim":I
    goto :goto_23

    .line 890
    .end local v8    # "ilim":I
    .restart local p4    # "ilim":I
    :cond_49
    move/from16 v26, v9

    move-object v9, v7

    move-object v7, v4

    move/from16 v4, p4

    .end local p4    # "ilim":I
    .local v4, "ilim":I
    .local v7, "b":Ljava/math/BigInteger;
    .local v9, "mhi":Ljava/math/BigInteger;
    .local v26, "k":I
    :goto_23
    if-gtz v4, :cond_4c

    const/4 v8, 0x2

    if-le v0, v8, :cond_4c

    .line 893
    if-ltz v4, :cond_4b

    .line 894
    const-wide/16 v34, 0x5

    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    move-object v2, v8

    invoke-virtual {v7, v8}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v8

    move v11, v8

    if-ltz v8, :cond_4b

    if-nez v11, :cond_4a

    if-nez p3, :cond_4a

    goto :goto_24

    .line 907
    :cond_4a
    const/16 v8, 0x31

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 908
    const/4 v8, 0x1

    add-int/lit8 v26, v26, 0x1

    .line 909
    add-int/lit8 v8, v26, 0x1

    return v8

    .line 901
    :cond_4b
    :goto_24
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 902
    const/16 v8, 0x30

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 903
    const/4 v8, 0x1

    return v8

    .line 911
    :cond_4c
    if-eqz v27, :cond_62

    .line 912
    if-lez v5, :cond_4d

    invoke-virtual {v9, v5}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v9

    .line 918
    :cond_4d
    move-object/from16 v20, v9

    .line 919
    .end local v31    # "mlo":Ljava/math/BigInteger;
    .local v20, "mlo":Ljava/math/BigInteger;
    if-eqz v18, :cond_4e

    .line 920
    move-object/from16 v9, v20

    .line 921
    const/4 v8, 0x1

    invoke-virtual {v9, v8}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v9

    goto :goto_25

    .line 919
    :cond_4e
    const/4 v8, 0x1

    .line 926
    :goto_25
    const/4 v11, 0x1

    move/from16 v55, v11

    move-object/from16 v56, v20

    move/from16 v11, v30

    .line 927
    .end local v20    # "mlo":Ljava/math/BigInteger;
    .end local v30    # "j":I
    .local v11, "j":I
    .local v55, "i":I
    .local v56, "mlo":Ljava/math/BigInteger;
    :goto_26
    invoke-virtual {v7, v2}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v20

    .line 928
    .local v20, "divResult":[Ljava/math/BigInteger;
    aget-object v7, v20, v8

    .line 929
    const/4 v8, 0x0

    aget-object v30, v20, v8

    invoke-virtual/range {v30 .. v30}, Ljava/math/BigInteger;->intValue()I

    move-result v30

    const/16 v31, 0x30

    add-int/lit8 v8, v30, 0x30

    int-to-char v8, v8

    .line 933
    .local v8, "dig":C
    move/from16 p0, v3

    move-object/from16 v3, v56

    .end local v56    # "mlo":Ljava/math/BigInteger;
    .local v3, "mlo":Ljava/math/BigInteger;
    .local p0, "s5":I
    invoke-virtual {v7, v3}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v11

    .line 935
    move/from16 p4, v5

    .end local v5    # "m2":I
    .local p4, "m2":I
    invoke-virtual {v2, v9}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v5

    .line 936
    .local v5, "delta":Ljava/math/BigInteger;
    invoke-virtual {v5}, Ljava/math/BigInteger;->signum()I

    move-result v30

    if-gtz v30, :cond_4f

    const/16 v30, 0x1

    goto :goto_27

    :cond_4f
    invoke-virtual {v7, v5}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v30

    .line 938
    .local v30, "j1":I
    :goto_27
    if-nez v30, :cond_53

    if-nez v0, :cond_53

    invoke-static {v14, v15}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v31

    const/16 v17, 0x1

    and-int/lit8 v31, v31, 0x1

    if-nez v31, :cond_53

    .line 939
    move-object/from16 v31, v5

    const/16 v5, 0x39

    .end local v5    # "delta":Ljava/math/BigInteger;
    .local v31, "delta":Ljava/math/BigInteger;
    if-ne v8, v5, :cond_51

    .line 940
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 941
    invoke-static/range {p6 .. p6}, Lorg/mozilla/javascript/DToA;->roundOff(Ljava/lang/StringBuilder;)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 942
    add-int/lit8 v26, v26, 0x1

    .line 943
    const/16 v5, 0x31

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 945
    :cond_50
    add-int/lit8 v5, v26, 0x1

    return v5

    .line 948
    :cond_51
    if-lez v11, :cond_52

    add-int/lit8 v5, v8, 0x1

    int-to-char v8, v5

    .line 949
    :cond_52
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 950
    add-int/lit8 v5, v26, 0x1

    return v5

    .line 938
    .end local v31    # "delta":Ljava/math/BigInteger;
    .restart local v5    # "delta":Ljava/math/BigInteger;
    :cond_53
    move-object/from16 v31, v5

    .line 952
    .end local v5    # "delta":Ljava/math/BigInteger;
    .restart local v31    # "delta":Ljava/math/BigInteger;
    if-ltz v11, :cond_5a

    if-nez v11, :cond_54

    if-nez v0, :cond_54

    invoke-static {v14, v15}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v5

    const/16 v17, 0x1

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_54

    move/from16 v36, v0

    move/from16 v5, v55

    goto/16 :goto_29

    .line 972
    :cond_54
    if-lez v30, :cond_57

    .line 973
    const/16 v5, 0x39

    if-ne v8, v5, :cond_56

    .line 978
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 979
    invoke-static/range {p6 .. p6}, Lorg/mozilla/javascript/DToA;->roundOff(Ljava/lang/StringBuilder;)Z

    move-result v5

    if-eqz v5, :cond_55

    .line 980
    add-int/lit8 v26, v26, 0x1

    .line 981
    const/16 v5, 0x31

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 983
    :cond_55
    add-int/lit8 v5, v26, 0x1

    return v5

    .line 985
    :cond_56
    add-int/lit8 v5, v8, 0x1

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 986
    add-int/lit8 v5, v26, 0x1

    return v5

    .line 988
    :cond_57
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 989
    move/from16 v5, v55

    .end local v55    # "i":I
    .local v5, "i":I
    if-ne v5, v4, :cond_58

    move/from16 v36, v0

    move-object/from16 v31, v3

    move/from16 v55, v5

    goto/16 :goto_2d

    .line 990
    :cond_58
    move/from16 v36, v0

    .end local v0    # "mode":I
    .local v36, "mode":I
    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v7

    .line 991
    if-ne v3, v9, :cond_59

    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    move-object v9, v0

    move-object/from16 v56, v0

    .end local v3    # "mlo":Ljava/math/BigInteger;
    .local v0, "mlo":Ljava/math/BigInteger;
    goto :goto_28

    .line 993
    .end local v0    # "mlo":Ljava/math/BigInteger;
    .restart local v3    # "mlo":Ljava/math/BigInteger;
    :cond_59
    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 994
    .end local v3    # "mlo":Ljava/math/BigInteger;
    .restart local v0    # "mlo":Ljava/math/BigInteger;
    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    move-object/from16 v56, v0

    move-object v9, v3

    .line 926
    .end local v0    # "mlo":Ljava/math/BigInteger;
    .end local v20    # "divResult":[Ljava/math/BigInteger;
    .restart local v56    # "mlo":Ljava/math/BigInteger;
    :goto_28
    add-int/lit8 v55, v5, 0x1

    move/from16 v3, p0

    move/from16 v5, p4

    move/from16 v0, v36

    const/4 v8, 0x1

    .end local v5    # "i":I
    .restart local v55    # "i":I
    goto/16 :goto_26

    .line 952
    .end local v36    # "mode":I
    .end local v56    # "mlo":Ljava/math/BigInteger;
    .local v0, "mode":I
    .restart local v3    # "mlo":Ljava/math/BigInteger;
    .restart local v20    # "divResult":[Ljava/math/BigInteger;
    :cond_5a
    move/from16 v36, v0

    move/from16 v5, v55

    .line 953
    .end local v0    # "mode":I
    .end local v55    # "i":I
    .restart local v5    # "i":I
    .restart local v36    # "mode":I
    :goto_29
    if-lez v30, :cond_60

    .line 956
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v7

    .line 957
    invoke-virtual {v7, v2}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v30

    .line 958
    if-gtz v30, :cond_5c

    if-nez v30, :cond_5b

    move-object/from16 v17, v3

    .end local v3    # "mlo":Ljava/math/BigInteger;
    .local v17, "mlo":Ljava/math/BigInteger;
    and-int/lit8 v3, v8, 0x1

    if-eq v3, v0, :cond_5d

    if-eqz p3, :cond_61

    goto :goto_2a

    .end local v17    # "mlo":Ljava/math/BigInteger;
    .restart local v3    # "mlo":Ljava/math/BigInteger;
    :cond_5b
    move-object/from16 v17, v3

    .end local v3    # "mlo":Ljava/math/BigInteger;
    .restart local v17    # "mlo":Ljava/math/BigInteger;
    goto :goto_2b

    .end local v17    # "mlo":Ljava/math/BigInteger;
    .restart local v3    # "mlo":Ljava/math/BigInteger;
    :cond_5c
    move-object/from16 v17, v3

    .end local v3    # "mlo":Ljava/math/BigInteger;
    .restart local v17    # "mlo":Ljava/math/BigInteger;
    :cond_5d
    :goto_2a
    add-int/lit8 v0, v8, 0x1

    int-to-char v0, v0

    const/16 v3, 0x39

    .end local v8    # "dig":C
    .local v0, "dig":C
    if-ne v8, v3, :cond_5f

    .line 960
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 961
    invoke-static/range {p6 .. p6}, Lorg/mozilla/javascript/DToA;->roundOff(Ljava/lang/StringBuilder;)Z

    move-result v3

    if-eqz v3, :cond_5e

    .line 962
    add-int/lit8 v26, v26, 0x1

    .line 963
    const/16 v3, 0x31

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 965
    :cond_5e
    add-int/lit8 v3, v26, 0x1

    return v3

    .line 958
    :cond_5f
    move v8, v0

    goto :goto_2b

    .line 953
    .end local v0    # "dig":C
    .end local v17    # "mlo":Ljava/math/BigInteger;
    .restart local v3    # "mlo":Ljava/math/BigInteger;
    .restart local v8    # "dig":C
    :cond_60
    move-object/from16 v17, v3

    .line 969
    .end local v3    # "mlo":Ljava/math/BigInteger;
    .restart local v17    # "mlo":Ljava/math/BigInteger;
    :cond_61
    :goto_2b
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 970
    add-int/lit8 v0, v26, 0x1

    return v0

    .line 998
    .end local v8    # "dig":C
    .end local v17    # "mlo":Ljava/math/BigInteger;
    .end local v20    # "divResult":[Ljava/math/BigInteger;
    .end local v36    # "mode":I
    .end local p0    # "s5":I
    .end local p4    # "m2":I
    .local v0, "mode":I
    .local v3, "s5":I
    .local v5, "m2":I
    .local v11, "i":I
    .local v30, "j":I
    .local v31, "mlo":Ljava/math/BigInteger;
    :cond_62
    move/from16 v36, v0

    move/from16 p0, v3

    move/from16 p4, v5

    .end local v0    # "mode":I
    .end local v3    # "s5":I
    .end local v5    # "m2":I
    .restart local v36    # "mode":I
    .restart local p0    # "s5":I
    .restart local p4    # "m2":I
    const/4 v0, 0x1

    .line 1000
    .end local v11    # "i":I
    .local v0, "i":I
    :goto_2c
    invoke-virtual {v7, v2}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v3

    .line 1001
    .local v3, "divResult":[Ljava/math/BigInteger;
    const/4 v5, 0x1

    aget-object v7, v3, v5

    .line 1002
    const/4 v5, 0x0

    aget-object v8, v3, v5

    invoke-virtual {v8}, Ljava/math/BigInteger;->intValue()I

    move-result v8

    const/16 v11, 0x30

    add-int/2addr v8, v11

    int-to-char v8, v8

    .line 1003
    .restart local v8    # "dig":C
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1004
    if-lt v0, v4, :cond_66

    move/from16 v55, v0

    move/from16 v11, v30

    .line 1010
    .end local v0    # "i":I
    .end local v3    # "divResult":[Ljava/math/BigInteger;
    .end local v30    # "j":I
    .local v11, "j":I
    .restart local v55    # "i":I
    :goto_2d
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v3

    .line 1011
    .end local v7    # "b":Ljava/math/BigInteger;
    .local v3, "b":Ljava/math/BigInteger;
    invoke-virtual {v3, v2}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v5

    .line 1012
    .end local v11    # "j":I
    .local v5, "j":I
    if-gtz v5, :cond_64

    if-nez v5, :cond_63

    and-int/lit8 v7, v8, 0x1

    if-eq v7, v0, :cond_64

    if-eqz p3, :cond_63

    goto :goto_2e

    .line 1027
    :cond_63
    invoke-static/range {p6 .. p6}, Lorg/mozilla/javascript/DToA;->stripTrailingZeroes(Ljava/lang/StringBuilder;)V

    goto :goto_2f

    .line 1021
    :cond_64
    :goto_2e
    invoke-static/range {p6 .. p6}, Lorg/mozilla/javascript/DToA;->roundOff(Ljava/lang/StringBuilder;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 1022
    const/16 v17, 0x1

    add-int/lit8 v26, v26, 0x1

    .line 1023
    const/16 v0, 0x31

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1024
    add-int/lit8 v0, v26, 0x1

    return v0

    .line 1041
    :cond_65
    :goto_2f
    add-int/lit8 v0, v26, 0x1

    return v0

    .line 1005
    .end local v5    # "j":I
    .end local v55    # "i":I
    .restart local v0    # "i":I
    .local v3, "divResult":[Ljava/math/BigInteger;
    .restart local v7    # "b":Ljava/math/BigInteger;
    .restart local v30    # "j":I
    :cond_66
    const/16 v17, 0x1

    const/16 v20, 0x31

    invoke-static/range {v34 .. v35}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v7

    .line 998
    .end local v3    # "divResult":[Ljava/math/BigInteger;
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method

.method static JS_dtobasestr(ID)Ljava/lang/String;
    .locals 35
    .param p0, "base"    # I
    .param p1, "d"    # D

    .line 192
    move/from16 v0, p0

    move-wide/from16 v1, p1

    const/4 v3, 0x2

    if-gt v3, v0, :cond_18

    const/16 v3, 0x24

    if-gt v0, v3, :cond_18

    .line 195
    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 196
    const-string v3, "NaN"

    return-object v3

    .line 197
    :cond_0
    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_2

    .line 198
    cmpl-double v3, v1, v4

    if-lez v3, :cond_1

    const-string v3, "Infinity"

    goto :goto_0

    :cond_1
    const-string v3, "-Infinity"

    :goto_0
    return-object v3

    .line 199
    :cond_2
    cmpl-double v3, v1, v4

    if-nez v3, :cond_3

    .line 201
    const-string v3, "0"

    return-object v3

    .line 205
    :cond_3
    cmpl-double v3, v1, v4

    if-ltz v3, :cond_4

    .line 206
    const/4 v3, 0x0

    move v5, v3

    move-wide v3, v1

    .local v3, "negative":Z
    goto :goto_1

    .line 208
    .end local v3    # "negative":Z
    :cond_4
    const/4 v3, 0x1

    .line 209
    .restart local v3    # "negative":Z
    neg-double v1, v1

    move v5, v3

    move-wide v3, v1

    .line 215
    .end local p1    # "d":D
    .local v3, "d":D
    .local v5, "negative":Z
    :goto_1
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    .line 216
    .local v6, "dfloor":D
    double-to-long v8, v6

    .line 217
    .local v8, "lfloor":J
    long-to-double v1, v8

    cmpl-double v1, v1, v6

    const/4 v10, 0x1

    if-nez v1, :cond_6

    .line 219
    if-eqz v5, :cond_5

    neg-long v1, v8

    goto :goto_2

    :cond_5
    move-wide v1, v8

    :goto_2
    invoke-static {v1, v2, v0}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v1

    move-object v15, v1

    .local v1, "intDigits":Ljava/lang/String;
    goto :goto_5

    .line 222
    .end local v1    # "intDigits":Ljava/lang/String;
    :cond_6
    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    .line 223
    .local v1, "floorBits":J
    const/16 v11, 0x34

    shr-long v11, v1, v11

    long-to-int v11, v11

    and-int/lit16 v11, v11, 0x7ff

    .line 225
    .local v11, "exp":I
    const-wide v12, 0xfffffffffffffL

    if-nez v11, :cond_7

    .line 226
    and-long/2addr v12, v1

    shl-long/2addr v12, v10

    .local v12, "mantissa":J
    goto :goto_3

    .line 228
    .end local v12    # "mantissa":J
    :cond_7
    and-long/2addr v12, v1

    const-wide/high16 v14, 0x10000000000000L

    or-long/2addr v12, v14

    .line 230
    .restart local v12    # "mantissa":J
    :goto_3
    if-eqz v5, :cond_8

    .line 231
    neg-long v12, v12

    .line 233
    :cond_8
    add-int/lit16 v11, v11, -0x433

    .line 234
    invoke-static {v12, v13}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v14

    .line 235
    .local v14, "x":Ljava/math/BigInteger;
    if-lez v11, :cond_9

    .line 236
    invoke-virtual {v14, v11}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v14

    goto :goto_4

    .line 237
    :cond_9
    if-gez v11, :cond_a

    .line 238
    neg-int v15, v11

    invoke-virtual {v14, v15}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v14

    .line 240
    :cond_a
    :goto_4
    invoke-virtual {v14, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v15

    .line 243
    .end local v1    # "floorBits":J
    .end local v11    # "exp":I
    .end local v12    # "mantissa":J
    .end local v14    # "x":Ljava/math/BigInteger;
    .local v15, "intDigits":Ljava/lang/String;
    :goto_5
    cmpl-double v1, v3, v6

    if-nez v1, :cond_b

    .line 245
    return-object v15

    .line 254
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object v11, v1

    .line 255
    .local v11, "buffer":Ljava/lang/StringBuilder;
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 256
    sub-double v12, v3, v6

    .line 258
    .local v12, "df":D
    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    .line 259
    .local v1, "dBits":J
    const/16 v14, 0x20

    move-object/from16 v17, v11

    .end local v11    # "buffer":Ljava/lang/StringBuilder;
    .local v17, "buffer":Ljava/lang/StringBuilder;
    shr-long v10, v1, v14

    long-to-int v10, v10

    .line 260
    .local v10, "word0":I
    long-to-int v11, v1

    .line 262
    .local v11, "word1":I
    move-wide/from16 p1, v1

    const/4 v14, 0x1

    .end local v1    # "dBits":J
    .local p1, "dBits":J
    new-array v1, v14, [I

    .line 263
    .local v1, "e":[I
    new-array v2, v14, [I

    .line 265
    .local v2, "bbits":[I
    invoke-static {v12, v13, v1, v2}, Lorg/mozilla/javascript/DToA;->d2b(D[I[I)Ljava/math/BigInteger;

    move-result-object v14

    .line 269
    .local v14, "b":Ljava/math/BigInteger;
    move-object/from16 v18, v2

    .end local v2    # "bbits":[I
    .local v18, "bbits":[I
    ushr-int/lit8 v2, v10, 0x14

    and-int/lit16 v2, v2, 0x7ff

    neg-int v2, v2

    .line 270
    .local v2, "s2":I
    if-nez v2, :cond_c

    const/4 v2, -0x1

    .line 271
    :cond_c
    add-int/lit16 v2, v2, 0x434

    .line 274
    const-wide/16 v19, 0x1

    invoke-static/range {v19 .. v20}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v21

    .line 275
    .local v21, "mlo":Ljava/math/BigInteger;
    move-object/from16 v22, v21

    .line 276
    .local v22, "mhi":Ljava/math/BigInteger;
    if-nez v11, :cond_d

    const v23, 0xfffff

    and-int v23, v10, v23

    if-nez v23, :cond_d

    const/high16 v23, 0x7fe00000

    and-int v23, v10, v23

    if-eqz v23, :cond_d

    .line 281
    add-int/lit8 v2, v2, 0x1

    .line 282
    const-wide/16 v23, 0x2

    invoke-static/range {v23 .. v24}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v22

    .line 285
    :cond_d
    const/16 v23, 0x0

    aget v24, v1, v23

    move-object/from16 v25, v1

    .end local v1    # "e":[I
    .local v25, "e":[I
    add-int v1, v24, v2

    invoke-virtual {v14, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v1

    .line 286
    .end local v14    # "b":Ljava/math/BigInteger;
    .local v1, "b":Ljava/math/BigInteger;
    invoke-static/range {v19 .. v20}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v14

    .line 287
    .local v14, "s":Ljava/math/BigInteger;
    invoke-virtual {v14, v2}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v14

    .line 293
    move-object/from16 v20, v1

    move/from16 v19, v2

    .end local v1    # "b":Ljava/math/BigInteger;
    .end local v2    # "s2":I
    .local v19, "s2":I
    .local v20, "b":Ljava/math/BigInteger;
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    .line 295
    .local v1, "bigBase":Ljava/math/BigInteger;
    const/4 v2, 0x0

    move-object/from16 v32, v20

    move/from16 v20, v2

    move-object/from16 v2, v32

    move-wide/from16 v33, v3

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-wide/from16 v21, v33

    .line 297
    .end local v22    # "mhi":Ljava/math/BigInteger;
    .local v2, "b":Ljava/math/BigInteger;
    .local v3, "mlo":Ljava/math/BigInteger;
    .local v4, "mhi":Ljava/math/BigInteger;
    .local v20, "done":Z
    .local v21, "d":D
    :goto_6
    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 298
    invoke-virtual {v2, v14}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v24

    .line 299
    .local v24, "divResult":[Ljava/math/BigInteger;
    const/16 v16, 0x1

    aget-object v2, v24, v16

    .line 300
    aget-object v26, v24, v23

    move/from16 v27, v5

    .end local v5    # "negative":Z
    .local v27, "negative":Z
    invoke-virtual/range {v26 .. v26}, Ljava/math/BigInteger;->intValue()I

    move-result v5

    int-to-char v5, v5

    .line 301
    .local v5, "digit":I
    if-ne v3, v4, :cond_e

    invoke-virtual {v3, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v26

    move-object/from16 v4, v26

    move-object/from16 v3, v26

    goto :goto_7

    .line 303
    :cond_e
    invoke-virtual {v3, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    .line 304
    invoke-virtual {v4, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    .line 308
    :goto_7
    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v26

    .line 310
    .local v26, "j":I
    move-object/from16 v28, v1

    .end local v1    # "bigBase":Ljava/math/BigInteger;
    .local v28, "bigBase":Ljava/math/BigInteger;
    invoke-virtual {v14, v4}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 311
    .local v1, "delta":Ljava/math/BigInteger;
    invoke-virtual {v1}, Ljava/math/BigInteger;->signum()I

    move-result v29

    if-gtz v29, :cond_f

    const/16 v29, 0x1

    goto :goto_8

    :cond_f
    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v29

    .line 313
    .local v29, "j1":I
    :goto_8
    if-nez v29, :cond_11

    and-int/lit8 v30, v11, 0x1

    if-nez v30, :cond_11

    .line 314
    if-lez v26, :cond_10

    add-int/lit8 v5, v5, 0x1

    .line 315
    :cond_10
    const/16 v20, 0x1

    move-object/from16 v30, v1

    const/4 v1, 0x1

    goto :goto_b

    .line 316
    :cond_11
    if-ltz v26, :cond_14

    if-nez v26, :cond_12

    and-int/lit8 v30, v11, 0x1

    if-nez v30, :cond_12

    goto :goto_9

    .line 328
    :cond_12
    if-lez v29, :cond_13

    .line 329
    add-int/lit8 v5, v5, 0x1

    .line 330
    const/16 v20, 0x1

    move-object/from16 v30, v1

    const/4 v1, 0x1

    goto :goto_b

    .line 328
    :cond_13
    move-object/from16 v30, v1

    const/4 v1, 0x1

    goto :goto_b

    .line 317
    :cond_14
    :goto_9
    if-lez v29, :cond_16

    .line 320
    move-object/from16 v30, v1

    const/4 v1, 0x1

    .end local v1    # "delta":Ljava/math/BigInteger;
    .local v30, "delta":Ljava/math/BigInteger;
    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v2

    .line 321
    invoke-virtual {v2, v14}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v16

    .line 322
    .end local v29    # "j1":I
    .local v16, "j1":I
    if-lez v16, :cond_15

    .line 325
    add-int/lit8 v5, v5, 0x1

    move/from16 v29, v16

    goto :goto_a

    .line 322
    :cond_15
    move/from16 v29, v16

    goto :goto_a

    .line 317
    .end local v16    # "j1":I
    .end local v30    # "delta":Ljava/math/BigInteger;
    .restart local v1    # "delta":Ljava/math/BigInteger;
    .restart local v29    # "j1":I
    :cond_16
    move-object/from16 v30, v1

    const/4 v1, 0x1

    .line 327
    .end local v1    # "delta":Ljava/math/BigInteger;
    .restart local v30    # "delta":Ljava/math/BigInteger;
    :goto_a
    const/16 v16, 0x1

    move/from16 v20, v16

    .line 333
    :goto_b
    invoke-static {v5}, Lorg/mozilla/javascript/DToA;->BASEDIGIT(I)C

    move-result v1

    move-object/from16 v31, v2

    move-object/from16 v2, v17

    .end local v17    # "buffer":Ljava/lang/StringBuilder;
    .local v2, "buffer":Ljava/lang/StringBuilder;
    .local v31, "b":Ljava/math/BigInteger;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 334
    .end local v24    # "divResult":[Ljava/math/BigInteger;
    .end local v26    # "j":I
    .end local v29    # "j1":I
    .end local v30    # "delta":Ljava/math/BigInteger;
    if-eqz v20, :cond_17

    .line 336
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 334
    :cond_17
    move-object/from16 v17, v2

    move/from16 v5, v27

    move-object/from16 v1, v28

    move-object/from16 v2, v31

    goto/16 :goto_6

    .line 192
    .end local v2    # "buffer":Ljava/lang/StringBuilder;
    .end local v3    # "mlo":Ljava/math/BigInteger;
    .end local v4    # "mhi":Ljava/math/BigInteger;
    .end local v5    # "digit":I
    .end local v6    # "dfloor":D
    .end local v8    # "lfloor":J
    .end local v10    # "word0":I
    .end local v11    # "word1":I
    .end local v12    # "df":D
    .end local v14    # "s":Ljava/math/BigInteger;
    .end local v15    # "intDigits":Ljava/lang/String;
    .end local v18    # "bbits":[I
    .end local v19    # "s2":I
    .end local v20    # "done":Z
    .end local v21    # "d":D
    .end local v25    # "e":[I
    .end local v27    # "negative":Z
    .end local v28    # "bigBase":Ljava/math/BigInteger;
    .end local v31    # "b":Ljava/math/BigInteger;
    .local p1, "d":D
    :cond_18
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bad base: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static JS_dtostr(Ljava/lang/StringBuilder;IID)V
    .locals 11
    .param p0, "buffer"    # Ljava/lang/StringBuilder;
    .param p1, "mode"    # I
    .param p2, "precision"    # I
    .param p3, "d"    # D

    .line 1062
    const/4 v0, 0x1

    new-array v8, v0, [Z

    .line 1069
    .local v8, "sign":[Z
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const-wide v2, 0x444b1ae4d6e2ef50L    # 1.0E21

    cmpl-double v2, p3, v2

    if-gez v2, :cond_0

    const-wide v2, -0x3bb4e51b291d10b0L    # -1.0E21

    cmpg-double v2, p3, v2

    if-gtz v2, :cond_1

    .line 1070
    :cond_0
    const/4 p1, 0x0

    .line 1073
    :cond_1
    sget-object v2, Lorg/mozilla/javascript/DToA;->dtoaModes:[I

    aget v3, v2, p1

    const/4 v9, 0x0

    if-lt p1, v1, :cond_2

    move v4, v0

    goto :goto_0

    :cond_2
    move v4, v9

    :goto_0
    move-wide v1, p3

    move v5, p2

    move-object v6, v8

    move-object v7, p0

    invoke-static/range {v1 .. v7}, Lorg/mozilla/javascript/DToA;->JS_dtoa(DIZI[ZLjava/lang/StringBuilder;)I

    move-result v1

    .line 1074
    .local v1, "decPt":I
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    .line 1077
    .local v2, "nDigits":I
    const/16 v3, 0x270f

    if-eq v1, v3, :cond_f

    .line 1078
    const/4 v3, 0x0

    .line 1079
    .local v3, "exponentialNotation":Z
    const/4 v4, 0x0

    .line 1083
    .local v4, "minNDigits":I
    const/4 v5, -0x5

    packed-switch p1, :pswitch_data_0

    goto :goto_3

    .line 1104
    :pswitch_0
    move v4, p2

    .line 1105
    if-lt v1, v5, :cond_3

    if-le v1, p2, :cond_7

    :cond_3
    const/4 v3, 0x1

    goto :goto_3

    .line 1096
    :pswitch_1
    move v4, p2

    goto :goto_1

    .line 1090
    :pswitch_2
    if-ltz p2, :cond_4

    add-int v4, v1, p2

    goto :goto_3

    .line 1091
    :cond_4
    move v4, v1

    .line 1092
    goto :goto_3

    .line 1099
    :goto_1
    :pswitch_3
    const/4 v3, 0x1

    .line 1100
    goto :goto_3

    .line 1085
    :pswitch_4
    if-lt v1, v5, :cond_6

    const/16 v5, 0x15

    if-le v1, v5, :cond_5

    goto :goto_2

    .line 1086
    :cond_5
    move v4, v1

    .line 1087
    goto :goto_3

    .line 1085
    :cond_6
    :goto_2
    const/4 v3, 0x1

    .line 1110
    :cond_7
    :goto_3
    const/16 v5, 0x30

    if-ge v2, v4, :cond_9

    .line 1111
    move v6, v4

    .line 1112
    .local v6, "p":I
    move v7, v4

    .line 1114
    .end local v2    # "nDigits":I
    .local v7, "nDigits":I
    :cond_8
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1115
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-ne v2, v6, :cond_8

    move v2, v7

    .line 1118
    .end local v6    # "p":I
    .end local v7    # "nDigits":I
    .restart local v2    # "nDigits":I
    :cond_9
    const/16 v6, 0x2e

    if-eqz v3, :cond_c

    .line 1120
    if-eq v2, v0, :cond_a

    .line 1121
    invoke-virtual {p0, v0, v6}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 1123
    :cond_a
    const/16 v0, 0x65

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1124
    add-int/lit8 v0, v1, -0x1

    if-ltz v0, :cond_b

    const/16 v0, 0x2b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1125
    :cond_b
    add-int/lit8 v0, v1, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 1128
    :cond_c
    if-eq v1, v2, :cond_f

    .line 1131
    if-lez v1, :cond_d

    .line 1133
    invoke-virtual {p0, v1, v6}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 1136
    :cond_d
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_4
    rsub-int/lit8 v10, v1, 0x1

    if-ge v7, v10, :cond_e

    invoke-virtual {p0, v9, v5}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 1137
    .end local v7    # "i":I
    :cond_e
    invoke-virtual {p0, v0, v6}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 1143
    .end local v3    # "exponentialNotation":Z
    .end local v4    # "minNDigits":I
    :cond_f
    :goto_5
    aget-boolean v0, v8, v9

    if-eqz v0, :cond_12

    .line 1144
    invoke-static {p3, p4}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v0

    const/high16 v3, -0x80000000

    if-ne v0, v3, :cond_10

    invoke-static {p3, p4}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v0

    if-eqz v0, :cond_12

    .line 1145
    :cond_10
    invoke-static {p3, p4}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v0

    const/high16 v3, 0x7ff00000

    and-int/2addr v0, v3

    if-ne v0, v3, :cond_11

    .line 1146
    invoke-static {p3, p4}, Lorg/mozilla/javascript/DToA;->word1(D)I

    move-result v0

    if-nez v0, :cond_12

    invoke-static {p3, p4}, Lorg/mozilla/javascript/DToA;->word0(D)I

    move-result v0

    const v3, 0xfffff

    and-int/2addr v0, v3

    if-nez v0, :cond_12

    .line 1147
    :cond_11
    const/16 v0, 0x2d

    invoke-virtual {p0, v9, v0}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 1149
    :cond_12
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

.method private static d2b(D[I[I)Ljava/math/BigInteger;
    .locals 14
    .param p0, "d"    # D
    .param p2, "e"    # [I
    .param p3, "bits"    # [I

    .line 153
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 154
    .local v0, "dBits":J
    const/16 v2, 0x20

    ushr-long v3, v0, v2

    long-to-int v3, v3

    .line 155
    .local v3, "d0":I
    long-to-int v4, v0

    .line 157
    .local v4, "d1":I
    const v5, 0xfffff

    and-int/2addr v5, v3

    .line 158
    .local v5, "z":I
    const v6, 0x7fffffff

    and-int/2addr v3, v6

    .line 160
    ushr-int/lit8 v6, v3, 0x14

    move v7, v6

    .local v7, "de":I
    if-eqz v6, :cond_0

    const/high16 v6, 0x100000

    or-int/2addr v5, v6

    .line 162
    :cond_0
    move v6, v4

    .local v6, "y":I
    const/4 v8, 0x1

    const/4 v9, 0x4

    const/4 v10, 0x0

    if-eqz v4, :cond_3

    .line 163
    const/16 v2, 0x8

    new-array v2, v2, [B

    .line 164
    .local v2, "dbl_bits":[B
    invoke-static {v6}, Lorg/mozilla/javascript/DToA;->lo0bits(I)I

    move-result v11

    .line 165
    .local v11, "k":I
    ushr-int/2addr v6, v11

    .line 166
    if-eqz v11, :cond_1

    .line 167
    rsub-int/lit8 v12, v11, 0x20

    shl-int v12, v5, v12

    or-int/2addr v12, v6

    invoke-static {v2, v9, v12}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 168
    shr-int/2addr v5, v11

    goto :goto_0

    .line 169
    :cond_1
    invoke-static {v2, v9, v6}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 170
    :goto_0
    invoke-static {v2, v10, v5}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 171
    if-eqz v5, :cond_2

    const/4 v9, 0x2

    goto :goto_1

    :cond_2
    move v9, v8

    .local v9, "i":I
    :goto_1
    goto :goto_2

    .line 174
    .end local v2    # "dbl_bits":[B
    .end local v9    # "i":I
    .end local v11    # "k":I
    :cond_3
    new-array v9, v9, [B

    .line 175
    .local v9, "dbl_bits":[B
    invoke-static {v5}, Lorg/mozilla/javascript/DToA;->lo0bits(I)I

    move-result v11

    .line 176
    .restart local v11    # "k":I
    ushr-int/2addr v5, v11

    .line 177
    invoke-static {v9, v10, v5}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 178
    add-int/2addr v11, v2

    .line 179
    const/4 v2, 0x1

    move-object v13, v9

    move v9, v2

    move-object v2, v13

    .line 181
    .restart local v2    # "dbl_bits":[B
    .local v9, "i":I
    :goto_2
    if-eqz v7, :cond_4

    .line 182
    add-int/lit16 v8, v7, -0x3ff

    add-int/lit8 v8, v8, -0x34

    add-int/2addr v8, v11

    aput v8, p2, v10

    .line 183
    rsub-int/lit8 v8, v11, 0x35

    aput v8, p3, v10

    goto :goto_3

    .line 185
    :cond_4
    add-int/lit16 v12, v7, -0x3ff

    add-int/lit8 v12, v12, -0x34

    add-int/2addr v12, v8

    add-int/2addr v12, v11

    aput v12, p2, v10

    .line 186
    mul-int/lit8 v8, v9, 0x20

    invoke-static {v5}, Lorg/mozilla/javascript/DToA;->hi0bits(I)I

    move-result v12

    sub-int/2addr v8, v12

    aput v8, p3, v10

    .line 188
    :goto_3
    new-instance v8, Ljava/math/BigInteger;

    invoke-direct {v8, v2}, Ljava/math/BigInteger;-><init>([B)V

    return-object v8
.end method

.method private static hi0bits(I)I
    .locals 2
    .param p0, "x"    # I

    .line 115
    const/4 v0, 0x0

    .line 117
    .local v0, "k":I
    const/high16 v1, -0x10000

    and-int/2addr v1, p0

    if-nez v1, :cond_0

    .line 118
    const/16 v0, 0x10

    .line 119
    shl-int/lit8 p0, p0, 0x10

    .line 121
    :cond_0
    const/high16 v1, -0x1000000

    and-int/2addr v1, p0

    if-nez v1, :cond_1

    .line 122
    add-int/lit8 v0, v0, 0x8

    .line 123
    shl-int/lit8 p0, p0, 0x8

    .line 125
    :cond_1
    const/high16 v1, -0x10000000

    and-int/2addr v1, p0

    if-nez v1, :cond_2

    .line 126
    add-int/lit8 v0, v0, 0x4

    .line 127
    shl-int/lit8 p0, p0, 0x4

    .line 129
    :cond_2
    const/high16 v1, -0x40000000    # -2.0f

    and-int/2addr v1, p0

    if-nez v1, :cond_3

    .line 130
    add-int/lit8 v0, v0, 0x2

    .line 131
    shl-int/lit8 p0, p0, 0x2

    .line 133
    :cond_3
    const/high16 v1, -0x80000000

    and-int/2addr v1, p0

    if-nez v1, :cond_4

    .line 134
    add-int/lit8 v0, v0, 0x1

    .line 135
    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v1, p0

    if-nez v1, :cond_4

    const/16 v1, 0x20

    return v1

    .line 137
    :cond_4
    return v0
.end method

.method private static lo0bits(I)I
    .locals 3
    .param p0, "y"    # I

    .line 79
    move v0, p0

    .line 81
    .local v0, "x":I
    and-int/lit8 v1, v0, 0x7

    if-eqz v1, :cond_2

    .line 82
    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    return v1

    .line 83
    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 84
    const/4 v1, 0x1

    return v1

    .line 86
    :cond_1
    const/4 v1, 0x2

    return v1

    .line 88
    :cond_2
    const/4 v1, 0x0

    .line 89
    .local v1, "k":I
    const v2, 0xffff

    and-int/2addr v2, v0

    if-nez v2, :cond_3

    .line 90
    const/16 v1, 0x10

    .line 91
    ushr-int/lit8 v0, v0, 0x10

    .line 93
    :cond_3
    and-int/lit16 v2, v0, 0xff

    if-nez v2, :cond_4

    .line 94
    add-int/lit8 v1, v1, 0x8

    .line 95
    ushr-int/lit8 v0, v0, 0x8

    .line 97
    :cond_4
    and-int/lit8 v2, v0, 0xf

    if-nez v2, :cond_5

    .line 98
    add-int/lit8 v1, v1, 0x4

    .line 99
    ushr-int/lit8 v0, v0, 0x4

    .line 101
    :cond_5
    and-int/lit8 v2, v0, 0x3

    if-nez v2, :cond_6

    .line 102
    add-int/lit8 v1, v1, 0x2

    .line 103
    ushr-int/lit8 v0, v0, 0x2

    .line 105
    :cond_6
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_7

    .line 106
    add-int/lit8 v1, v1, 0x1

    .line 107
    ushr-int/lit8 v0, v0, 0x1

    .line 108
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_7

    const/16 v2, 0x20

    return v2

    .line 110
    :cond_7
    return v1
.end method

.method static pow5mult(Ljava/math/BigInteger;I)Ljava/math/BigInteger;
    .locals 2
    .param p0, "b"    # Ljava/math/BigInteger;
    .param p1, "k"    # I

    .line 392
    const-wide/16 v0, 0x5

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method

.method static roundOff(Ljava/lang/StringBuilder;)Z
    .locals 4
    .param p0, "buf"    # Ljava/lang/StringBuilder;

    .line 396
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 397
    .local v0, "i":I
    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 398
    add-int/lit8 v0, v0, -0x1

    .line 399
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    .line 400
    .local v2, "c":C
    const/16 v3, 0x39

    if-eq v2, v3, :cond_0

    .line 401
    add-int/lit8 v3, v2, 0x1

    int-to-char v3, v3

    invoke-virtual {p0, v0, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 402
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 403
    return v1

    .line 405
    .end local v2    # "c":C
    :cond_0
    goto :goto_0

    .line 406
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 407
    const/4 v1, 0x1

    return v1
.end method

.method static setWord0(DI)D
    .locals 6
    .param p0, "d"    # D
    .param p2, "i"    # I

    .line 379
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 380
    .local v0, "dBits":J
    int-to-long v2, p2

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    const-wide v4, 0xffffffffL

    and-long/2addr v4, v0

    or-long v0, v2, v4

    .line 381
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    return-wide v2
.end method

.method private static stripTrailingZeroes(Ljava/lang/StringBuilder;)V
    .locals 3
    .param p0, "buf"    # Ljava/lang/StringBuilder;

    .line 1047
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 1048
    .local v0, "bl":I
    :goto_0
    add-int/lit8 v1, v0, -0x1

    .end local v0    # "bl":I
    .local v1, "bl":I
    if-lez v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v2, 0x30

    if-ne v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 1051
    :cond_0
    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1052
    return-void
.end method

.method private static stuffBits([BII)V
    .locals 2
    .param p0, "bits"    # [B
    .param p1, "offset"    # I
    .param p2, "val"    # I

    .line 141
    shr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 142
    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 143
    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 144
    add-int/lit8 v0, p1, 0x3

    int-to-byte v1, p2

    aput-byte v1, p0, v0

    .line 145
    return-void
.end method

.method static word0(D)I
    .locals 4
    .param p0, "d"    # D

    .line 374
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 375
    .local v0, "dBits":J
    const/16 v2, 0x20

    shr-long v2, v0, v2

    long-to-int v2, v2

    return v2
.end method

.method static word1(D)I
    .locals 3
    .param p0, "d"    # D

    .line 385
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 386
    .local v0, "dBits":J
    long-to-int v2, v0

    return v2
.end method
