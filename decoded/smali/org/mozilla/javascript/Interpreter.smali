.class public final Lorg/mozilla/javascript/Interpreter;
.super Lorg/mozilla/javascript/Icode;
.source "Interpreter.java"

# interfaces
.implements Lorg/mozilla/javascript/Evaluator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/Interpreter$GeneratorState;,
        Lorg/mozilla/javascript/Interpreter$ContinuationJump;,
        Lorg/mozilla/javascript/Interpreter$CallFrame;
    }
.end annotation


# static fields
.field static final EXCEPTION_HANDLER_SLOT:I = 0x2

.field static final EXCEPTION_LOCAL_SLOT:I = 0x4

.field static final EXCEPTION_SCOPE_SLOT:I = 0x5

.field static final EXCEPTION_SLOT_SIZE:I = 0x6

.field static final EXCEPTION_TRY_END_SLOT:I = 0x1

.field static final EXCEPTION_TRY_START_SLOT:I = 0x0

.field static final EXCEPTION_TYPE_SLOT:I = 0x3


# instance fields
.field itsData:Lorg/mozilla/javascript/InterpreterData;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 414
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lorg/mozilla/javascript/Icode;-><init>()V

    return-void
.end method

.method static synthetic access$000([Ljava/lang/Object;[DII)[Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # [Ljava/lang/Object;
    .param p1, "x1"    # [D
    .param p2, "x2"    # I
    .param p3, "x3"    # I

    .line 23
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Context;
    .param p1, "x1"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "x2"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p3, "x3"    # I

    .line 23
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/Interpreter;->initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V

    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/javascript/InterpreterData;Lorg/mozilla/javascript/InterpreterData;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/InterpreterData;
    .param p1, "x1"    # Lorg/mozilla/javascript/InterpreterData;

    .line 23
    invoke-static {p0, p1}, Lorg/mozilla/javascript/Interpreter;->compareIdata(Lorg/mozilla/javascript/InterpreterData;Lorg/mozilla/javascript/InterpreterData;)Z

    move-result v0

    return v0
.end method

.method private static addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "extra"    # I

    .line 3666
    iget v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    iget v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iget v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I

    sub-int/2addr v1, v2

    add-int/2addr v1, p2

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    .line 3667
    iget v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    iget v1, p0, Lorg/mozilla/javascript/Context;->instructionThreshold:I

    if-le v0, v1, :cond_0

    .line 3668
    iget v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Context;->observeInstructionCount(I)V

    .line 3669
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Context;->instructionCount:I

    .line 3671
    :cond_0
    return-void
.end method

.method private static bytecodeSpan(I)I
    .locals 3
    .param p0, "bytecode"    # I

    .line 763
    const/4 v0, 0x5

    const/4 v1, 0x2

    const/4 v2, 0x3

    sparse-switch p0, :sswitch_data_0

    .line 842
    invoke-static {p0}, Lorg/mozilla/javascript/Interpreter;->validBytecode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 843
    const/4 v0, 0x1

    return v0

    .line 790
    :sswitch_0
    return v1

    .line 798
    :sswitch_1
    return v1

    .line 786
    :sswitch_2
    return v0

    .line 840
    :sswitch_3
    return v2

    .line 802
    :sswitch_4
    return v2

    .line 806
    :sswitch_5
    return v0

    .line 810
    :sswitch_6
    return v1

    .line 814
    :sswitch_7
    return v2

    .line 818
    :sswitch_8
    return v0

    .line 822
    :sswitch_9
    return v1

    .line 826
    :sswitch_a
    return v2

    .line 830
    :sswitch_b
    return v0

    .line 780
    :sswitch_c
    return v2

    .line 836
    :sswitch_d
    return v1

    .line 771
    :sswitch_e
    return v2

    .line 842
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x42 -> :sswitch_e
        -0x41 -> :sswitch_e
        -0x3f -> :sswitch_e
        -0x3e -> :sswitch_e
        -0x3d -> :sswitch_d
        -0x36 -> :sswitch_c
        -0x31 -> :sswitch_d
        -0x30 -> :sswitch_d
        -0x2f -> :sswitch_b
        -0x2e -> :sswitch_a
        -0x2d -> :sswitch_9
        -0x28 -> :sswitch_8
        -0x27 -> :sswitch_7
        -0x26 -> :sswitch_6
        -0x1c -> :sswitch_5
        -0x1b -> :sswitch_4
        -0x1a -> :sswitch_3
        -0x17 -> :sswitch_c
        -0x15 -> :sswitch_2
        -0xb -> :sswitch_1
        -0xa -> :sswitch_1
        -0x9 -> :sswitch_1
        -0x8 -> :sswitch_1
        -0x7 -> :sswitch_1
        -0x6 -> :sswitch_c
        0x5 -> :sswitch_c
        0x6 -> :sswitch_c
        0x7 -> :sswitch_c
        0x32 -> :sswitch_e
        0x39 -> :sswitch_0
        0x49 -> :sswitch_e
    .end sparse-switch
.end method

.method public static captureContinuation(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/NativeContinuation;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;

    .line 3442
    iget-object v0, p0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    instance-of v0, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v0, :cond_0

    .line 3445
    iget-object v0, p0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Interpreter;->captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;

    move-result-object v0

    return-object v0

    .line 3443
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Interpreter frames not found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "requireContinuationsTopFrame"    # Z

    .line 3450
    new-instance v0, Lorg/mozilla/javascript/NativeContinuation;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeContinuation;-><init>()V

    .line 3451
    .local v0, "c":Lorg/mozilla/javascript/NativeContinuation;
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getTopCallScope(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;)V

    .line 3454
    move-object v1, p1

    .line 3455
    .local v1, "x":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v2, p1

    .line 3456
    .local v2, "outermost":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_0
    if-eqz v1, :cond_3

    iget-boolean v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v3, :cond_3

    .line 3457
    const/4 v3, 0x1

    iput-boolean v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 3459
    iget v4, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    add-int/2addr v4, v3

    .local v4, "i":I
    :goto_1
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    array-length v3, v3

    const/4 v5, 0x0

    if-eq v4, v3, :cond_0

    .line 3461
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aput-object v5, v3, v4

    .line 3462
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stackAttributes:[I

    const/4 v5, 0x0

    aput v5, v3, v4

    .line 3459
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3464
    .end local v4    # "i":I
    :cond_0
    iget v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v4, 0x26

    if-ne v3, v4, :cond_1

    .line 3466
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget v4, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-object v5, v3, v4

    goto :goto_2

    .line 3468
    :cond_1
    iget v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v4, 0x1e

    if-eq v3, v4, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3473
    :cond_2
    :goto_2
    move-object v2, v1

    .line 3474
    iget-object v1, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_0

    .line 3477
    :cond_3
    if-eqz p2, :cond_6

    .line 3478
    :goto_3
    iget-object v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_4

    iget-object v2, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_3

    .line 3480
    :cond_4
    iget-boolean v3, v2, Lorg/mozilla/javascript/Interpreter$CallFrame;->isContinuationsTopFrame:Z

    if-eqz v3, :cond_5

    goto :goto_4

    .line 3481
    :cond_5
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Cannot capture continuation from JavaScript code not called directly by executeScriptWithContinuations or callFunctionWithContinuations"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3489
    :cond_6
    :goto_4
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/NativeContinuation;->initImplementation(Ljava/lang/Object;)V

    .line 3490
    return-object v0
.end method

.method private static captureFrameForGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 3
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 390
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 391
    invoke-virtual {p0}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 392
    .local v0, "result":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 395
    const/4 v2, 0x0

    iput-object v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 396
    iput v1, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    .line 398
    return-object v0
.end method

.method private static compareIdata(Lorg/mozilla/javascript/InterpreterData;Lorg/mozilla/javascript/InterpreterData;)Z
    .locals 2
    .param p0, "i1"    # Lorg/mozilla/javascript/InterpreterData;
    .param p1, "i2"    # Lorg/mozilla/javascript/InterpreterData;

    .line 335
    if-eq p0, p1, :cond_1

    invoke-static {p0}, Lorg/mozilla/javascript/Interpreter;->getEncodedSource(Lorg/mozilla/javascript/InterpreterData;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lorg/mozilla/javascript/Interpreter;->getEncodedSource(Lorg/mozilla/javascript/InterpreterData;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method private static doAdd([Ljava/lang/Object;[DILorg/mozilla/javascript/Context;)V
    .locals 9
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "stackTop"    # I
    .param p3, "cx"    # Lorg/mozilla/javascript/Context;

    .line 3539
    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    .line 3540
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p0, p2

    .line 3543
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    const-string v3, "BigInt"

    const-string v4, "msg.cant.convert.to.number"

    if-ne v0, v2, :cond_1

    .line 3544
    add-int/lit8 v2, p2, 0x1

    aget-wide v5, p1, v2

    .line 3545
    .local v5, "d":D
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_0

    .line 3546
    aget-wide v2, p1, p2

    add-double/2addr v2, v5

    aput-wide v2, p1, p2

    .line 3547
    return-void

    .line 3549
    :cond_0
    const/4 v2, 0x1

    .local v2, "leftRightOrder":Z
    goto :goto_0

    .line 3551
    .end local v2    # "leftRightOrder":Z
    .end local v5    # "d":D
    :cond_1
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_8

    .line 3552
    aget-wide v5, p1, p2

    .line 3553
    .restart local v5    # "d":D
    move-object v1, v0

    .line 3554
    const/4 v2, 0x0

    .line 3590
    .restart local v2    # "leftRightOrder":Z
    :goto_0
    instance-of v7, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v7, :cond_3

    .line 3591
    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3592
    if-nez v2, :cond_2

    .line 3593
    move-object v3, v1

    .line 3594
    .local v3, "tmp":Ljava/lang/Object;
    move-object v1, v0

    .line 3595
    move-object v0, v3

    .line 3597
    .end local v3    # "tmp":Ljava/lang/Object;
    :cond_2
    invoke-static {v1, v0, p3}, Lorg/mozilla/javascript/ScriptRuntime;->add(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p0, p2

    goto :goto_3

    .line 3598
    :cond_3
    instance-of v7, v1, Ljava/lang/CharSequence;

    if-eqz v7, :cond_5

    .line 3599
    const/16 v3, 0xa

    invoke-static {v5, v6, v3}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v3

    .line 3600
    .local v3, "rstr":Ljava/lang/CharSequence;
    if-eqz v2, :cond_4

    .line 3601
    new-instance v4, Lorg/mozilla/javascript/ConsString;

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-direct {v4, v7, v3}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v4, p0, p2

    goto :goto_1

    .line 3603
    :cond_4
    new-instance v4, Lorg/mozilla/javascript/ConsString;

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-direct {v4, v3, v7}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v4, p0, p2

    .line 3605
    .end local v3    # "rstr":Ljava/lang/CharSequence;
    :goto_1
    goto :goto_3

    .line 3606
    :cond_5
    instance-of v7, v1, Ljava/lang/Number;

    if-eqz v7, :cond_6

    move-object v7, v1

    check-cast v7, Ljava/lang/Number;

    goto :goto_2

    :cond_6
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v7

    .line 3607
    .local v7, "lNum":Ljava/lang/Number;
    :goto_2
    instance-of v8, v7, Ljava/math/BigInteger;

    if-nez v8, :cond_7

    .line 3610
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p0, p2

    .line 3611
    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    add-double/2addr v3, v5

    aput-wide v3, p1, p2

    .line 3614
    .end local v7    # "lNum":Ljava/lang/Number;
    :goto_3
    return-void

    .line 3608
    .restart local v7    # "lNum":Ljava/lang/Number;
    :cond_7
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 3557
    .end local v2    # "leftRightOrder":Z
    .end local v5    # "d":D
    .end local v7    # "lNum":Ljava/lang/Number;
    :cond_8
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-nez v2, :cond_11

    instance-of v2, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_9

    goto/16 :goto_6

    .line 3562
    :cond_9
    instance-of v2, v1, Ljava/lang/CharSequence;

    if-eqz v2, :cond_b

    .line 3563
    instance-of v2, v0, Ljava/lang/CharSequence;

    if-eqz v2, :cond_a

    .line 3564
    new-instance v2, Lorg/mozilla/javascript/ConsString;

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v2, p0, p2

    goto/16 :goto_7

    .line 3566
    :cond_a
    new-instance v2, Lorg/mozilla/javascript/ConsString;

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    .line 3567
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v2, p0, p2

    goto :goto_7

    .line 3569
    :cond_b
    instance-of v2, v0, Ljava/lang/CharSequence;

    if-eqz v2, :cond_c

    .line 3570
    new-instance v2, Lorg/mozilla/javascript/ConsString;

    .line 3571
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/ConsString;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    aput-object v2, p0, p2

    goto :goto_7

    .line 3574
    :cond_c
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_d

    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    goto :goto_4

    :cond_d
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    .line 3575
    .local v2, "lNum":Ljava/lang/Number;
    :goto_4
    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_e

    move-object v5, v0

    check-cast v5, Ljava/lang/Number;

    goto :goto_5

    :cond_e
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v5

    .line 3577
    .local v5, "rNum":Ljava/lang/Number;
    :goto_5
    instance-of v6, v2, Ljava/math/BigInteger;

    if-eqz v6, :cond_f

    instance-of v6, v5, Ljava/math/BigInteger;

    if-eqz v6, :cond_f

    .line 3578
    move-object v3, v2

    check-cast v3, Ljava/math/BigInteger;

    move-object v4, v5

    check-cast v4, Ljava/math/BigInteger;

    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    aput-object v3, p0, p2

    goto :goto_7

    .line 3579
    :cond_f
    instance-of v6, v2, Ljava/math/BigInteger;

    if-nez v6, :cond_10

    instance-of v6, v5, Ljava/math/BigInteger;

    if-nez v6, :cond_10

    .line 3582
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p0, p2

    .line 3583
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    add-double/2addr v3, v6

    aput-wide v3, p1, p2

    goto :goto_7

    .line 3580
    :cond_10
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 3558
    .end local v2    # "lNum":Ljava/lang/Number;
    .end local v5    # "rNum":Ljava/lang/Number;
    :cond_11
    :goto_6
    invoke-static {v1, v0, p3}, Lorg/mozilla/javascript/ScriptRuntime;->add(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p0, p2

    .line 3586
    :goto_7
    return-void
.end method

.method private static doArithmetic(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 3618
    add-int/lit8 v0, p4, -0x1

    invoke-static {p0, v0}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 3619
    .local v0, "lNum":Ljava/lang/Number;
    invoke-static {p0, p4}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v1

    .line 3620
    .local v1, "rNum":Ljava/lang/Number;
    add-int/lit8 p4, p4, -0x1

    .line 3622
    const/4 v2, 0x0

    .line 3623
    .local v2, "result":Ljava/lang/Number;
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 3637
    :sswitch_0
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->exponentiate(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    goto :goto_0

    .line 3634
    :sswitch_1
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->remainder(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3635
    goto :goto_0

    .line 3631
    :sswitch_2
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->divide(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3632
    goto :goto_0

    .line 3628
    :sswitch_3
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->multiply(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3629
    goto :goto_0

    .line 3625
    :sswitch_4
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->subtract(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 3626
    nop

    .line 3641
    :goto_0
    instance-of v3, v2, Ljava/math/BigInteger;

    if-eqz v3, :cond_0

    .line 3642
    aput-object v2, p2, p4

    goto :goto_1

    .line 3644
    :cond_0
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p2, p4

    .line 3645
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    aput-wide v3, p3, p4

    .line 3647
    :goto_1
    return p4

    :sswitch_data_0
    .sparse-switch
        0x16 -> :sswitch_4
        0x17 -> :sswitch_3
        0x18 -> :sswitch_2
        0x19 -> :sswitch_1
        0x4b -> :sswitch_0
    .end sparse-switch
.end method

.method private static doBitNOT(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I

    .line 2712
    invoke-static {p0, p3}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 2713
    .local v0, "value":Ljava/lang/Number;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseNOT(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v1

    .line 2714
    .local v1, "result":Ljava/lang/Number;
    instance-of v2, v1, Ljava/math/BigInteger;

    if-eqz v2, :cond_0

    .line 2715
    aput-object v1, p1, p3

    goto :goto_0

    .line 2717
    :cond_0
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v2, p1, p3

    .line 2718
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    aput-wide v2, p2, p3

    .line 2720
    :goto_0
    return p3
.end method

.method private static doBitOp(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 2679
    add-int/lit8 v0, p4, -0x1

    invoke-static {p0, v0}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v0

    .line 2680
    .local v0, "lValue":Ljava/lang/Number;
    invoke-static {p0, p4}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v1

    .line 2681
    .local v1, "rValue":Ljava/lang/Number;
    add-int/lit8 p4, p4, -0x1

    .line 2683
    const/4 v2, 0x0

    .line 2684
    .local v2, "result":Ljava/lang/Number;
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 2698
    :sswitch_0
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->signedRightShift(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    goto :goto_0

    .line 2695
    :sswitch_1
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->leftShift(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 2696
    goto :goto_0

    .line 2686
    :sswitch_2
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseAND(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 2687
    goto :goto_0

    .line 2692
    :sswitch_3
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseXOR(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 2693
    goto :goto_0

    .line 2689
    :sswitch_4
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->bitwiseOR(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 2690
    nop

    .line 2702
    :goto_0
    instance-of v3, v2, Ljava/math/BigInteger;

    if-eqz v3, :cond_0

    .line 2703
    aput-object v2, p2, p4

    goto :goto_1

    .line 2705
    :cond_0
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v3, p2, p4

    .line 2706
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    aput-wide v3, p3, p4

    .line 2708
    :goto_1
    return p4

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_4
        0xa -> :sswitch_3
        0xb -> :sswitch_2
        0x12 -> :sswitch_1
        0x13 -> :sswitch_0
    .end sparse-switch
.end method

.method private static doCallSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[BI)I
    .locals 21
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I
    .param p5, "iCode"    # [B
    .param p6, "indexReg"    # I

    .line 2801
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    move/from16 v4, p6

    iget v5, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v5, v3, v5

    and-int/lit16 v5, v5, 0xff

    .line 2802
    .local v5, "callType":I
    iget v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    aget-byte v6, v3, v6

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    move v15, v7

    .line 2803
    .local v15, "isNew":Z
    iget v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v6, v6, 0x2

    invoke-static {v3, v6}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v16

    .line 2806
    .local v16, "sourceLine":I
    if-eqz v15, :cond_2

    .line 2808
    sub-int v6, p4, v4

    .line 2810
    .end local p4    # "stackTop":I
    .local v6, "stackTop":I
    aget-object v7, v1, v6

    .line 2811
    .local v7, "function":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v7, v8, :cond_1

    aget-wide v8, v2, v6

    invoke-static {v8, v9}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v7

    .line 2812
    :cond_1
    add-int/lit8 v8, v6, 0x1

    invoke-static {v1, v2, v8, v4}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v8

    .line 2813
    .local v8, "outArgs":[Ljava/lang/Object;
    iget-object v9, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2814
    move-object/from16 v14, p0

    invoke-static {v14, v7, v8, v9, v5}, Lorg/mozilla/javascript/ScriptRuntime;->newSpecial(Lorg/mozilla/javascript/Context;Ljava/lang/Object;[Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v1, v6

    .line 2815
    .end local v7    # "function":Ljava/lang/Object;
    .end local v8    # "outArgs":[Ljava/lang/Object;
    goto :goto_1

    .line 2817
    .end local v6    # "stackTop":I
    .restart local p4    # "stackTop":I
    :cond_2
    move-object/from16 v14, p0

    add-int/lit8 v6, v4, 0x1

    sub-int v17, p4, v6

    .line 2821
    .end local p4    # "stackTop":I
    .local v17, "stackTop":I
    add-int/lit8 v6, v17, 0x1

    aget-object v6, v1, v6

    move-object/from16 v18, v6

    check-cast v18, Lorg/mozilla/javascript/Scriptable;

    .line 2822
    .local v18, "functionThis":Lorg/mozilla/javascript/Scriptable;
    aget-object v6, v1, v17

    move-object/from16 v19, v6

    check-cast v19, Lorg/mozilla/javascript/Callable;

    .line 2823
    .local v19, "function":Lorg/mozilla/javascript/Callable;
    add-int/lit8 v6, v17, 0x2

    invoke-static {v1, v2, v6, v4}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v20

    .line 2824
    .local v20, "outArgs":[Ljava/lang/Object;
    iget-object v10, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v11, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v13, v6, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    .line 2825
    move-object/from16 v6, p0

    move-object/from16 v7, v19

    move-object/from16 v8, v18

    move-object/from16 v9, v20

    move v12, v5

    move/from16 v14, v16

    invoke-static/range {v6 .. v14}, Lorg/mozilla/javascript/ScriptRuntime;->callSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ILjava/lang/String;I)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v1, v17

    move/from16 v6, v17

    .line 2836
    .end local v17    # "stackTop":I
    .end local v18    # "functionThis":Lorg/mozilla/javascript/Scriptable;
    .end local v19    # "function":Lorg/mozilla/javascript/Callable;
    .end local v20    # "outArgs":[Ljava/lang/Object;
    .restart local v6    # "stackTop":I
    :goto_1
    iget v7, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v7, v7, 0x4

    iput v7, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2837
    return v6
.end method

.method private static doCompare(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 2650
    add-int/lit8 p4, p4, -0x1

    .line 2651
    add-int/lit8 v0, p4, 0x1

    aget-object v0, p2, v0

    .line 2652
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p2, p4

    .line 2659
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v2, :cond_0

    .line 2660
    add-int/lit8 v2, p4, 0x1

    aget-wide v2, p3, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 2661
    .local v2, "rNum":Ljava/lang/Number;
    invoke-static {p0, p4}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v3

    .local v3, "lNum":Ljava/lang/Number;
    goto :goto_0

    .line 2662
    .end local v2    # "rNum":Ljava/lang/Number;
    .end local v3    # "lNum":Ljava/lang/Number;
    :cond_0
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    .line 2663
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    .line 2664
    .restart local v2    # "rNum":Ljava/lang/Number;
    aget-wide v3, p3, p4

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    .line 2668
    .restart local v3    # "lNum":Ljava/lang/Number;
    :goto_0
    invoke-static {v3, v2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->compare(Ljava/lang/Number;Ljava/lang/Number;I)Z

    move-result v4

    .line 2669
    .local v4, "valBln":Z
    goto :goto_1

    .line 2671
    .end local v2    # "rNum":Ljava/lang/Number;
    .end local v3    # "lNum":Ljava/lang/Number;
    .end local v4    # "valBln":Z
    :cond_1
    invoke-static {v1, v0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->compare(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    .line 2673
    .restart local v4    # "valBln":Z
    :goto_1
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, p2, p4

    .line 2674
    return p4
.end method

.method private static doDelName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "op"    # I
    .param p3, "stack"    # [Ljava/lang/Object;
    .param p4, "sDbl"    # [D
    .param p5, "stackTop"    # I

    .line 2725
    aget-object v0, p3, p5

    .line 2726
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p4, p5

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2727
    :cond_0
    add-int/lit8 p5, p5, -0x1

    .line 2728
    aget-object v1, p3, p5

    .line 2729
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p4, p5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 2730
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    if-nez p2, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    invoke-static {v1, v0, p0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->delete(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p3, p5

    .line 2731
    return p5
.end method

.method private static doElemIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[B[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "iCode"    # [B
    .param p3, "stack"    # [Ljava/lang/Object;
    .param p4, "sDbl"    # [D
    .param p5, "stackTop"    # I

    .line 2783
    aget-object v0, p3, p5

    .line 2784
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p4, p5

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2785
    :cond_0
    add-int/lit8 p5, p5, -0x1

    .line 2786
    aget-object v1, p3, p5

    .line 2787
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p4, p5

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 2788
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v3, p2, v3

    invoke-static {v1, v0, p0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->elemIncrDecr(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p3, p5

    .line 2789
    iget v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2790
    return p5
.end method

.method private static doEquals([Ljava/lang/Object;[DI)Z
    .locals 6
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "stackTop"    # I

    .line 3073
    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    .line 3074
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p0, p2

    .line 3075
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v2, :cond_2

    .line 3076
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    .line 3077
    aget-wide v2, p1, p2

    add-int/lit8 v4, p2, 0x1

    aget-wide v4, p1, v4

    cmpl-double v2, v2, v4

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 3079
    :cond_1
    add-int/lit8 v2, p2, 0x1

    aget-wide v2, p1, v2

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->eqNumber(DLjava/lang/Object;)Z

    move-result v2

    return v2

    .line 3081
    :cond_2
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_3

    .line 3082
    aget-wide v2, p1, p2

    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/ScriptRuntime;->eqNumber(DLjava/lang/Object;)Z

    move-result v2

    return v2

    .line 3084
    :cond_3
    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    return v2
.end method

.method private static doGetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 2736
    add-int/lit8 p4, p4, -0x1

    .line 2737
    aget-object v0, p2, p4

    .line 2738
    .local v0, "lhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 2739
    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2742
    :cond_0
    add-int/lit8 v1, p4, 0x1

    aget-object v1, p2, v1

    .line 2743
    .local v1, "id":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v1, v2, :cond_1

    .line 2744
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v1, p0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectElem(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "value":Ljava/lang/Object;
    goto :goto_0

    .line 2746
    .end local v2    # "value":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v2, p4, 0x1

    aget-wide v2, p3, v2

    .line 2747
    .local v2, "d":D
    iget-object v4, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v0, v2, v3, p0, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectIndex(Ljava/lang/Object;DLorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v4

    move-object v2, v4

    .line 2749
    .local v2, "value":Ljava/lang/Object;
    :goto_0
    aput-object v2, p2, p4

    .line 2750
    return p4
.end method

.method private static doGetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[DI)I
    .locals 3
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "vars"    # [Ljava/lang/Object;
    .param p5, "varDbls"    # [D
    .param p6, "indexReg"    # I

    .line 2902
    add-int/lit8 p3, p3, 0x1

    .line 2903
    iget-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v0, :cond_0

    .line 2904
    aget-object v0, p4, p6

    aput-object v0, p1, p3

    .line 2905
    aget-wide v0, p5, p6

    aput-wide v0, p2, p3

    goto :goto_0

    .line 2907
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v0, v0, p6

    .line 2908
    .local v0, "stringReg":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v1, v0, v2}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, p3

    .line 2910
    .end local v0    # "stringReg":Ljava/lang/String;
    :goto_0
    return p3
.end method

.method private static doInOrInstanceof(Lorg/mozilla/javascript/Context;I[Ljava/lang/Object;[DI)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "op"    # I
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 2633
    aget-object v0, p2, p4

    .line 2634
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2635
    :cond_0
    add-int/lit8 p4, p4, -0x1

    .line 2636
    aget-object v1, p2, p4

    .line 2637
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p3, p4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 2639
    :cond_1
    const/16 v2, 0x34

    if-ne p1, v2, :cond_2

    .line 2640
    invoke-static {v1, v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->in(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z

    move-result v2

    .local v2, "valBln":Z
    goto :goto_0

    .line 2642
    .end local v2    # "valBln":Z
    :cond_2
    invoke-static {v1, v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->instanceOf(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z

    move-result v2

    .line 2644
    .restart local v2    # "valBln":Z
    :goto_0
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, p2, p4

    .line 2645
    return p4
.end method

.method private static doRefMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "flags"    # I

    .line 2990
    aget-object v0, p1, p3

    .line 2991
    .local v0, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2992
    :cond_0
    add-int/lit8 p3, p3, -0x1

    .line 2993
    aget-object v1, p1, p3

    .line 2994
    .local v1, "obj":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p2, p3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 2995
    :cond_1
    invoke-static {v1, v0, p0, p4}, Lorg/mozilla/javascript/ScriptRuntime;->memberRef(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;I)Lorg/mozilla/javascript/Ref;

    move-result-object v2

    aput-object v2, p1, p3

    .line 2996
    return p3
.end method

.method private static doRefNsMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "flags"    # I

    .line 3001
    aget-object v0, p1, p3

    .line 3002
    .local v0, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3003
    :cond_0
    add-int/lit8 p3, p3, -0x1

    .line 3004
    aget-object v1, p1, p3

    .line 3005
    .local v1, "ns":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p2, p3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3006
    :cond_1
    add-int/lit8 p3, p3, -0x1

    .line 3007
    aget-object v2, p1, p3

    .line 3008
    .local v2, "obj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v2, v3, :cond_2

    aget-wide v3, p2, p3

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    .line 3009
    :cond_2
    invoke-static {v2, v1, v0, p0, p4}, Lorg/mozilla/javascript/ScriptRuntime;->memberRef(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;I)Lorg/mozilla/javascript/Ref;

    move-result-object v3

    aput-object v3, p1, p3

    .line 3010
    return p3
.end method

.method private static doRefNsName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DII)I
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I
    .param p5, "flags"    # I

    .line 3015
    aget-object v0, p2, p4

    .line 3016
    .local v0, "name":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    aget-wide v1, p3, p4

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 3017
    :cond_0
    add-int/lit8 p4, p4, -0x1

    .line 3018
    aget-object v1, p2, p4

    .line 3019
    .local v1, "ns":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    aget-wide v2, p3, p4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3020
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v0, p0, v2, p5}, Lorg/mozilla/javascript/ScriptRuntime;->nameRef(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Ref;

    move-result-object v2

    aput-object v2, p2, p4

    .line 3021
    return p4
.end method

.method private static doSetConstVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "vars"    # [Ljava/lang/Object;
    .param p5, "varDbls"    # [D
    .param p6, "varAttributes"    # [I
    .param p7, "indexReg"    # I

    .line 2849
    iget-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v0, :cond_1

    .line 2850
    aget v0, p6, p7

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 2854
    aget v0, p6, p7

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    .line 2855
    aget-object v0, p1, p3

    aput-object v0, p4, p7

    .line 2856
    aget v0, p6, p7

    and-int/lit8 v0, v0, -0x9

    aput v0, p6, p7

    .line 2857
    aget-wide v0, p2, p3

    aput-wide v0, p5, p7

    goto :goto_0

    .line 2851
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v0, v0, p7

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.var.redecl"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 2860
    :cond_1
    aget-object v0, p1, p3

    .line 2861
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_2

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2862
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v1, v1, p7

    .line 2863
    .local v1, "stringReg":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    instance-of v2, v2, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v2, :cond_4

    .line 2864
    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    check-cast v2, Lorg/mozilla/javascript/ConstProperties;

    .line 2865
    .local v2, "cp":Lorg/mozilla/javascript/ConstProperties;
    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, v1, v3, v0}, Lorg/mozilla/javascript/ConstProperties;->putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2866
    .end local v2    # "cp":Lorg/mozilla/javascript/ConstProperties;
    nop

    .line 2868
    .end local v0    # "val":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    :cond_3
    :goto_0
    return p3

    .line 2866
    .restart local v0    # "val":Ljava/lang/Object;
    .restart local v1    # "stringReg":Ljava/lang/String;
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private static doSetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I

    .line 2755
    add-int/lit8 p4, p4, -0x2

    .line 2756
    add-int/lit8 v0, p4, 0x2

    aget-object v0, p2, v0

    .line 2757
    .local v0, "rhs":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 2758
    add-int/lit8 v1, p4, 0x2

    aget-wide v1, p3, v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2760
    :cond_0
    aget-object v1, p2, p4

    .line 2761
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_1

    .line 2762
    aget-wide v2, p3, p4

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    move-object v7, v1

    goto :goto_0

    .line 2761
    :cond_1
    move-object v7, v1

    .line 2765
    .end local v1    # "lhs":Ljava/lang/Object;
    .local v7, "lhs":Ljava/lang/Object;
    :goto_0
    add-int/lit8 v1, p4, 0x1

    aget-object v8, p2, v1

    .line 2766
    .local v8, "id":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v8, v1, :cond_2

    .line 2767
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v7, v8, v0, p0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectElem(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "value":Ljava/lang/Object;
    goto :goto_1

    .line 2769
    .end local v1    # "value":Ljava/lang/Object;
    :cond_2
    add-int/lit8 v1, p4, 0x1

    aget-wide v9, p3, v1

    .line 2770
    .local v9, "d":D
    iget-object v6, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    move-object v1, v7

    move-wide v2, v9

    move-object v4, v0

    move-object v5, p0

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectIndex(Ljava/lang/Object;DLjava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 2772
    .end local v9    # "d":D
    .restart local v1    # "value":Ljava/lang/Object;
    :goto_1
    aput-object v1, p2, p4

    .line 2773
    return p4
.end method

.method private static doSetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stack"    # [Ljava/lang/Object;
    .param p2, "sDbl"    # [D
    .param p3, "stackTop"    # I
    .param p4, "vars"    # [Ljava/lang/Object;
    .param p5, "varDbls"    # [D
    .param p6, "varAttributes"    # [I
    .param p7, "indexReg"    # I

    .line 2880
    iget-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v0, :cond_0

    .line 2881
    aget v0, p6, p7

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_2

    .line 2882
    aget-object v0, p1, p3

    aput-object v0, p4, p7

    .line 2883
    aget-wide v0, p2, p3

    aput-wide v0, p5, p7

    goto :goto_0

    .line 2886
    :cond_0
    aget-object v0, p1, p3

    .line 2887
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_1

    aget-wide v1, p2, p3

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 2888
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v1, v1, p7

    .line 2889
    .local v1, "stringReg":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, v1, v3, v0}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2891
    .end local v0    # "val":Ljava/lang/Object;
    .end local v1    # "stringReg":Ljava/lang/String;
    :cond_2
    :goto_0
    return p3
.end method

.method private static doShallowEquals([Ljava/lang/Object;[DI)Z
    .locals 9
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "stackTop"    # I

    .line 3088
    add-int/lit8 v0, p2, 0x1

    aget-object v0, p0, v0

    .line 3089
    .local v0, "rhs":Ljava/lang/Object;
    aget-object v1, p0, p2

    .line 3090
    .local v1, "lhs":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    .line 3092
    .local v2, "DBL_MRK":Ljava/lang/Object;
    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    .line 3093
    add-int/lit8 v4, p2, 0x1

    aget-wide v4, p1, v4

    .line 3094
    .local v4, "rdbl":D
    if-ne v1, v2, :cond_0

    .line 3095
    aget-wide v6, p1, p2

    .local v6, "ldbl":D
    goto :goto_0

    .line 3096
    .end local v6    # "ldbl":D
    :cond_0
    instance-of v6, v1, Ljava/lang/Number;

    if-eqz v6, :cond_1

    instance-of v6, v1, Ljava/math/BigInteger;

    if-nez v6, :cond_1

    .line 3097
    move-object v6, v1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    .restart local v6    # "ldbl":D
    goto :goto_0

    .line 3099
    .end local v6    # "ldbl":D
    :cond_1
    return v3

    .line 3101
    .end local v4    # "rdbl":D
    :cond_2
    if-ne v1, v2, :cond_5

    .line 3102
    aget-wide v6, p1, p2

    .line 3103
    .restart local v6    # "ldbl":D
    instance-of v4, v0, Ljava/lang/Number;

    if-eqz v4, :cond_4

    instance-of v4, v0, Ljava/math/BigInteger;

    if-nez v4, :cond_4

    .line 3104
    move-object v4, v0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    .line 3111
    .restart local v4    # "rdbl":D
    :goto_0
    cmpl-double v8, v6, v4

    if-nez v8, :cond_3

    const/4 v3, 0x1

    :cond_3
    return v3

    .line 3106
    .end local v4    # "rdbl":D
    :cond_4
    return v3

    .line 3109
    .end local v6    # "ldbl":D
    :cond_5
    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    return v3
.end method

.method private static doVarIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I
    .locals 13
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stack"    # [Ljava/lang/Object;
    .param p3, "sDbl"    # [D
    .param p4, "stackTop"    # I
    .param p5, "vars"    # [Ljava/lang/Object;
    .param p6, "varDbls"    # [D
    .param p7, "varAttributes"    # [I
    .param p8, "indexReg"    # I

    .line 2924
    move-object v0, p1

    const/4 v1, 0x1

    add-int/lit8 v2, p4, 0x1

    .line 2925
    .end local p4    # "stackTop":I
    .local v2, "stackTop":I
    iget-object v3, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v3, v3, v4

    .line 2926
    .local v3, "incrDecrMask":I
    iget-boolean v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-nez v4, :cond_10

    .line 2927
    aget-object v4, p5, p8

    .line 2928
    .local v4, "varValue":Ljava/lang/Object;
    const-wide/16 v5, 0x0

    .line 2929
    .local v5, "d":D
    const/4 v7, 0x0

    .line 2930
    .local v7, "bi":Ljava/math/BigInteger;
    sget-object v8, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v4, v8, :cond_0

    .line 2931
    aget-wide v5, p6, p8

    goto :goto_0

    .line 2933
    :cond_0
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v8

    .line 2934
    .local v8, "num":Ljava/lang/Number;
    instance-of v9, v8, Ljava/math/BigInteger;

    if-eqz v9, :cond_1

    .line 2935
    move-object v7, v8

    check-cast v7, Ljava/math/BigInteger;

    goto :goto_0

    .line 2937
    :cond_1
    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    .line 2940
    .end local v8    # "num":Ljava/lang/Number;
    :goto_0
    const/4 v8, 0x0

    if-nez v7, :cond_9

    .line 2942
    and-int/lit8 v9, v3, 0x1

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    if-nez v9, :cond_2

    add-double/2addr v10, v5

    goto :goto_1

    :cond_2
    sub-double v10, v5, v10

    :goto_1
    move-wide v9, v10

    .line 2943
    .local v9, "d2":D
    and-int/lit8 v11, v3, 0x2

    if-eqz v11, :cond_3

    move v8, v1

    .line 2944
    .local v8, "post":Z
    :cond_3
    aget v11, p7, p8

    and-int/2addr v11, v1

    if-nez v11, :cond_6

    .line 2945
    sget-object v11, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v4, v11, :cond_4

    .line 2946
    sget-object v11, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v11, p5, p8

    .line 2948
    :cond_4
    aput-wide v9, p6, p8

    .line 2949
    sget-object v11, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v11, p2, v2

    .line 2950
    if-eqz v8, :cond_5

    move-wide v11, v5

    goto :goto_2

    :cond_5
    move-wide v11, v9

    :goto_2
    aput-wide v11, p3, v2

    goto :goto_4

    .line 2952
    :cond_6
    if-eqz v8, :cond_7

    sget-object v11, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v4, v11, :cond_7

    .line 2953
    aput-object v4, p2, v2

    goto :goto_4

    .line 2955
    :cond_7
    sget-object v11, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    aput-object v11, p2, v2

    .line 2956
    if-eqz v8, :cond_8

    move-wide v11, v5

    goto :goto_3

    :cond_8
    move-wide v11, v9

    :goto_3
    aput-wide v11, p3, v2

    .line 2959
    .end local v8    # "post":Z
    .end local v9    # "d2":D
    :goto_4
    goto :goto_8

    .line 2962
    :cond_9
    and-int/lit8 v9, v3, 0x1

    if-nez v9, :cond_a

    .line 2963
    sget-object v9, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v7, v9}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v9

    .local v9, "result":Ljava/math/BigInteger;
    goto :goto_5

    .line 2965
    .end local v9    # "result":Ljava/math/BigInteger;
    :cond_a
    sget-object v9, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v7, v9}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v9

    .line 2968
    .restart local v9    # "result":Ljava/math/BigInteger;
    :goto_5
    and-int/lit8 v10, v3, 0x2

    if-eqz v10, :cond_b

    move v8, v1

    .line 2969
    .restart local v8    # "post":Z
    :cond_b
    aget v10, p7, p8

    and-int/2addr v10, v1

    if-nez v10, :cond_d

    .line 2970
    aput-object v9, p5, p8

    .line 2971
    if-eqz v8, :cond_c

    move-object v10, v7

    goto :goto_6

    :cond_c
    move-object v10, v9

    :goto_6
    aput-object v10, p2, v2

    goto :goto_8

    .line 2973
    :cond_d
    if-eqz v8, :cond_e

    sget-object v10, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v4, v10, :cond_e

    .line 2974
    aput-object v4, p2, v2

    goto :goto_8

    .line 2976
    :cond_e
    if-eqz v8, :cond_f

    move-object v10, v7

    goto :goto_7

    :cond_f
    move-object v10, v9

    :goto_7
    aput-object v10, p2, v2

    .line 2980
    .end local v4    # "varValue":Ljava/lang/Object;
    .end local v5    # "d":D
    .end local v7    # "bi":Ljava/math/BigInteger;
    .end local v8    # "post":Z
    .end local v9    # "result":Ljava/math/BigInteger;
    :goto_8
    move-object v6, p0

    goto :goto_9

    .line 2981
    :cond_10
    iget-object v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v4, v4, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    aget-object v4, v4, p8

    .line 2982
    .local v4, "varName":Ljava/lang/String;
    iget-object v5, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    move-object v6, p0

    invoke-static {v5, v4, p0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->nameIncrDecr(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;I)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, p2, v2

    .line 2984
    .end local v4    # "varName":Ljava/lang/String;
    :goto_9
    iget v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v4, v1

    iput v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2985
    return v2
.end method

.method static dumpICode(Lorg/mozilla/javascript/InterpreterData;)V
    .locals 0
    .param p0, "idata"    # Lorg/mozilla/javascript/InterpreterData;

    .line 507
    return-void
.end method

.method private static enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "continuationRestart"    # Z

    .line 3344
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    .line 3345
    .local v0, "usesActivation":Z
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 3346
    .local v1, "isDebugged":Z
    :goto_0
    if-nez v0, :cond_1

    if-eqz v1, :cond_7

    .line 3347
    :cond_1
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 3348
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez v2, :cond_2

    .line 3349
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_1

    .line 3350
    :cond_2
    if-eqz p3, :cond_5

    .line 3360
    :cond_3
    instance-of v3, v2, Lorg/mozilla/javascript/NativeWith;

    if-eqz v3, :cond_5

    .line 3361
    invoke-interface {v2}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 3362
    if-eqz v2, :cond_4

    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_3

    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v3, v3, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    if-ne v3, v2, :cond_3

    .line 3368
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3369
    nop

    .line 3377
    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    .line 3378
    iget-object v3, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    iget-object v4, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v3, p0, v2, v4, p2}, Lorg/mozilla/javascript/debug/DebugFrame;->onEnter(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 3383
    :cond_6
    if-eqz v0, :cond_7

    .line 3384
    invoke-static {p0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->enterActivationFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    .line 3387
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    :cond_7
    return-void
.end method

.method private static exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "throwable"    # Ljava/lang/Object;

    .line 3390
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v0, :cond_0

    .line 3391
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->exitActivationFunction(Lorg/mozilla/javascript/Context;)V

    .line 3394
    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v0, :cond_5

    .line 3396
    :try_start_0
    instance-of v0, p2, Ljava/lang/Throwable;

    if-eqz v0, :cond_1

    .line 3397
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1, p2}, Lorg/mozilla/javascript/debug/DebugFrame;->onExit(Lorg/mozilla/javascript/Context;ZLjava/lang/Object;)V

    goto :goto_2

    .line 3400
    :cond_1
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    .line 3401
    .local v0, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    if-nez v0, :cond_2

    .line 3402
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .local v1, "result":Ljava/lang/Object;
    goto :goto_0

    .line 3404
    .end local v1    # "result":Ljava/lang/Object;
    :cond_2
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 3406
    .restart local v1    # "result":Ljava/lang/Object;
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_4

    .line 3408
    if-nez v0, :cond_3

    .line 3409
    iget-wide v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .local v2, "resultDbl":D
    goto :goto_1

    .line 3411
    .end local v2    # "resultDbl":D
    :cond_3
    iget-wide v2, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    .line 3413
    .restart local v2    # "resultDbl":D
    :goto_1
    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    move-object v1, v4

    .line 3415
    .end local v2    # "resultDbl":D
    :cond_4
    iget-object v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    const/4 v3, 0x0

    invoke-interface {v2, p0, v3, v1}, Lorg/mozilla/javascript/debug/DebugFrame;->onExit(Lorg/mozilla/javascript/Context;ZLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3420
    .end local v0    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .end local v1    # "result":Ljava/lang/Object;
    :goto_2
    goto :goto_3

    .line 3417
    :catchall_0
    move-exception v0

    .line 3418
    .local v0, "ex":Ljava/lang/Throwable;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "RHINO USAGE WARNING: onExit terminated with exception"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3419
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 3422
    .end local v0    # "ex":Ljava/lang/Throwable;
    :cond_5
    :goto_3
    return-void
.end method

.method private static freezeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;Z)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "stackTop"    # I
    .param p3, "generatorState"    # Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .param p4, "yieldStar"    # Z

    .line 3213
    iget v0, p3, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    .line 3218
    const/4 v0, 0x1

    iput-boolean v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 3219
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v1, v1, p2

    iput-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 3220
    iget-object v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p2

    iput-wide v2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 3221
    iput p2, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3222
    iget v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    sub-int/2addr v1, v0

    iput v1, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3223
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->exitActivationFunction(Lorg/mozilla/javascript/Context;)V

    .line 3224
    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v1, :cond_0

    iget-object v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-wide v0, p1, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 3227
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    :goto_0
    nop

    .line 3228
    .local v0, "result":Ljava/lang/Object;
    if-eqz p4, :cond_1

    .line 3229
    new-instance v1, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;-><init>(Ljava/lang/Object;)V

    return-object v1

    .line 3231
    :cond_1
    return-object v0

    .line 3215
    .end local v0    # "result":Ljava/lang/Object;
    :cond_2
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.yield.closing"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;
    .locals 5
    .param p0, "stack"    # [Ljava/lang/Object;
    .param p1, "sDbl"    # [D
    .param p2, "shift"    # I
    .param p3, "count"    # I

    .line 3651
    if-nez p3, :cond_0

    .line 3652
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    return-object v0

    .line 3654
    :cond_0
    new-array v0, p3, [Ljava/lang/Object;

    .line 3655
    .local v0, "args":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, p3, :cond_2

    .line 3656
    aget-object v2, p0, p2

    .line 3657
    .local v2, "val":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v2, v3, :cond_1

    .line 3658
    aget-wide v3, p1, p2

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    .line 3660
    :cond_1
    aput-object v2, v0, v1

    .line 3655
    .end local v2    # "val":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 3662
    .end local v1    # "i":I
    :cond_2
    return-object v0
.end method

.method static getEncodedSource(Lorg/mozilla/javascript/InterpreterData;)Ljava/lang/String;
    .locals 3
    .param p0, "idata"    # Lorg/mozilla/javascript/InterpreterData;

    .line 1041
    iget-object v0, p0, Lorg/mozilla/javascript/InterpreterData;->encodedSource:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1042
    const/4 v0, 0x0

    return-object v0

    .line 1044
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/InterpreterData;->encodedSource:Ljava/lang/String;

    iget v1, p0, Lorg/mozilla/javascript/InterpreterData;->encodedSourceStart:I

    iget v2, p0, Lorg/mozilla/javascript/InterpreterData;->encodedSourceEnd:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getExceptionHandler(Lorg/mozilla/javascript/Interpreter$CallFrame;Z)I
    .locals 10
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "onlyFinally"    # Z

    .line 465
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 466
    .local v0, "exceptionTable":[I
    if-nez v0, :cond_0

    .line 468
    const/4 v1, -0x1

    return v1

    .line 474
    :cond_0
    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 477
    .local v1, "pc":I
    const/4 v3, -0x1

    .local v3, "best":I
    const/4 v4, 0x0

    .local v4, "bestStart":I
    const/4 v5, 0x0

    .line 478
    .local v5, "bestEnd":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    array-length v7, v0

    if-eq v6, v7, :cond_7

    .line 479
    add-int/lit8 v7, v6, 0x0

    aget v7, v0, v7

    .line 480
    .local v7, "start":I
    add-int/lit8 v8, v6, 0x1

    aget v8, v0, v8

    .line 481
    .local v8, "end":I
    if-gt v7, v1, :cond_6

    if-lt v1, v8, :cond_1

    .line 482
    goto :goto_1

    .line 484
    :cond_1
    if-eqz p1, :cond_2

    add-int/lit8 v9, v6, 0x3

    aget v9, v0, v9

    if-eq v9, v2, :cond_2

    .line 485
    goto :goto_1

    .line 487
    :cond_2
    if-ltz v3, :cond_5

    .line 491
    if-ge v5, v8, :cond_3

    .line 492
    goto :goto_1

    .line 495
    :cond_3
    if-le v4, v7, :cond_4

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 496
    :cond_4
    if-ne v5, v8, :cond_5

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 498
    :cond_5
    move v3, v6

    .line 499
    move v4, v7

    .line 500
    move v5, v8

    .line 478
    .end local v7    # "start":I
    .end local v8    # "end":I
    :cond_6
    :goto_1
    add-int/lit8 v6, v6, 0x6

    goto :goto_0

    .line 502
    .end local v6    # "i":I
    :cond_7
    return v3
.end method

.method private static getIndex([BI)I
    .locals 2
    .param p0, "iCode"    # [B
    .param p1, "pc"    # I

    .line 454
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static getInt([BI)I
    .locals 2
    .param p0, "iCode"    # [B
    .param p1, "pc"    # I

    .line 458
    aget-byte v0, p0, p1

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method static getLineNumbers(Lorg/mozilla/javascript/InterpreterData;)[I
    .locals 8
    .param p0, "data"    # Lorg/mozilla/javascript/InterpreterData;

    .line 847
    new-instance v0, Lorg/mozilla/javascript/UintMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/UintMap;-><init>()V

    .line 849
    .local v0, "presentLines":Lorg/mozilla/javascript/UintMap;
    iget-object v1, p0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 850
    .local v1, "iCode":[B
    array-length v2, v1

    .line 851
    .local v2, "iCodeLength":I
    const/4 v3, 0x0

    .local v3, "pc":I
    :goto_0
    if-eq v3, v2, :cond_2

    .line 852
    aget-byte v4, v1, v3

    .line 853
    .local v4, "bytecode":I
    invoke-static {v4}, Lorg/mozilla/javascript/Interpreter;->bytecodeSpan(I)I

    move-result v5

    .line 854
    .local v5, "span":I
    const/16 v6, -0x1a

    if-ne v4, v6, :cond_1

    .line 855
    const/4 v6, 0x3

    if-eq v5, v6, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 856
    :cond_0
    add-int/lit8 v6, v3, 0x1

    invoke-static {v1, v6}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v6

    .line 857
    .local v6, "line":I
    const/4 v7, 0x0

    invoke-virtual {v0, v6, v7}, Lorg/mozilla/javascript/UintMap;->put(II)V

    .line 859
    .end local v6    # "line":I
    :cond_1
    add-int/2addr v3, v5

    .line 860
    .end local v4    # "bytecode":I
    .end local v5    # "span":I
    goto :goto_0

    .line 862
    .end local v3    # "pc":I
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/UintMap;->getKeys()[I

    move-result-object v3

    return-object v3
.end method

.method private static getShort([BI)I
    .locals 2
    .param p0, "iCode"    # [B
    .param p1, "pc"    # I

    .line 450
    aget-byte v0, p0, p1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "callerScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "argsDbl"    # [D
    .param p5, "argShift"    # I
    .param p6, "argCount"    # I
    .param p7, "fnOrScript"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p8, "parentFrame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3336
    move-object v7, p0

    new-instance v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-object v8, p2

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-direct {v0, p0, p2, v9, v10}, Lorg/mozilla/javascript/Interpreter$CallFrame;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)V

    move-object v11, v0

    .line 3337
    .local v11, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/Interpreter$CallFrame;->initializeArgs(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DII)V

    .line 3338
    const/4 v0, 0x0

    move-object v1, p3

    invoke-static {p0, v11, p3, v0}, Lorg/mozilla/javascript/Interpreter;->enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V

    .line 3339
    return-object v11
.end method

.method private static initFrameForApplyOrCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DIILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/InterpretedFunction;)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "indexReg"    # I
    .param p3, "stack"    # [Ljava/lang/Object;
    .param p4, "sDbl"    # [D
    .param p5, "stackTop"    # I
    .param p6, "op"    # I
    .param p7, "calleeScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p8, "ifun"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p9, "iApplyCallable"    # Lorg/mozilla/javascript/InterpretedFunction;

    .line 3268
    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move/from16 v10, p2

    move/from16 v11, p5

    move/from16 v12, p6

    if-eqz v10, :cond_1

    .line 3269
    add-int/lit8 v1, v11, 0x2

    aget-object v1, p3, v1

    .line 3270
    .local v1, "obj":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v2, :cond_0

    add-int/lit8 v2, v11, 0x2

    aget-wide v2, p4, v2

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3271
    :cond_0
    iget-object v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v9, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toObjectOrNull(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 3272
    .local v1, "applyThis":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0

    .line 3273
    .end local v1    # "applyThis":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    const/4 v1, 0x0

    .line 3275
    .restart local v1    # "applyThis":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    if-nez v1, :cond_2

    .line 3277
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptRuntime;->getTopCallScope(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    move-object v13, v1

    goto :goto_1

    .line 3275
    :cond_2
    move-object v13, v1

    .line 3279
    .end local v1    # "applyThis":Lorg/mozilla/javascript/Scriptable;
    .local v13, "applyThis":Lorg/mozilla/javascript/Scriptable;
    :goto_1
    const/16 v1, -0x37

    if-ne v12, v1, :cond_3

    .line 3280
    const/4 v1, 0x0

    invoke-static {v9, v0, v1}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    .line 3281
    iget-object v0, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-object v14, v0

    .end local p1    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto :goto_2

    .line 3283
    .end local v0    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local p1    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_3
    iput v11, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3284
    iput v12, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    move-object v14, v0

    .line 3287
    .end local p1    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v14, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_2
    invoke-static/range {p8 .. p8}, Lorg/mozilla/javascript/BaseFunction;->isApply(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_5

    .line 3288
    if-ge v10, v1, :cond_4

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v11, 0x3

    aget-object v0, p3, v0

    .line 3291
    invoke-static {v9, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getApplyArguments(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    :goto_3
    move-object v15, v0

    .line 3292
    .local v15, "callArgs":[Ljava/lang/Object;
    array-length v6, v15

    .line 3293
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object v2, v13

    move-object v3, v15

    move-object/from16 v7, p9

    move-object v8, v14

    invoke-static/range {v0 .. v8}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 3303
    .end local v15    # "callArgs":[Ljava/lang/Object;
    .local v0, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto :goto_6

    .line 3305
    .end local v0    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_5
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_4
    if-ge v0, v10, :cond_6

    .line 3306
    add-int/lit8 v2, v11, 0x1

    add-int/2addr v2, v0

    add-int/lit8 v3, v11, 0x2

    add-int/2addr v3, v0

    aget-object v3, p3, v3

    aput-object v3, p3, v2

    .line 3307
    add-int/lit8 v2, v11, 0x1

    add-int/2addr v2, v0

    add-int/lit8 v3, v11, 0x2

    add-int/2addr v3, v0

    aget-wide v3, p4, v3

    aput-wide v3, p4, v2

    .line 3305
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 3309
    .end local v0    # "i":I
    :cond_6
    if-ge v10, v1, :cond_7

    const/4 v0, 0x0

    goto :goto_5

    :cond_7
    add-int/lit8 v0, v10, -0x1

    :goto_5
    move v6, v0

    .line 3310
    .local v6, "argCount":I
    add-int/lit8 v5, v11, 0x2

    .line 3311
    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object v2, v13

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v7, p9

    move-object v8, v14

    invoke-static/range {v0 .. v8}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 3323
    .end local v6    # "argCount":I
    .local v0, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_6
    return-object v0
.end method

.method private static initFrameForNoSuchMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DIILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;Lorg/mozilla/javascript/InterpretedFunction;)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 19
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "indexReg"    # I
    .param p3, "stack"    # [Ljava/lang/Object;
    .param p4, "sDbl"    # [D
    .param p5, "stackTop"    # I
    .param p6, "op"    # I
    .param p7, "funThisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p8, "calleeScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p9, "noSuchMethodShim"    # Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .param p10, "ifun"    # Lorg/mozilla/javascript/InterpretedFunction;

    .line 3038
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    move/from16 v12, p5

    move/from16 v13, p6

    const/4 v0, 0x0

    .line 3041
    .local v0, "argsArray":[Ljava/lang/Object;
    add-int/lit8 v1, v12, 0x2

    .line 3042
    .local v1, "shift":I
    new-array v14, v11, [Ljava/lang/Object;

    .line 3043
    .local v14, "elements":[Ljava/lang/Object;
    const/4 v2, 0x0

    move v15, v1

    .end local v1    # "shift":I
    .local v2, "i":I
    .local v15, "shift":I
    :goto_0
    if-ge v2, v11, :cond_1

    .line 3044
    aget-object v1, p3, v15

    .line 3045
    .local v1, "val":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v1, v3, :cond_0

    .line 3046
    aget-wide v3, p4, v15

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    .line 3048
    :cond_0
    aput-object v1, v14, v2

    .line 3043
    .end local v1    # "val":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 3050
    .end local v2    # "i":I
    :cond_1
    const/4 v1, 0x2

    new-array v8, v1, [Ljava/lang/Object;

    .line 3051
    .end local v0    # "argsArray":[Ljava/lang/Object;
    .local v8, "argsArray":[Ljava/lang/Object;
    const/4 v0, 0x0

    move-object/from16 v7, p9

    iget-object v1, v7, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;->methodName:Ljava/lang/String;

    aput-object v1, v8, v0

    .line 3052
    move-object/from16 v6, p8

    invoke-virtual {v9, v6, v14}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v8, v1

    .line 3055
    move-object/from16 v0, p1

    .line 3056
    .local v0, "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/16 v5, -0x37

    if-ne v13, v5, :cond_2

    .line 3057
    iget-object v0, v10, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3058
    const/4 v1, 0x0

    invoke-static {v9, v10, v1}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    move-object/from16 v16, v0

    goto :goto_1

    .line 3056
    :cond_2
    move-object/from16 v16, v0

    .line 3062
    .end local v0    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v16, "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_1
    nop

    .line 3063
    const/4 v4, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, p8

    move-object/from16 v2, p7

    move-object v3, v8

    move/from16 v5, v17

    move/from16 v6, v18

    move-object/from16 v7, p10

    move-object/from16 v17, v8

    .end local v8    # "argsArray":[Ljava/lang/Object;
    .local v17, "argsArray":[Ljava/lang/Object;
    move-object/from16 v8, v16

    invoke-static/range {v0 .. v8}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 3065
    .local v0, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/16 v1, -0x37

    if-eq v13, v1, :cond_3

    .line 3066
    iput v12, v10, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3067
    iput v13, v10, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 3069
    :cond_3
    return-object v0
.end method

.method private static initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "parent"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p3, "index"    # I

    .line 1050
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/InterpretedFunction;->createFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v0

    .line 1051
    .local v0, "fn":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v1, v0, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    iget-object v2, p2, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v2, v2, Lorg/mozilla/javascript/InterpreterData;->evalScriptFlag:Z

    invoke-static {p0, p1, v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;IZ)V

    .line 1053
    return-void
.end method

.method static interpret(Lorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p0, "ifun"    # Lorg/mozilla/javascript/InterpretedFunction;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 1061
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->hasTopCall(Lorg/mozilla/javascript/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1063
    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    iget-object v1, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    .line 1064
    iget-object v0, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1065
    .local v0, "savedDomain":Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    iput-object v1, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1067
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityController:Lorg/mozilla/javascript/SecurityController;

    iget-object v3, p0, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    move-object v4, p1

    move-object v5, p0

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-virtual/range {v2 .. v8}, Lorg/mozilla/javascript/SecurityController;->callWithDomain(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1070
    iput-object v0, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1067
    return-object v1

    .line 1070
    :catchall_0
    move-exception v1

    iput-object v0, p1, Lorg/mozilla/javascript/Context;->interpreterSecurityDomain:Ljava/lang/Object;

    .line 1071
    throw v1

    .line 1074
    .end local v0    # "savedDomain":Ljava/lang/Object;
    :cond_1
    array-length v8, p4

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v9, p0

    invoke-static/range {v2 .. v10}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v0

    .line 1075
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-boolean v1, p1, Lorg/mozilla/javascript/Context;->isContinuationsTopCall:Z

    iput-boolean v1, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->isContinuationsTopFrame:Z

    .line 1076
    const/4 v1, 0x0

    iput-boolean v1, p1, Lorg/mozilla/javascript/Context;->isContinuationsTopCall:Z

    .line 1078
    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method private static interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 51
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p2, "throwable"    # Ljava/lang/Object;

    .line 1140
    move-object/from16 v14, p0

    move-object/from16 v1, p2

    sget-object v13, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    .line 1141
    .local v13, "DBL_MRK":Ljava/lang/Object;
    sget-object v12, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1143
    .local v12, "undefined":Ljava/lang/Object;
    iget v2, v14, Lorg/mozilla/javascript/Context;->instructionThreshold:I

    const/4 v10, 0x1

    if-eqz v2, :cond_0

    move v2, v10

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v9, v2

    .line 1146
    .local v9, "instructionCounting":Z
    const/16 v19, 0x64

    .line 1148
    .local v19, "INVOCATION_COST":I
    const/16 v20, 0x64

    .line 1150
    .local v20, "EXCEPTION_COST":I
    const/4 v2, 0x0

    .line 1151
    .local v2, "stringReg":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1152
    .local v3, "bigIntReg":Ljava/math/BigInteger;
    const/4 v4, -0x1

    .line 1154
    .local v4, "indexReg":I
    iget-object v5, v14, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-eqz v5, :cond_2

    .line 1157
    iget-object v5, v14, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    if-nez v5, :cond_1

    .line 1158
    new-instance v5, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v5}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v5, v14, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    .line 1160
    :cond_1
    iget-object v5, v14, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    iget-object v6, v14, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    .line 1170
    :cond_2
    const/4 v5, 0x0

    .line 1171
    .local v5, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    if-eqz v1, :cond_4

    .line 1172
    instance-of v6, v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;

    if-eqz v6, :cond_3

    .line 1173
    move-object v5, v1

    check-cast v5, Lorg/mozilla/javascript/Interpreter$GeneratorState;

    .line 1176
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    move-object/from16 v7, p1

    invoke-static {v14, v7, v6, v10}, Lorg/mozilla/javascript/Interpreter;->enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V

    .line 1177
    const/4 v1, 0x0

    move-object v8, v5

    .end local p2    # "throwable":Ljava/lang/Object;
    .local v1, "throwable":Ljava/lang/Object;
    goto :goto_2

    .line 1178
    .end local v1    # "throwable":Ljava/lang/Object;
    .restart local p2    # "throwable":Ljava/lang/Object;
    :cond_3
    move-object/from16 v7, p1

    instance-of v6, v1, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    if-nez v6, :cond_5

    .line 1180
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_1

    .line 1171
    :cond_4
    move-object/from16 v7, p1

    .line 1184
    :cond_5
    :goto_1
    move-object v8, v5

    .end local v5    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local p2    # "throwable":Ljava/lang/Object;
    .restart local v1    # "throwable":Ljava/lang/Object;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :goto_2
    const/4 v5, 0x0

    .line 1185
    .local v5, "interpreterResult":Ljava/lang/Object;
    const-wide/16 v15, 0x0

    move-object/from16 v21, v5

    move-wide/from16 v22, v15

    .line 1192
    .end local v5    # "interpreterResult":Ljava/lang/Object;
    .end local p1    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v21, "interpreterResult":Ljava/lang/Object;
    .local v22, "interpreterResultDbl":D
    :goto_3
    const/4 v15, 0x0

    if-eqz v1, :cond_6

    .line 1196
    :try_start_0
    invoke-static {v14, v1, v7, v4, v9}, Lorg/mozilla/javascript/Interpreter;->processThrowable(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Interpreter$CallFrame;IZ)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v16

    move-object/from16 v7, v16

    .line 1197
    iget-object v5, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->throwable:Ljava/lang/Object;

    move-object v1, v5

    .line 1198
    iput-object v15, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->throwable:Ljava/lang/Object;

    move-object/from16 v24, v1

    goto :goto_4

    .line 2475
    :catchall_0
    move-exception v0

    move-object v5, v0

    move/from16 v42, v9

    move/from16 v25, v10

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 1200
    :cond_6
    if-nez v8, :cond_7

    iget-boolean v5, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-eqz v5, :cond_7

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1205
    :cond_7
    move-object/from16 v24, v1

    .end local v1    # "throwable":Ljava/lang/Object;
    .local v24, "throwable":Ljava/lang/Object;
    :goto_4
    :try_start_1
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    move-object v5, v1

    .line 1206
    .local v5, "stack":[Ljava/lang/Object;
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    .line 1207
    .local v1, "sDbl":[D
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->varSource:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    move-object v11, v15

    move-object v15, v6

    .line 1208
    .local v15, "vars":[Ljava/lang/Object;
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->varSource:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    move-object/from16 v16, v6

    .line 1209
    .local v16, "varDbls":[D
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->varSource:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->stackAttributes:[I

    move-object/from16 v17, v6

    .line 1210
    .local v17, "varAttributes":[I
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1211
    .local v6, "iCode":[B
    iget-object v11, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v11, v11, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    move-object/from16 v33, v11

    .line 1212
    .local v33, "strings":[Ljava/lang/String;
    iget-object v11, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v11, v11, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    move-object/from16 v34, v11

    .line 1218
    .local v34, "bigInts":[Ljava/math/BigInteger;
    iget v11, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 1221
    .local v11, "stackTop":I
    iput-object v7, v14, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_55

    move-object/from16 v35, v3

    move v3, v11

    move-object v11, v2

    .line 1229
    .end local v2    # "stringReg":Ljava/lang/String;
    .local v3, "stackTop":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v35, "bigIntReg":Ljava/math/BigInteger;
    :goto_5
    :try_start_2
    iget v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_54

    add-int/lit8 v10, v2, 0x1

    :try_start_3
    iput v10, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v2, v6, v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_53

    move v10, v2

    .line 1234
    .local v10, "op":I
    const-wide/16 v28, 0x0

    const/4 v2, 0x4

    packed-switch v10, :pswitch_data_0

    .line 2436
    :pswitch_0
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .local v14, "stack":[Ljava/lang/Object;
    .local v37, "undefined":Ljava/lang/Object;
    .local v42, "instructionCounting":Z
    :try_start_4
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_52

    goto/16 :goto_2f

    .line 1234
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v12

    move-object/from16 v38, v15

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/16 v18, 0x0

    move-object v15, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move/from16 v50, v4

    move-object v4, v1

    move/from16 v1, v50

    goto/16 :goto_29

    .line 1994
    :pswitch_2
    add-int/lit8 v3, v3, 0x1

    :try_start_5
    aput-object v35, v5, v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1995
    const/4 v10, 0x1

    goto :goto_5

    .line 2475
    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    :catchall_1
    move-exception v0

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v37, v12

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    const/16 v18, 0x0

    const/16 v25, 0x1

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 2196
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .restart local v10    # "op":I
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_3
    nop

    .line 2197
    move-object v2, v1

    .end local v1    # "sDbl":[D
    .local v2, "sDbl":[D
    move-object/from16 v1, p0

    move-object/from16 v36, v2

    .end local v2    # "sDbl":[D
    .local v36, "sDbl":[D
    move-object v2, v7

    move/from16 v37, v3

    .end local v3    # "stackTop":I
    .local v37, "stackTop":I
    move-object v3, v5

    move/from16 v31, v4

    .end local v4    # "indexReg":I
    .local v31, "indexReg":I
    move-object/from16 v4, v36

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0x64

    move-object v15, v5

    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v15, "stack":[Ljava/lang/Object;
    .local v32, "undefined":Ljava/lang/Object;
    .local v38, "vars":[Ljava/lang/Object;
    move/from16 v5, v37

    move-object v12, v6

    .end local v6    # "iCode":[B
    .local v12, "iCode":[B
    move/from16 v6, v31

    :try_start_6
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doRefNsName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DII)I

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move v3, v1

    .line 2198
    .end local v37    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v6, v12

    move-object v5, v15

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v1, v36

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v10    # "op":I
    .end local v12    # "iCode":[B
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "sDbl":[D
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_2
    move-exception v0

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    const/16 v18, 0x0

    const/16 v25, 0x1

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 2186
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_4
    move-object/from16 v36, v1

    move/from16 v37, v3

    move/from16 v31, v4

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "sDbl":[D
    .restart local v37    # "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    move/from16 v6, v37

    .end local v37    # "stackTop":I
    .local v6, "stackTop":I
    :try_start_7
    aget-object v1, v15, v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 2187
    .local v1, "name":Ljava/lang/Object;
    if-ne v1, v13, :cond_8

    .line 2188
    move-object/from16 v5, v36

    .end local v36    # "sDbl":[D
    .local v5, "sDbl":[D
    :try_start_8
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    move-object v1, v2

    goto :goto_6

    .line 2187
    .end local v5    # "sDbl":[D
    .restart local v36    # "sDbl":[D
    :cond_8
    move-object/from16 v5, v36

    .line 2189
    .end local v36    # "sDbl":[D
    .restart local v5    # "sDbl":[D
    :goto_6
    :try_start_9
    iget-object v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 2190
    move/from16 v4, v31

    .end local v31    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_a
    invoke-static {v1, v14, v2, v4}, Lorg/mozilla/javascript/ScriptRuntime;->nameRef(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Ref;

    move-result-object v2

    aput-object v2, v15, v6

    .line 2191
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2475
    .end local v1    # "name":Ljava/lang/Object;
    .end local v4    # "indexReg":I
    .end local v5    # "sDbl":[D
    .end local v6    # "stackTop":I
    .end local v10    # "op":I
    .end local v12    # "iCode":[B
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    :catchall_3
    move-exception v0

    move/from16 v4, v31

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    const/16 v18, 0x0

    const/16 v25, 0x1

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    .end local v31    # "indexReg":I
    .restart local v4    # "indexReg":I
    goto/16 :goto_31

    .line 2180
    .end local v32    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_5
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    invoke-static {v14, v15, v5, v6, v4}, Lorg/mozilla/javascript/Interpreter;->doRefNsMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I

    move-result v1

    move v3, v1

    .line 2181
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2174
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_6
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    invoke-static {v14, v15, v5, v6, v4}, Lorg/mozilla/javascript/Interpreter;->doRefMember(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;[DII)I

    move-result v1

    move v3, v1

    .line 2175
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2338
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_7
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 2339
    .local v1, "value":Ljava/lang/Object;
    if-eq v1, v13, :cond_9

    .line 2340
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->escapeTextValue(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v6

    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2339
    :cond_9
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2329
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_8
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 2330
    .local v1, "value":Ljava/lang/Object;
    if-eq v1, v13, :cond_a

    .line 2331
    nop

    .line 2332
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->escapeAttributeValue(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v6

    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2330
    :cond_a
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2321
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_9
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 2322
    .local v1, "value":Ljava/lang/Object;
    if-ne v1, v13, :cond_b

    .line 2323
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 2324
    :cond_b
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->setDefaultNamespace(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v15, v6

    .line 2325
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2163
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_a
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 2164
    .local v1, "obj":Ljava/lang/Object;
    if-ne v1, v13, :cond_c

    .line 2165
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 2166
    :cond_c
    iget-object v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2167
    invoke-static {v1, v11, v14, v2}, Lorg/mozilla/javascript/ScriptRuntime;->specialRef(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Ref;

    move-result-object v2

    aput-object v2, v15, v6

    .line 2169
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 1644
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_b
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    check-cast v1, Lorg/mozilla/javascript/Ref;

    .line 1645
    .local v1, "ref":Lorg/mozilla/javascript/Ref;
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->refDel(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v15, v6

    .line 1646
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 1633
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_c
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 1634
    .local v1, "value":Ljava/lang/Object;
    if-ne v1, v13, :cond_d

    .line 1635
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1636
    :cond_d
    add-int/lit8 v3, v6, -0x1

    .line 1637
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    aget-object v2, v15, v3

    check-cast v2, Lorg/mozilla/javascript/Ref;

    .line 1638
    .local v2, "ref":Lorg/mozilla/javascript/Ref;
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1639
    invoke-static {v2, v1, v14, v6}, Lorg/mozilla/javascript/ScriptRuntime;->refSet(Lorg/mozilla/javascript/Ref;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v15, v3

    .line 1640
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 1627
    .end local v2    # "ref":Lorg/mozilla/javascript/Ref;
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_d
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    check-cast v1, Lorg/mozilla/javascript/Ref;

    .line 1628
    .local v1, "ref":Lorg/mozilla/javascript/Ref;
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->refGet(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v15, v6

    .line 1629
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 1462
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_e
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2b

    .line 2076
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_f
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    aput-object v1, v15, v3

    .line 2077
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2151
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_10
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    iget v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v4, v1

    .line 2152
    aget-object v1, v15, v4

    .line 2153
    .local v1, "val":Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .line 2154
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    const/16 v2, 0x3e

    if-ne v10, v2, :cond_e

    .line 2156
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->enumNext(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_7

    .line 2157
    :cond_e
    invoke-static {v1, v14}, Lorg/mozilla/javascript/ScriptRuntime;->enumId(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    :goto_7
    aput-object v2, v15, v3

    .line 2158
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2130
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_11
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 2131
    .local v1, "lhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_f

    .line 2132
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 2133
    :cond_f
    add-int/lit8 v3, v6, -0x1

    .line 2134
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v4, v2

    .line 2135
    const/16 v2, 0x3a

    if-ne v10, v2, :cond_10

    const/4 v2, 0x0

    goto :goto_8

    :cond_10
    const/16 v2, 0x3b

    if-ne v10, v2, :cond_11

    const/4 v2, 0x1

    goto :goto_8

    :cond_11
    const/16 v2, 0x3d

    if-ne v10, v2, :cond_12

    const/4 v2, 0x6

    goto :goto_8

    :cond_12
    const/4 v2, 0x2

    .line 2144
    .local v2, "enumType":I
    :goto_8
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2145
    invoke-static {v1, v14, v6, v2}, Lorg/mozilla/javascript/ScriptRuntime;->enumInit(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v15, v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 2146
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2475
    .end local v1    # "lhs":Ljava/lang/Object;
    .end local v2    # "enumType":I
    .end local v3    # "stackTop":I
    .end local v5    # "sDbl":[D
    .end local v10    # "op":I
    .end local v12    # "iCode":[B
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_4
    move-exception v0

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    const/16 v18, 0x0

    const/16 v25, 0x1

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 2104
    .end local v32    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_12
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, -0x1

    .line 2105
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    :try_start_b
    iget v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v4, v1

    .line 2107
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v1, v2

    if-eqz v1, :cond_13

    const/4 v1, 0x1

    goto :goto_9

    :cond_13
    const/4 v1, 0x0

    .line 2108
    .local v1, "afterFirstScope":Z
    :goto_9
    add-int/lit8 v2, v3, 0x1

    aget-object v2, v15, v2

    check-cast v2, Ljava/lang/Throwable;

    .line 2110
    .local v2, "caughtException":Ljava/lang/Throwable;
    if-nez v1, :cond_14

    .line 2111
    const/4 v6, 0x0

    .local v6, "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    goto :goto_a

    .line 2113
    .end local v6    # "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    :cond_14
    aget-object v6, v15, v4

    check-cast v6, Lorg/mozilla/javascript/Scriptable;

    .line 2115
    .restart local v6    # "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    :goto_a
    move/from16 p2, v1

    .end local v1    # "afterFirstScope":Z
    .local p2, "afterFirstScope":Z
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2116
    invoke-static {v2, v6, v11, v14, v1}, Lorg/mozilla/javascript/ScriptRuntime;->newCatchScope(Ljava/lang/Throwable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    aput-object v1, v15, v4

    .line 2122
    iget v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    const/16 v27, 0x1

    add-int/lit8 v1, v1, 0x1

    :try_start_c
    iput v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2123
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2475
    .end local v2    # "caughtException":Ljava/lang/Throwable;
    .end local v3    # "stackTop":I
    .end local v5    # "sDbl":[D
    .end local v6    # "lastCatchScope":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "op":I
    .end local v12    # "iCode":[B
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local p2    # "afterFirstScope":Z
    :catchall_5
    move-exception v0

    const/16 v27, 0x1

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 1234
    .end local v32    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_13
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move/from16 v2, v27

    move-object v8, v5

    move-object v9, v7

    move-object v13, v12

    move-object/from16 v7, v32

    const/4 v5, 0x0

    move v12, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v38

    goto/16 :goto_1a

    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_14
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move/from16 v3, v27

    move-object v8, v5

    move-object v9, v7

    move-object v13, v12

    move-object/from16 v7, v32

    const/4 v5, 0x0

    move v12, v10

    move-object v10, v14

    move-object v14, v15

    move v15, v6

    goto/16 :goto_19

    .line 1658
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_15
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .line 1659
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v4, v1

    .line 1660
    aget-object v1, v15, v4

    aput-object v1, v15, v3

    .line 1661
    aget-wide v1, v5, v4

    aput-wide v1, v5, v3

    .line 1662
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1342
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_16
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    invoke-static {v14, v10, v15, v5, v6}, Lorg/mozilla/javascript/Interpreter;->doInOrInstanceof(Lorg/mozilla/javascript/Context;I[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1343
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1327
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_17
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    iget v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/2addr v4, v1

    .line 1328
    aget-object v1, v15, v4

    .line 1329
    .end local v24    # "throwable":Ljava/lang/Object;
    .local v1, "throwable":Ljava/lang/Object;
    move/from16 v42, v9

    move-object/from16 v6, v21

    move/from16 v25, v27

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-wide/from16 v14, v22

    goto/16 :goto_32

    .line 1314
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v24    # "throwable":Ljava/lang/Object;
    :pswitch_18
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 1315
    .local v1, "value":Ljava/lang/Object;
    if-ne v1, v13, :cond_15

    .line 1316
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1317
    :cond_15
    add-int/lit8 v3, v6, -0x1

    .line 1319
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v12, v2}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v2

    .line 1320
    .local v2, "sourceLine":I
    new-instance v6, Lorg/mozilla/javascript/JavaScriptException;

    move/from16 p2, v3

    .end local v3    # "stackTop":I
    .local p2, "stackTop":I
    iget-object v3, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v6, v1, v3, v2}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    move-object v3, v6

    .line 1323
    .end local v24    # "throwable":Ljava/lang/Object;
    .local v3, "throwable":Ljava/lang/Object;
    move-object v1, v3

    move/from16 v42, v9

    move-object/from16 v6, v21

    move/from16 v25, v27

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-wide/from16 v14, v22

    goto/16 :goto_32

    .line 1525
    .end local v2    # "sourceLine":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local p2    # "stackTop":I
    .local v1, "sDbl":[D
    .local v3, "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v24    # "throwable":Ljava/lang/Object;
    :pswitch_19
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v14, v1, v11}, Lorg/mozilla/javascript/ScriptRuntime;->bind(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    aput-object v1, v15, v3

    .line 1526
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2223
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_1a
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsRegExpLiterals:[Ljava/lang/Object;

    aget-object v1, v1, v4

    .line 2224
    .local v1, "re":Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v14, v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v15, v3

    .line 2225
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1357
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_1b
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, -0x1

    .line 1358
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    invoke-static {v15, v5, v3}, Lorg/mozilla/javascript/Interpreter;->doShallowEquals([Ljava/lang/Object;[DI)Z

    move-result v1

    .line 1359
    .local v1, "valBln":Z
    const/16 v2, 0x2f

    if-ne v10, v2, :cond_16

    move/from16 v2, v27

    goto :goto_b

    :cond_16
    const/4 v2, 0x0

    :goto_b
    xor-int/2addr v1, v2

    .line 1360
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v15, v3

    .line 1361
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2082
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_1c
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v1, v15, v3

    .line 2083
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2079
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_1d
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v15, v3

    .line 2080
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2073
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_1e
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    aput-object v1, v15, v3

    .line 2074
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2070
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_1f
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    const/4 v1, 0x0

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    aput-object v1, v15, v3

    .line 2071
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1974
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_20
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    aput-object v11, v15, v3

    .line 1975
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1989
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_21
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .line 1990
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    aput-object v13, v15, v3

    .line 1991
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    aget-wide v28, v1, v4

    aput-wide v28, v5, v3

    .line 1992
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1997
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_22
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v14, v1, v11}, Lorg/mozilla/javascript/ScriptRuntime;->name(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v15, v3

    .line 1998
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1616
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_23
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    invoke-static {v14, v7, v15, v5, v6}, Lorg/mozilla/javascript/Interpreter;->doSetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1617
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1611
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_24
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    invoke-static {v14, v7, v15, v5, v6}, Lorg/mozilla/javascript/Interpreter;->doGetElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1612
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1582
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_25
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 1583
    .local v1, "rhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_17

    .line 1584
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1585
    :cond_17
    add-int/lit8 v3, v6, -0x1

    .line 1586
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    aget-object v2, v15, v3

    .line 1587
    .local v2, "lhs":Ljava/lang/Object;
    if-ne v2, v13, :cond_18

    .line 1588
    aget-wide v28, v5, v3

    invoke-static/range {v28 .. v29}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    move-object v2, v6

    .line 1589
    :cond_18
    iget-object v6, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1590
    invoke-static {v2, v11, v1, v14, v6}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProp(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v15, v3

    .line 1592
    move-object v1, v5

    move-object v6, v12

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 1562
    .end local v2    # "lhs":Ljava/lang/Object;
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_26
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 1563
    .local v1, "lhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_19

    .line 1564
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1565
    :cond_19
    iget-object v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1566
    invoke-static {v1, v11, v14, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectPropNoWarn(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v15, v6

    .line 1568
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 1572
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_27
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 1573
    .local v1, "lhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_1a

    .line 1574
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1575
    :cond_1a
    iget-object v2, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1576
    invoke-static {v1, v11, v14, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v15, v6

    .line 1578
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 1963
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_28
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    aget-object v1, v15, v6

    .line 1964
    .local v1, "lhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_1b

    .line 1965
    aget-wide v2, v5, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1966
    :cond_1b
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v6
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 1967
    move v3, v6

    move/from16 v42, v9

    move-object v6, v12

    move-object/from16 v37, v32

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v38

    move-object/from16 v50, v5

    move v5, v4

    move-object/from16 v4, v50

    goto/16 :goto_2e

    .line 2475
    .end local v1    # "lhs":Ljava/lang/Object;
    .end local v5    # "sDbl":[D
    .end local v6    # "stackTop":I
    .end local v10    # "op":I
    .end local v12    # "iCode":[B
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_6
    move-exception v0

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 1907
    .end local v32    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_29
    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    move-object v15, v5

    move-object v12, v6

    move-object v5, v1

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .local v5, "sDbl":[D
    .local v6, "stackTop":I
    .local v12, "iCode":[B
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    if-eqz v9, :cond_1c

    .line 1908
    :try_start_d
    iget v1, v14, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    const/16 v28, 0x64

    add-int/lit8 v1, v1, 0x64

    :try_start_e
    iput v1, v14, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_c

    .line 2475
    .end local v5    # "sDbl":[D
    .end local v6    # "stackTop":I
    .end local v10    # "op":I
    .end local v12    # "iCode":[B
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_7
    move-exception v0

    const/16 v28, 0x64

    move-object v5, v0

    move/from16 v42, v9

    move-object v2, v11

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    goto/16 :goto_31

    .line 1907
    .restart local v5    # "sDbl":[D
    .restart local v6    # "stackTop":I
    .restart local v10    # "op":I
    .restart local v12    # "iCode":[B
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    :cond_1c
    const/16 v28, 0x64

    .line 1912
    :goto_c
    sub-int/2addr v6, v4

    .line 1914
    :try_start_f
    aget-object v1, v15, v6

    move-object v3, v1

    .line 1915
    .local v3, "lhs":Ljava/lang/Object;
    nop

    instance-of v1, v3, Lorg/mozilla/javascript/InterpretedFunction;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_e

    if-eqz v1, :cond_1e

    .line 1916
    :try_start_10
    move-object v1, v3

    check-cast v1, Lorg/mozilla/javascript/InterpretedFunction;

    move-object v2, v1

    .line 1917
    .local v2, "f":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    move-object/from16 p1, v3

    .end local v3    # "lhs":Ljava/lang/Object;
    .local p1, "lhs":Ljava/lang/Object;
    iget-object v3, v2, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    if-ne v1, v3, :cond_1d

    .line 1918
    iget-object v1, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1919
    invoke-virtual {v2, v14, v1}, Lorg/mozilla/javascript/InterpretedFunction;->createObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    move-object/from16 v29, v1

    .line 1920
    .local v29, "newInstance":Lorg/mozilla/javascript/Scriptable;
    iget-object v3, v7, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    add-int/lit8 v30, v6, 0x1

    .line 1921
    move-object/from16 v1, p0

    move-object/from16 v31, v2

    .end local v2    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .local v31, "f":Lorg/mozilla/javascript/InterpretedFunction;
    move-object v2, v3

    move-object/from16 v36, v12

    move-object/from16 v12, p1

    .end local p1    # "lhs":Ljava/lang/Object;
    .local v12, "lhs":Ljava/lang/Object;
    .local v36, "iCode":[B
    move-object/from16 v3, v29

    move/from16 p1, v4

    .end local v4    # "indexReg":I
    .local p1, "indexReg":I
    move-object v4, v15

    move-object/from16 p2, v5

    .end local v5    # "sDbl":[D
    .local p2, "sDbl":[D
    move-object/from16 v37, v11

    move v11, v6

    .end local v6    # "stackTop":I
    .local v11, "stackTop":I
    .local v37, "stringReg":Ljava/lang/String;
    move/from16 v6, v30

    move-object/from16 v40, v7

    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v40, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move/from16 v7, p1

    move-object/from16 v41, v8

    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v41, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    move-object/from16 v8, v31

    move/from16 v42, v9

    .end local v9    # "instructionCounting":Z
    .restart local v42    # "instructionCounting":Z
    move-object/from16 v9, v40

    :try_start_11
    invoke-static/range {v1 .. v9}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v1

    .line 1932
    .local v1, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    aput-object v29, v15, v11
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 1933
    move-object/from16 v9, v40

    .end local v40    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :try_start_12
    iput v11, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 1934
    iput v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    .line 1935
    move-object v7, v1

    .line 1936
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move/from16 v4, p1

    move-object/from16 v1, v24

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_3

    .line 2475
    .end local v1    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v10    # "op":I
    .end local v11    # "stackTop":I
    .end local v12    # "lhs":Ljava/lang/Object;
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v29    # "newInstance":Lorg/mozilla/javascript/Scriptable;
    .end local v31    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local p2    # "sDbl":[D
    .restart local v40    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_8
    move-exception v0

    move-object/from16 v9, v40

    move/from16 v4, p1

    move-object v5, v0

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    const/16 v18, 0x0

    move-object/from16 v37, v32

    .end local v40    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_31

    .line 1917
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v2    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v4    # "indexReg":I
    .restart local v5    # "sDbl":[D
    .restart local v6    # "stackTop":I
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "iCode":[B
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .local p1, "lhs":Ljava/lang/Object;
    :cond_1d
    move-object/from16 v31, v2

    move-object/from16 p2, v5

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v36, v12

    move-object/from16 v12, p1

    move/from16 p1, v4

    move v11, v6

    move-object v9, v7

    .end local v2    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v4    # "indexReg":I
    .end local v5    # "sDbl":[D
    .end local v6    # "stackTop":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "stackTop":I
    .local v12, "lhs":Ljava/lang/Object;
    .restart local v31    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .local p1, "indexReg":I
    .restart local p2    # "sDbl":[D
    goto :goto_d

    .line 2475
    .end local v10    # "op":I
    .end local v12    # "lhs":Ljava/lang/Object;
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v31    # "f":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local p1    # "indexReg":I
    .end local p2    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .local v11, "stringReg":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move/from16 p1, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object v9, v7

    move-object v5, v0

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    const/16 v18, 0x0

    move-object/from16 v37, v32

    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v11    # "stringReg":Ljava/lang/String;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local p1    # "indexReg":I
    goto/16 :goto_31

    .line 1915
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local p1    # "indexReg":I
    .restart local v3    # "lhs":Ljava/lang/Object;
    .restart local v4    # "indexReg":I
    .restart local v5    # "sDbl":[D
    .restart local v6    # "stackTop":I
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .local v12, "iCode":[B
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    :cond_1e
    move/from16 p1, v4

    move-object/from16 p2, v5

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v36, v12

    move-object v12, v3

    move v11, v6

    move-object v9, v7

    .line 1939
    .end local v3    # "lhs":Ljava/lang/Object;
    .end local v4    # "indexReg":I
    .end local v5    # "sDbl":[D
    .end local v6    # "stackTop":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "stackTop":I
    .local v12, "lhs":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local p1    # "indexReg":I
    .restart local p2    # "sDbl":[D
    :goto_d
    :try_start_13
    instance-of v1, v12, Lorg/mozilla/javascript/Function;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_d

    if-nez v1, :cond_20

    .line 1940
    if-ne v12, v13, :cond_1f

    .line 1941
    move-object/from16 v8, p2

    .end local p2    # "sDbl":[D
    .local v8, "sDbl":[D
    :try_start_14
    aget-wide v1, v8, v11

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    move-object v3, v1

    .end local v12    # "lhs":Ljava/lang/Object;
    .restart local v3    # "lhs":Ljava/lang/Object;
    goto :goto_e

    .line 1940
    .end local v3    # "lhs":Ljava/lang/Object;
    .end local v8    # "sDbl":[D
    .restart local v12    # "lhs":Ljava/lang/Object;
    .restart local p2    # "sDbl":[D
    :cond_1f
    move-object/from16 v8, p2

    .end local p2    # "sDbl":[D
    .restart local v8    # "sDbl":[D
    move-object v3, v12

    .line 1942
    .end local v12    # "lhs":Ljava/lang/Object;
    .restart local v3    # "lhs":Ljava/lang/Object;
    :goto_e
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .end local v19    # "INVOCATION_COST":I
    .end local v20    # "EXCEPTION_COST":I
    .end local v21    # "interpreterResult":Ljava/lang/Object;
    .end local v22    # "interpreterResultDbl":D
    .end local v24    # "throwable":Ljava/lang/Object;
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v35    # "bigIntReg":Ljava/math/BigInteger;
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "indexReg":I
    throw v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 2475
    .end local v3    # "lhs":Ljava/lang/Object;
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v11    # "stackTop":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v19    # "INVOCATION_COST":I
    .restart local v20    # "EXCEPTION_COST":I
    .restart local v21    # "interpreterResult":Ljava/lang/Object;
    .restart local v22    # "interpreterResultDbl":D
    .restart local v24    # "throwable":Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v35    # "bigIntReg":Ljava/math/BigInteger;
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "indexReg":I
    :catchall_a
    move-exception v0

    move/from16 v4, p1

    move-object v5, v0

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    const/16 v18, 0x0

    move-object/from16 v37, v32

    goto/16 :goto_31

    .line 1944
    .restart local v10    # "op":I
    .restart local v11    # "stackTop":I
    .restart local v12    # "lhs":Ljava/lang/Object;
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local p2    # "sDbl":[D
    :cond_20
    move-object/from16 v8, p2

    .end local p2    # "sDbl":[D
    .restart local v8    # "sDbl":[D
    :try_start_15
    move-object v1, v12

    check-cast v1, Lorg/mozilla/javascript/Function;

    .line 1946
    .local v1, "fun":Lorg/mozilla/javascript/Function;
    instance-of v2, v1, Lorg/mozilla/javascript/IdFunctionObject;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    if-eqz v2, :cond_22

    .line 1947
    :try_start_16
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/IdFunctionObject;

    .line 1948
    .local v2, "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {v2}, Lorg/mozilla/javascript/NativeContinuation;->isContinuationConstructor(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 1949
    iget-object v3, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    .line 1950
    const/4 v7, 0x0

    :try_start_17
    invoke-static {v14, v4, v7}, Lorg/mozilla/javascript/Interpreter;->captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;

    move-result-object v4

    aput-object v4, v3, v11
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    .line 1952
    move/from16 v5, p1

    goto :goto_10

    .line 2475
    .end local v1    # "fun":Lorg/mozilla/javascript/Function;
    .end local v2    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v11    # "stackTop":I
    .end local v12    # "lhs":Ljava/lang/Object;
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_b
    move-exception v0

    move/from16 v4, p1

    move-object v5, v0

    move/from16 v18, v7

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    move-object/from16 v37, v32

    goto/16 :goto_31

    .line 1948
    .restart local v1    # "fun":Lorg/mozilla/javascript/Function;
    .restart local v2    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v8    # "sDbl":[D
    .restart local v10    # "op":I
    .restart local v11    # "stackTop":I
    .restart local v12    # "lhs":Ljava/lang/Object;
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    :cond_21
    const/4 v7, 0x0

    goto :goto_f

    .line 2475
    .end local v1    # "fun":Lorg/mozilla/javascript/Function;
    .end local v2    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v11    # "stackTop":I
    .end local v12    # "lhs":Ljava/lang/Object;
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_c
    move-exception v0

    const/4 v7, 0x0

    move/from16 v4, p1

    move-object v5, v0

    move/from16 v18, v7

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    move-object/from16 v37, v32

    goto/16 :goto_31

    .line 1946
    .restart local v1    # "fun":Lorg/mozilla/javascript/Function;
    .restart local v8    # "sDbl":[D
    .restart local v10    # "op":I
    .restart local v11    # "stackTop":I
    .restart local v12    # "lhs":Ljava/lang/Object;
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    :cond_22
    const/4 v7, 0x0

    .line 1956
    :goto_f
    add-int/lit8 v6, v11, 0x1

    .line 1957
    move/from16 v5, p1

    .end local p1    # "indexReg":I
    .local v5, "indexReg":I
    :try_start_18
    invoke-static {v15, v8, v6, v5}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v2

    .line 1958
    .local v2, "outArgs":[Ljava/lang/Object;
    iget-object v3, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v1, v14, v3, v2}, Lorg/mozilla/javascript/Function;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    aput-object v3, v15, v11

    .line 1959
    nop

    .line 1229
    .end local v1    # "fun":Lorg/mozilla/javascript/Function;
    .end local v2    # "outArgs":[Ljava/lang/Object;
    .end local v10    # "op":I
    .end local v12    # "lhs":Ljava/lang/Object;
    :goto_10
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move v3, v11

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v5    # "indexReg":I
    .end local v8    # "sDbl":[D
    .end local v11    # "stackTop":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local p1    # "indexReg":I
    :catchall_d
    move-exception v0

    move/from16 v5, p1

    const/4 v7, 0x0

    move v4, v5

    move/from16 v18, v7

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    move-object v5, v0

    move-object/from16 v37, v32

    .end local p1    # "indexReg":I
    .restart local v5    # "indexReg":I
    goto/16 :goto_31

    .end local v5    # "indexReg":I
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v4    # "indexReg":I
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .local v11, "stringReg":Ljava/lang/String;
    :catchall_e
    move-exception v0

    move v5, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object v9, v7

    const/4 v7, 0x0

    move/from16 v18, v7

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object v5, v0

    move-object/from16 v37, v32

    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v11    # "stringReg":Ljava/lang/String;
    .restart local v5    # "indexReg":I
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    goto/16 :goto_31

    .line 1497
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .local v3, "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_2a
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;

    move-result-object v1

    .line 1498
    .local v1, "rNum":Ljava/lang/Number;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->negate(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 1499
    .local v2, "rNegNum":Ljava/lang/Number;
    instance-of v3, v2, Ljava/math/BigInteger;

    if-eqz v3, :cond_23

    .line 1500
    aput-object v2, v15, v6

    move v3, v6

    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v32

    goto/16 :goto_2e

    .line 1502
    :cond_23
    aput-object v13, v15, v6

    .line 1503
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    aput-wide v3, v8, v6

    .line 1505
    move v3, v6

    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v32

    goto/16 :goto_2e

    .line 1490
    .end local v2    # "rNegNum":Ljava/lang/Number;
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_2b
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_double(Lorg/mozilla/javascript/Interpreter$CallFrame;I)D

    move-result-wide v1

    .line 1491
    .local v1, "rDbl":D
    aput-object v13, v15, v6

    .line 1492
    aput-wide v1, v8, v6

    .line 1493
    move v3, v6

    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v32

    goto/16 :goto_2e

    .line 1468
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_2c
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v15, v8, v6}, Lorg/mozilla/javascript/Interpreter;->doBitNOT(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1469
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1521
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_2d
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .line 1522
    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v1

    if-nez v1, :cond_24

    move/from16 v1, v27

    goto :goto_11

    :cond_24
    move v1, v7

    :goto_11
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v15, v6

    .line 1523
    move v3, v6

    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v32

    goto/16 :goto_2e

    .line 1517
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_2e
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v10, v15, v8, v6}, Lorg/mozilla/javascript/Interpreter;->doArithmetic(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1518
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1508
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_2f
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, -0x1

    .line 1509
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    invoke-static {v15, v8, v3, v14}, Lorg/mozilla/javascript/Interpreter;->doAdd([Ljava/lang/Object;[DILorg/mozilla/javascript/Context;)V

    .line 1510
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1482
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_30
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, -0x1

    invoke-static {v9, v3}, Lorg/mozilla/javascript/Interpreter;->stack_double(Lorg/mozilla/javascript/Interpreter$CallFrame;I)D

    move-result-wide v1

    .line 1483
    .local v1, "lDbl":D
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_int32(Lorg/mozilla/javascript/Interpreter$CallFrame;I)I

    move-result v3

    and-int/lit8 v3, v3, 0x1f

    .line 1484
    .local v3, "rIntValue":I
    add-int/lit8 v4, v6, -0x1

    .end local v6    # "stackTop":I
    .local v4, "stackTop":I
    aput-object v13, v15, v4

    .line 1485
    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(D)J

    move-result-wide v11

    ushr-long/2addr v11, v3

    long-to-double v11, v11

    aput-wide v11, v8, v4

    .line 1486
    move v3, v4

    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1336
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .local v3, "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_31
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v10, v15, v8, v6}, Lorg/mozilla/javascript/Interpreter;->doCompare(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_10

    move v3, v1

    .line 1337
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1348
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_32
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, -0x1

    .line 1349
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    :try_start_19
    invoke-static {v15, v8, v3}, Lorg/mozilla/javascript/Interpreter;->doEquals([Ljava/lang/Object;[DI)Z

    move-result v1
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    .line 1350
    .local v1, "valBln":Z
    const/16 v12, 0xd

    if-ne v10, v12, :cond_25

    move/from16 v2, v27

    goto :goto_12

    :cond_25
    move v2, v7

    :goto_12
    xor-int/2addr v1, v2

    .line 1351
    :try_start_1a
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v15, v3

    .line 1352
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v1    # "valBln":Z
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_f
    move-exception v0

    const/16 v12, 0xd

    move v4, v5

    move/from16 v18, v7

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    move-object v5, v0

    move-object/from16 v37, v32

    goto/16 :goto_31

    .line 1477
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_33
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    invoke-static {v9, v10, v15, v8, v6}, Lorg/mozilla/javascript/Interpreter;->doBitOp(Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v1
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_10

    move v3, v1

    .line 1478
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v11, v37

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_10
    move-exception v0

    move v4, v5

    move/from16 v18, v7

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v3, v35

    move-object/from16 v2, v37

    move-object/from16 v8, v41

    move-object v5, v0

    move-object/from16 v37, v32

    goto/16 :goto_31

    .line 1530
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v37    # "stringReg":Ljava/lang/String;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_34
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v11

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stringReg":Ljava/lang/String;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    :try_start_1b
    aget-object v1, v15, v6
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_11

    .line 1531
    .local v1, "rhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_26

    .line 1532
    :try_start_1c
    aget-wide v2, v8, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_10

    move-object v1, v2

    .line 1533
    :cond_26
    add-int/lit8 v3, v6, -0x1

    .line 1534
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    :try_start_1d
    aget-object v2, v15, v3

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    .line 1535
    .local v2, "lhs":Lorg/mozilla/javascript/Scriptable;
    const/16 v4, 0x8

    if-ne v10, v4, :cond_27

    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_11

    .line 1537
    move-object/from16 v11, v37

    .end local v37    # "stringReg":Ljava/lang/String;
    .restart local v11    # "stringReg":Ljava/lang/String;
    :try_start_1e
    invoke-static {v2, v1, v14, v4, v11}, Lorg/mozilla/javascript/ScriptRuntime;->setName(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_13

    .end local v11    # "stringReg":Ljava/lang/String;
    .restart local v37    # "stringReg":Ljava/lang/String;
    :cond_27
    move-object/from16 v11, v37

    .end local v37    # "stringReg":Ljava/lang/String;
    .restart local v11    # "stringReg":Ljava/lang/String;
    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1539
    invoke-static {v2, v1, v14, v4, v11}, Lorg/mozilla/javascript/ScriptRuntime;->strictSetName(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    :goto_13
    aput-object v4, v15, v3

    .line 1541
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v1    # "rhs":Ljava/lang/Object;
    .end local v2    # "lhs":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v37    # "stringReg":Ljava/lang/String;
    :catchall_11
    move-exception v0

    move-object/from16 v11, v37

    move v4, v5

    move/from16 v18, v7

    move-object v2, v11

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    .end local v37    # "stringReg":Ljava/lang/String;
    .restart local v11    # "stringReg":Ljava/lang/String;
    goto/16 :goto_31

    .line 1364
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_35
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, -0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1365
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1366
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1364
    :cond_28
    move v6, v5

    move v5, v7

    move v12, v10

    move-object/from16 v44, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v7, v32

    move-object/from16 v13, v36

    move-object/from16 v15, v38

    goto/16 :goto_1b

    .line 1370
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_36
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, -0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v1

    if-nez v1, :cond_29

    .line 1371
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1372
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1370
    :cond_29
    move v6, v5

    move v5, v7

    move v12, v10

    move-object/from16 v44, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v7, v32

    move-object/from16 v13, v36

    move-object/from16 v15, v38

    goto/16 :goto_1b

    .line 1383
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_37
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    move v12, v10

    move-object/from16 v44, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v13, v36

    move-object/from16 v15, v38

    move v6, v5

    move v5, v7

    move-object/from16 v7, v32

    goto/16 :goto_1b

    .line 1457
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_38
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    aget-object v1, v15, v6

    iput-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1458
    aget-wide v1, v8, v6

    iput-wide v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1459
    add-int/lit8 v3, v6, -0x1

    .line 1460
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v37, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    goto/16 :goto_2b

    .line 2097
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_39
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->leaveWith(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    iput-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2098
    move v3, v6

    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v37, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    goto/16 :goto_2e

    .line 2089
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_3a
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    aget-object v1, v15, v6

    .line 2090
    .local v1, "lhs":Ljava/lang/Object;
    if-ne v1, v13, :cond_2a

    .line 2091
    aget-wide v2, v8, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 2092
    :cond_2a
    add-int/lit8 v3, v6, -0x1

    .line 2093
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v14, v2}, Lorg/mozilla/javascript/ScriptRuntime;->enterWith(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    iput-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_12

    .line 2094
    move v4, v5

    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v1    # "lhs":Ljava/lang/Object;
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_12
    move-exception v0

    move v4, v5

    move/from16 v18, v7

    move-object v2, v11

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    goto/16 :goto_31

    .line 1557
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_3b
    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    move-object/from16 v1, p0

    move-object v2, v9

    move v3, v10

    move-object v4, v15

    move/from16 v31, v5

    .end local v5    # "indexReg":I
    .local v31, "indexReg":I
    move-object v5, v8

    move/from16 v37, v6

    .end local v6    # "stackTop":I
    .local v37, "stackTop":I
    :try_start_1f
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doDelName(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1558
    .end local v37    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1435
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_3c
    move/from16 v37, v3

    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v37    # "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    move/from16 v6, v37

    .end local v37    # "stackTop":I
    .local v6, "stackTop":I
    add-int/lit8 v3, v6, 0x1

    aget-object v1, v15, v6

    aput-object v1, v15, v3

    .line 1436
    add-int/lit8 v3, v6, 0x1

    aget-wide v1, v8, v6

    aput-wide v1, v8, v3

    .line 1437
    add-int/lit8 v3, v6, 0x1

    .line 1438
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1440
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_3d
    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, 0x1

    add-int/lit8 v1, v6, -0x1

    aget-object v1, v15, v1

    aput-object v1, v15, v3

    .line 1441
    add-int/lit8 v3, v6, 0x1

    add-int/lit8 v1, v6, -0x1

    aget-wide v1, v8, v1

    aput-wide v1, v8, v3

    .line 1442
    add-int/lit8 v3, v6, 0x2

    aget-object v1, v15, v6

    aput-object v1, v15, v3

    .line 1443
    add-int/lit8 v3, v6, 0x2

    aget-wide v1, v8, v6

    aput-wide v1, v8, v3

    .line 1444
    add-int/lit8 v3, v6, 0x2

    .line 1445
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1448
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_3e
    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    aget-object v1, v15, v6

    .line 1449
    .local v1, "o":Ljava/lang/Object;
    add-int/lit8 v3, v6, -0x1

    aget-object v2, v15, v3

    aput-object v2, v15, v6

    .line 1450
    add-int/lit8 v3, v6, -0x1

    aput-object v1, v15, v3

    .line 1451
    aget-wide v2, v8, v6

    .line 1452
    .local v2, "d":D
    add-int/lit8 v4, v6, -0x1

    aget-wide v4, v8, v4

    aput-wide v4, v8, v6

    .line 1453
    add-int/lit8 v4, v6, -0x1

    aput-wide v2, v8, v4

    .line 1454
    move v3, v6

    move/from16 v18, v7

    move-object v4, v8

    move-object v7, v13

    move-object v13, v14

    move-object v14, v15

    move/from16 v5, v31

    move-object/from16 v37, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    goto/16 :goto_2e

    .line 1425
    .end local v2    # "d":D
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_3f
    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    const/4 v1, 0x0

    aput-object v1, v15, v6

    .line 1426
    add-int/lit8 v3, v6, -0x1

    .line 1427
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1429
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_40
    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    aget-object v1, v15, v6

    iput-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1430
    aget-wide v1, v8, v6

    iput-wide v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1431
    const/4 v1, 0x0

    aput-object v1, v15, v6
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_13

    .line 1432
    add-int/lit8 v3, v6, -0x1

    .line 1433
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_13
    move-exception v0

    move-object v5, v0

    move/from16 v18, v7

    move-object v2, v11

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move/from16 v4, v31

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    goto/16 :goto_31

    .line 1376
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_41
    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    add-int/lit8 v3, v6, -0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    :try_start_20
    invoke-static {v9, v6}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_15

    if-nez v1, :cond_2b

    .line 1377
    :try_start_21
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_14

    const/4 v2, 0x2

    add-int/2addr v1, v2

    :try_start_22
    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1378
    move-object v1, v8

    move-object v7, v9

    move-object v5, v15

    move/from16 v10, v27

    move/from16 v4, v31

    move-object/from16 v12, v32

    move-object/from16 v6, v36

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_14
    move-exception v0

    const/4 v2, 0x2

    move-object v5, v0

    move/from16 v18, v7

    move-object v2, v11

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move/from16 v4, v31

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    goto/16 :goto_31

    .line 1380
    .restart local v3    # "stackTop":I
    .restart local v8    # "sDbl":[D
    .restart local v10    # "op":I
    .restart local v15    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    :cond_2b
    const/4 v2, 0x2

    add-int/lit8 v1, v3, -0x1

    const/4 v4, 0x0

    .end local v3    # "stackTop":I
    .local v1, "stackTop":I
    aput-object v4, v15, v3
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_13

    .line 1381
    move v3, v1

    move v5, v7

    move v12, v10

    move-object/from16 v44, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v15

    move/from16 v6, v31

    move-object/from16 v7, v32

    move-object/from16 v13, v36

    move-object/from16 v15, v38

    goto/16 :goto_1b

    .line 2475
    .end local v1    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "op":I
    .end local v15    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "iCode":[B
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_15
    move-exception v0

    const/4 v2, 0x2

    const/4 v4, 0x0

    move-object v5, v0

    move/from16 v18, v7

    move-object v2, v11

    move-object v7, v13

    move-object v13, v14

    move-object/from16 v1, v24

    move/from16 v25, v27

    move/from16 v4, v31

    move-object/from16 v37, v32

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    goto/16 :goto_31

    .line 2046
    .end local v31    # "indexReg":I
    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v12    # "undefined":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_42
    move/from16 v31, v4

    move-object/from16 v36, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v32, v12

    move-object/from16 v38, v15

    const/4 v2, 0x2

    const/4 v4, 0x0

    const/16 v12, 0xd

    const/16 v27, 0x1

    const/16 v28, 0x64

    move-object v8, v1

    move v6, v3

    move-object v15, v5

    move-object v9, v7

    const/4 v7, 0x0

    .line 2047
    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "undefined":Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v32    # "undefined":Ljava/lang/Object;
    .restart local v36    # "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    move v3, v10

    move/from16 v5, v27

    .end local v10    # "op":I
    .local v3, "op":I
    move-object/from16 v10, p0

    move v1, v2

    move-object v2, v4

    move v4, v7

    move-object v7, v11

    .end local v11    # "stringReg":Ljava/lang/String;
    .local v7, "stringReg":Ljava/lang/String;
    move-object v11, v9

    move-object/from16 v43, v32

    move-object/from16 v5, v36

    .end local v32    # "undefined":Ljava/lang/Object;
    .end local v36    # "iCode":[B
    .local v5, "iCode":[B
    .local v43, "undefined":Ljava/lang/Object;
    move-object v12, v15

    move-object v4, v13

    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "DBL_MRK":Ljava/lang/Object;
    move-object v13, v8

    move/from16 p2, v3

    move-object v3, v14

    .end local v3    # "op":I
    .local p2, "op":I
    move v14, v6

    move/from16 v18, v31

    move-object v2, v15

    move-object/from16 v15, v38

    .end local v38    # "vars":[Ljava/lang/Object;
    .local v2, "stack":[Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :try_start_23
    invoke-static/range {v10 .. v18}, Lorg/mozilla/javascript/Interpreter;->doVarIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I

    move-result v10

    move v6, v10

    .line 2057
    move-object v14, v3

    move-object v13, v4

    move v3, v6

    move-object v11, v7

    move-object v1, v8

    move-object v7, v9

    move/from16 v4, v31

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v12, v43

    const/4 v10, 0x1

    move-object v6, v5

    move-object v5, v2

    goto/16 :goto_5

    .line 2000
    .end local v2    # "stack":[Ljava/lang/Object;
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .end local p2    # "op":I
    .restart local v1    # "sDbl":[D
    .local v3, "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_43
    move/from16 v31, v4

    move-object v2, v5

    move-object v5, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move/from16 p2, v10

    move-object/from16 v43, v12

    move-object v4, v13

    move-object v8, v1

    move v6, v3

    move-object v9, v7

    move-object v7, v11

    move-object v3, v14

    const/4 v1, 0x2

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v2    # "stack":[Ljava/lang/Object;
    .local v4, "DBL_MRK":Ljava/lang/Object;
    .local v5, "iCode":[B
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v31    # "indexReg":I
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    .restart local p2    # "op":I
    add-int/lit8 v6, v6, 0x1

    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v11, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v11, v5, v11

    .line 2001
    invoke-static {v10, v7, v3, v11}, Lorg/mozilla/javascript/ScriptRuntime;->nameIncrDecr(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;I)Ljava/lang/Object;

    move-result-object v10

    aput-object v10, v2, v6

    .line 2003
    iget v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v11, 0x1

    add-int/2addr v10, v11

    iput v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_16

    .line 2004
    move-object v14, v3

    move-object v13, v4

    move v3, v6

    move-object v11, v7

    move-object v1, v8

    move-object v7, v9

    move/from16 v4, v31

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v12, v43

    const/4 v10, 0x1

    move-object v6, v5

    move-object v5, v2

    goto/16 :goto_5

    .line 2475
    .end local v2    # "stack":[Ljava/lang/Object;
    .end local v5    # "iCode":[B
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local p2    # "op":I
    :catchall_16
    move-exception v0

    move-object v5, v0

    move-object v13, v3

    move-object v2, v7

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_15

    .line 1596
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_44
    move/from16 v31, v4

    move-object v2, v5

    move-object v5, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move/from16 p2, v10

    move-object/from16 v43, v12

    move-object v4, v13

    move-object v8, v1

    move v6, v3

    move-object v9, v7

    move-object v7, v11

    move-object v3, v14

    const/4 v1, 0x2

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v2    # "stack":[Ljava/lang/Object;
    .local v4, "DBL_MRK":Ljava/lang/Object;
    .local v5, "iCode":[B
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v31    # "indexReg":I
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    .restart local p2    # "op":I
    :try_start_24
    aget-object v10, v2, v6
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_18

    .line 1597
    .local v10, "lhs":Ljava/lang/Object;
    if-ne v10, v4, :cond_2c

    .line 1598
    :try_start_25
    aget-wide v11, v8, v6

    invoke-static {v11, v12}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v11
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_16

    move-object v10, v11

    .line 1599
    :cond_2c
    :try_start_26
    iget-object v11, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v12, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v12, v5, v12

    .line 1600
    invoke-static {v10, v7, v3, v11, v12}, Lorg/mozilla/javascript/ScriptRuntime;->propIncrDecr(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v11

    aput-object v11, v2, v6

    .line 1606
    iget v11, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_18

    const/4 v12, 0x1

    add-int/2addr v11, v12

    :try_start_27
    iput v11, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_17

    .line 1607
    move-object v14, v2

    move-object v13, v3

    move v3, v6

    move-object v11, v7

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v7, v4

    move-object v6, v5

    move-object v4, v8

    move/from16 v5, v31

    move-object/from16 v8, v41

    goto/16 :goto_2e

    .line 2475
    .end local v2    # "stack":[Ljava/lang/Object;
    .end local v5    # "iCode":[B
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v10    # "lhs":Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local p2    # "op":I
    :catchall_17
    move-exception v0

    goto :goto_14

    :catchall_18
    move-exception v0

    const/4 v12, 0x1

    :goto_14
    move-object v5, v0

    move-object v13, v3

    move-object v2, v7

    move/from16 v25, v12

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    :goto_15
    move-object v7, v4

    move/from16 v4, v31

    goto/16 :goto_31

    .line 1621
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .local v10, "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v12    # "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_45
    move/from16 v31, v4

    move-object v2, v5

    move-object v5, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move/from16 p2, v10

    move-object/from16 v43, v12

    move-object v4, v13

    const/4 v12, 0x1

    move-object v8, v1

    move v6, v3

    move-object v9, v7

    move-object v7, v11

    move-object v3, v14

    const/4 v1, 0x2

    .line 1622
    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "undefined":Ljava/lang/Object;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v2    # "stack":[Ljava/lang/Object;
    .local v4, "DBL_MRK":Ljava/lang/Object;
    .local v5, "iCode":[B
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v31    # "indexReg":I
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    .restart local p2    # "op":I
    move v13, v1

    move-object/from16 v1, p0

    move-object v14, v2

    const/4 v11, 0x0

    .end local v2    # "stack":[Ljava/lang/Object;
    .restart local v14    # "stack":[Ljava/lang/Object;
    move-object v2, v9

    move/from16 v12, p2

    move-object v10, v3

    .end local p2    # "op":I
    .local v12, "op":I
    move-object v3, v5

    move-object v11, v4

    .end local v4    # "DBL_MRK":Ljava/lang/Object;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    move-object v4, v14

    move-object v13, v5

    move-object/from16 v38, v15

    const/4 v15, 0x1

    .end local v5    # "iCode":[B
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v13, "iCode":[B
    .restart local v38    # "vars":[Ljava/lang/Object;
    move-object v5, v8

    move/from16 v37, v6

    .end local v6    # "stackTop":I
    .restart local v37    # "stackTop":I
    :try_start_28
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/Interpreter;->doElemIncDec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[B[Ljava/lang/Object;[DI)I

    move-result v1

    move v3, v1

    .line 1623
    .end local v37    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move/from16 v4, v31

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1650
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v31    # "indexReg":I
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_46
    move/from16 v37, v3

    move/from16 v31, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v37    # "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    move/from16 v6, v37

    .end local v37    # "stackTop":I
    .local v6, "stackTop":I
    aget-object v1, v14, v6

    check-cast v1, Lorg/mozilla/javascript/Ref;

    .line 1651
    .local v1, "ref":Lorg/mozilla/javascript/Ref;
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget v3, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v3, v13, v3

    .line 1652
    invoke-static {v1, v10, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->refIncrDecr(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v14, v6

    .line 1654
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v2, v15

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_19

    .line 1655
    move v3, v6

    move-object v4, v8

    move-object v6, v13

    move/from16 v5, v31

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v13, v10

    move-object/from16 v50, v11

    move-object v11, v7

    move-object/from16 v7, v50

    goto/16 :goto_2e

    .line 2475
    .end local v1    # "ref":Lorg/mozilla/javascript/Ref;
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_19
    move-exception v0

    move-object v5, v0

    move-object v2, v7

    move-object v13, v10

    move-object v7, v11

    move/from16 v25, v15

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    goto/16 :goto_31

    .line 2201
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_47
    move/from16 v31, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    :try_start_29
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_1a

    move/from16 v5, v31

    .end local v31    # "indexReg":I
    .local v5, "indexReg":I
    add-int v4, v5, v1

    .line 2202
    .end local v5    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_2a
    aget-object v1, v14, v4

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    iput-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_1b

    .line 2203
    move v3, v6

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v4    # "indexReg":I
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    :catchall_1a
    move-exception v0

    move/from16 v5, v31

    move v4, v5

    move-object v2, v7

    move-object v13, v10

    move-object v7, v11

    move/from16 v25, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v5, v0

    .end local v31    # "indexReg":I
    .restart local v5    # "indexReg":I
    goto/16 :goto_31

    .line 2205
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_48
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    :try_start_2b
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_1c

    add-int v4, v5, v1

    .line 2206
    .end local v5    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_2c
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    aput-object v1, v14, v4
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_1b

    .line 2207
    move v3, v6

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_1b
    move-exception v0

    move-object v5, v0

    move-object v2, v7

    move-object v13, v10

    move-object v7, v11

    move/from16 v25, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    goto/16 :goto_31

    .line 1970
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_49
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    :try_start_2d
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1971
    invoke-static {v1, v7}, Lorg/mozilla/javascript/ScriptRuntime;->typeofName(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v14, v3

    .line 1972
    move v4, v5

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1669
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_4a
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    add-int/lit8 v3, v6, 0x1

    .line 1670
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1671
    invoke-static {v7, v10, v1}, Lorg/mozilla/javascript/ScriptRuntime;->getNameFunctionAndThis(Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    aput-object v1, v14, v3

    .line 1673
    add-int/lit8 v3, v3, 0x1

    .line 1674
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    aput-object v1, v14, v3

    .line 1675
    move v4, v5

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1678
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_4b
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    aget-object v1, v14, v6

    .line 1679
    .local v1, "obj":Ljava/lang/Object;
    if-ne v1, v11, :cond_2d

    .line 1680
    aget-wide v2, v8, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1682
    :cond_2d
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1683
    invoke-static {v1, v7, v10, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    aput-object v2, v14, v6

    .line 1685
    add-int/lit8 v3, v6, 0x1

    .line 1686
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v14, v3

    .line 1687
    move v4, v5

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 1691
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_4c
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    add-int/lit8 v3, v6, -0x1

    aget-object v1, v14, v3

    .line 1692
    .local v1, "obj":Ljava/lang/Object;
    if-ne v1, v11, :cond_2e

    .line 1693
    add-int/lit8 v3, v6, -0x1

    aget-wide v2, v8, v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1694
    :cond_2e
    aget-object v2, v14, v6

    .line 1695
    .local v2, "id":Ljava/lang/Object;
    if-ne v2, v11, :cond_2f

    .line 1696
    aget-wide v3, v8, v6

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    move-object v2, v3

    .line 1697
    :cond_2f
    add-int/lit8 v3, v6, -0x1

    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1698
    invoke-static {v1, v2, v10, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getElemFunctionAndThis(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v4

    aput-object v4, v14, v3

    .line 1700
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    aput-object v3, v14, v6

    .line 1701
    move v3, v6

    move-object v4, v8

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v13, v10

    move-object/from16 v50, v11

    move-object v11, v7

    move-object/from16 v7, v50

    goto/16 :goto_2e

    .line 1705
    .end local v2    # "id":Ljava/lang/Object;
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_4d
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    aget-object v1, v14, v6

    .line 1706
    .local v1, "value":Ljava/lang/Object;
    if-ne v1, v11, :cond_30

    .line 1707
    aget-wide v2, v8, v6

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 1708
    :cond_30
    nop

    .line 1709
    invoke-static {v1, v10}, Lorg/mozilla/javascript/ScriptRuntime;->getValueFunctionAndThis(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    aput-object v2, v14, v6

    .line 1710
    add-int/lit8 v3, v6, 0x1

    .line 1711
    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v14, v3

    .line 1712
    move v4, v5

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2209
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_4e
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v3, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    .line 2210
    invoke-static {v10, v1, v3, v5}, Lorg/mozilla/javascript/InterpretedFunction;->createFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v1

    .line 2212
    .local v1, "fn":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v3, v1, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    if-ne v3, v2, :cond_31

    .line 2213
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    new-instance v2, Lorg/mozilla/javascript/ArrowFunction;

    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->thisObj:Lorg/mozilla/javascript/Scriptable;

    invoke-direct {v2, v10, v4, v1, v6}, Lorg/mozilla/javascript/ArrowFunction;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;)V

    aput-object v2, v14, v3

    move v4, v5

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2216
    .end local v3    # "stackTop":I
    .restart local v6    # "stackTop":I
    :cond_31
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "stackTop":I
    .restart local v3    # "stackTop":I
    aput-object v1, v14, v3

    .line 2218
    move v4, v5

    move-object v1, v8

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move v10, v15

    move-object/from16 v15, v38

    move-object v11, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2220
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    :pswitch_4f
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    invoke-static {v10, v1, v2, v5}, Lorg/mozilla/javascript/Interpreter;->initFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpretedFunction;I)V
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_1c

    .line 2221
    move v3, v6

    move-object v4, v8

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v13, v10

    move-object/from16 v50, v11

    move-object v11, v7

    move-object/from16 v7, v50

    goto/16 :goto_2e

    .line 2475
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_1c
    move-exception v0

    move v4, v5

    move-object v2, v7

    move-object v13, v10

    move-object v7, v11

    move/from16 v25, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v5, v0

    goto/16 :goto_31

    .line 1716
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_50
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v43, v12

    move-object/from16 v38, v15

    const/4 v15, 0x1

    move-object v8, v1

    move-object v9, v7

    move v12, v10

    move-object v7, v11

    move-object v11, v13

    move-object v10, v14

    move-object v14, v5

    move-object v13, v6

    move v6, v3

    move v5, v4

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v10    # "op":I
    .end local v15    # "vars":[Ljava/lang/Object;
    .local v5, "indexReg":I
    .local v6, "stackTop":I
    .local v7, "stringReg":Ljava/lang/String;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    if-eqz v42, :cond_32

    .line 1717
    :try_start_2e
    iget v1, v10, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_1d

    const/16 v4, 0x64

    add-int/2addr v1, v4

    :try_start_2f
    iput v1, v10, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_1c

    goto :goto_16

    .line 2475
    .end local v6    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_1d
    move-exception v0

    const/16 v4, 0x64

    move v4, v5

    move-object v2, v7

    move-object v13, v10

    move-object v7, v11

    move/from16 v25, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    const/16 v18, 0x0

    move-object v5, v0

    goto/16 :goto_31

    .line 1716
    .restart local v6    # "stackTop":I
    .restart local v8    # "sDbl":[D
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    :cond_32
    const/16 v4, 0x64

    .line 1719
    :goto_16
    nop

    .line 1720
    move-object/from16 v1, p0

    move-object v2, v9

    move-object v3, v14

    move-object v4, v8

    move/from16 v31, v5

    .end local v5    # "indexReg":I
    .restart local v31    # "indexReg":I
    move v5, v6

    move v15, v6

    .end local v6    # "stackTop":I
    .local v15, "stackTop":I
    move-object v6, v13

    move-object/from16 v44, v7

    .end local v7    # "stringReg":Ljava/lang/String;
    .local v44, "stringReg":Ljava/lang/String;
    move/from16 v7, v31

    :try_start_30
    invoke-static/range {v1 .. v7}, Lorg/mozilla/javascript/Interpreter;->doCallSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[BI)I

    move-result v1
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_1e

    move v3, v1

    .line 1723
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move/from16 v4, v31

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v12, v43

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_1e
    move-exception v0

    move-object v5, v0

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v37, v43

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1464
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v43    # "undefined":Ljava/lang/Object;
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_51
    move/from16 v31, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object/from16 v43, v12

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v10    # "op":I
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v43    # "undefined":Ljava/lang/Object;
    .restart local v44    # "stringReg":Ljava/lang/String;
    move-object/from16 v7, v43

    .end local v43    # "undefined":Ljava/lang/Object;
    .local v7, "undefined":Ljava/lang/Object;
    :try_start_31
    iput-object v7, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1465
    move-object/from16 v37, v7

    move-object v4, v8

    move-object v7, v11

    move-object v6, v13

    move v3, v15

    move/from16 v5, v31

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v11, v44

    const/16 v18, 0x0

    move-object v13, v10

    goto/16 :goto_2b

    .line 1385
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v31    # "indexReg":I
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_52
    move/from16 v31, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v10    # "op":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v15, 0x1

    .line 1386
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    aput-object v11, v14, v3

    .line 1387
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    int-to-double v1, v1

    aput-wide v1, v8, v3
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_1f

    .line 1388
    move/from16 v6, v31

    move-object/from16 v15, v38

    const/4 v5, 0x0

    goto/16 :goto_1b

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_1f
    move-exception v0

    move-object v5, v0

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1390
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_53
    move/from16 v31, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v10    # "op":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_32
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->emptyStackTop:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    if-ne v15, v1, :cond_33

    .line 1392
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_20

    move/from16 v6, v31

    .end local v31    # "indexReg":I
    .local v6, "indexReg":I
    add-int v4, v6, v1

    .line 1393
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_33
    aget-object v1, v14, v15

    aput-object v1, v14, v4

    .line 1394
    aget-wide v1, v8, v15

    aput-wide v1, v8, v4
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_23

    .line 1395
    add-int/lit8 v3, v15, -0x1

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    goto/16 :goto_5

    .line 1400
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .restart local v15    # "stackTop":I
    .restart local v31    # "indexReg":I
    :cond_33
    move/from16 v6, v31

    .end local v31    # "indexReg":I
    .restart local v6    # "indexReg":I
    :try_start_34
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->emptyStackTop:I

    if-eq v15, v1, :cond_34

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_24

    :cond_34
    move v5, v6

    move-object/from16 v37, v7

    move-object v4, v8

    move-object v7, v11

    move-object v6, v13

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v11, v44

    const/16 v18, 0x0

    move-object v13, v10

    goto/16 :goto_2e

    .line 2475
    .end local v6    # "indexReg":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "stackTop":I
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    :catchall_20
    move-exception v0

    move/from16 v6, v31

    move-object v5, v0

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    .end local v31    # "indexReg":I
    .restart local v6    # "indexReg":I
    goto/16 :goto_31

    .line 1406
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_54
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    if-eqz v42, :cond_35

    .line 1407
    const/4 v5, 0x0

    :try_start_35
    invoke-static {v10, v9, v5}, Lorg/mozilla/javascript/Interpreter;->addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V

    goto :goto_17

    .line 1406
    :cond_35
    const/4 v5, 0x0

    .line 1409
    :goto_17
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_2c

    add-int v4, v6, v1

    .line 1410
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_36
    aget-object v1, v14, v4

    .line 1411
    .local v1, "value":Ljava/lang/Object;
    if-eq v1, v11, :cond_36

    .line 1414
    move-object v2, v1

    .line 1415
    .end local v24    # "throwable":Ljava/lang/Object;
    .local v2, "throwable":Ljava/lang/Object;
    move/from16 v18, v5

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v6, v21

    move-wide/from16 v14, v22

    move-object/from16 v8, v41

    move-object/from16 v11, v44

    const/16 v25, 0x1

    goto/16 :goto_32

    .line 1418
    .end local v2    # "throwable":Ljava/lang/Object;
    .restart local v24    # "throwable":Ljava/lang/Object;
    :cond_36
    aget-wide v2, v8, v4

    double-to-int v2, v2

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1419
    if-eqz v42, :cond_37

    .line 1420
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_21

    .line 1229
    .end local v1    # "value":Ljava/lang/Object;
    .end local v12    # "op":I
    :cond_37
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2475
    .end local v8    # "sDbl":[D
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "stackTop":I
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_21
    move-exception v0

    move/from16 v18, v5

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 2350
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_55
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_37
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    .line 2351
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v1, :cond_38

    .line 2352
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v1

    .line 2353
    .local v1, "line":I
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    invoke-interface {v2, v10, v1}, Lorg/mozilla/javascript/debug/DebugFrame;->onLineChange(Lorg/mozilla/javascript/Context;I)V

    .line 2355
    .end local v1    # "line":I
    :cond_38
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2356
    move/from16 v18, v5

    move v5, v6

    move-object/from16 v37, v7

    move-object v4, v8

    move-object v7, v11

    move-object v6, v13

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move-object/from16 v11, v44

    move-object v13, v10

    goto/16 :goto_2e

    .line 1977
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_56
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v15, 0x1

    .line 1978
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    aput-object v11, v14, v3

    .line 1979
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getShort([BI)I

    move-result v1

    int-to-double v1, v1

    aput-wide v1, v8, v3

    .line 1980
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_2c

    .line 1981
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 1983
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_57
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v15, 0x1

    .line 1984
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    :try_start_38
    aput-object v11, v14, v3

    .line 1985
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v1
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_22

    move/from16 v31, v6

    .end local v6    # "indexReg":I
    .restart local v31    # "indexReg":I
    int-to-double v5, v1

    :try_start_39
    aput-wide v5, v8, v3

    .line 1986
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_1f

    .line 1987
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move/from16 v4, v31

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v31    # "indexReg":I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v6    # "indexReg":I
    :catchall_22
    move-exception v0

    move/from16 v31, v6

    move-object v5, v0

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    .end local v6    # "indexReg":I
    .restart local v31    # "indexReg":I
    goto/16 :goto_31

    .line 2234
    .end local v31    # "indexReg":I
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_58
    move/from16 v31, v4

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v6    # "iCode":[B
    .end local v10    # "op":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v15, 0x1

    .line 2235
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    move/from16 v6, v31

    .end local v31    # "indexReg":I
    .local v6, "indexReg":I
    :try_start_3a
    new-array v1, v6, [I

    aput-object v1, v14, v3

    .line 2236
    add-int/lit8 v3, v3, 0x1

    .line 2237
    new-array v1, v6, [Ljava/lang/Object;

    aput-object v1, v14, v3

    .line 2238
    aput-wide v28, v8, v3

    .line 2239
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2242
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_59
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    aget-object v1, v14, v15

    .line 2243
    .local v1, "value":Ljava/lang/Object;
    if-ne v1, v11, :cond_39

    .line 2244
    aget-wide v2, v8, v15

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    move-object v1, v2

    .line 2245
    :cond_39
    add-int/lit8 v3, v15, -0x1

    .line 2246
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    aget-wide v4, v8, v3

    double-to-int v2, v4

    .line 2247
    .local v2, "i":I
    aget-object v4, v14, v3

    check-cast v4, [Ljava/lang/Object;

    check-cast v4, [Ljava/lang/Object;

    aput-object v1, v4, v2

    .line 2248
    add-int/lit8 v4, v2, 0x1

    int-to-double v4, v4

    aput-wide v4, v8, v3

    .line 2249
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2275
    .end local v2    # "i":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_5a
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    aget-object v1, v14, v15

    check-cast v1, [Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    .line 2276
    .local v1, "data":[Ljava/lang/Object;
    add-int/lit8 v3, v15, -0x1

    .line 2277
    .end local v15    # "stackTop":I
    .restart local v3    # "stackTop":I
    aget-object v2, v14, v3

    check-cast v2, [I

    check-cast v2, [I

    .line 2279
    .local v2, "getterSetters":[I
    const/16 v4, 0x43

    if-ne v12, v4, :cond_3a

    .line 2280
    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v4, v4, Lorg/mozilla/javascript/InterpreterData;->literalIds:[Ljava/lang/Object;

    aget-object v4, v4, v6

    check-cast v4, [Ljava/lang/Object;

    check-cast v4, [Ljava/lang/Object;

    .line 2281
    .local v4, "ids":[Ljava/lang/Object;
    iget-object v5, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2282
    invoke-static {v4, v1, v2, v10, v5}, Lorg/mozilla/javascript/ScriptRuntime;->newObjectLiteral([Ljava/lang/Object;[Ljava/lang/Object;[ILorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    move-object v4, v5

    .line 2284
    .local v4, "val":Ljava/lang/Object;
    goto :goto_18

    .line 2285
    .end local v4    # "val":Ljava/lang/Object;
    :cond_3a
    const/4 v4, 0x0

    .line 2286
    .local v4, "skipIndexces":[I
    const/16 v5, -0x1f

    if-ne v12, v5, :cond_3b

    .line 2287
    iget-object v5, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpreterData;->literalIds:[Ljava/lang/Object;

    aget-object v5, v5, v6

    check-cast v5, [I

    check-cast v5, [I

    move-object v4, v5

    .line 2289
    :cond_3b
    iget-object v5, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2290
    invoke-static {v1, v4, v10, v5}, Lorg/mozilla/javascript/ScriptRuntime;->newArrayLiteral([Ljava/lang/Object;[ILorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    move-object v4, v5

    .line 2293
    .local v4, "val":Ljava/lang/Object;
    :goto_18
    aput-object v4, v14, v3

    .line 2294
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2358
    .end local v2    # "getterSetters":[I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .local v4, "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_5b
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v4, 0x0

    .line 2359
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2361
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_5c
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v4, 0x1

    .line 2362
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2364
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_5d
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v4, 0x2

    .line 2365
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2367
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_5e
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v4, 0x3

    .line 2368
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2370
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_5f
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v4, 0x4

    .line 2371
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2373
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_60
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v4, 0x5

    .line 2374
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2376
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_61
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v13, v1
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_24

    and-int/lit16 v4, v1, 0xff

    .line 2377
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_3b
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_23

    .line 2378
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2380
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_62
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_3c
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v1
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_24

    move v4, v1

    .line 2381
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_3d
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_23

    .line 2382
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2384
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_63
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_3e
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v1
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_24

    move v4, v1

    .line 2385
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :try_start_3f
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_23

    .line 2386
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2475
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "stackTop":I
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_23
    move-exception v0

    move-object v5, v0

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .end local v4    # "indexReg":I
    .restart local v6    # "indexReg":I
    :catchall_24
    move-exception v0

    move-object v5, v0

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 2388
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_64
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v5, 0x0

    :try_start_40
    aget-object v1, v33, v5

    .line 2389
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    const/4 v10, 0x1

    move-object v11, v1

    move-object v1, v8

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2391
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_65
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v1, 0x1

    aget-object v2, v33, v1

    move-object v1, v2

    .line 2392
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    const/4 v10, 0x1

    move-object v11, v1

    move-object v1, v8

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2394
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_66
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v1, 0x2

    aget-object v2, v33, v1

    move-object v1, v2

    .line 2395
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    const/4 v10, 0x1

    move-object v11, v1

    move-object v1, v8

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2397
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_67
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    const/4 v1, 0x3

    aget-object v1, v33, v1
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_2c

    .line 2398
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move v3, v15

    move-object/from16 v15, v38

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    const/4 v10, 0x1

    move-object v11, v1

    move-object v1, v8

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2400
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_68
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_41
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v13, v1

    and-int/lit16 v1, v1, 0xff

    aget-object v1, v33, v1
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_26

    .line 2401
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    :try_start_42
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_25

    const/4 v3, 0x1

    add-int/2addr v2, v3

    :try_start_43
    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_27

    .line 2402
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object v11, v1

    move v10, v3

    move-object v1, v8

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2475
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "stackTop":I
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_25
    move-exception v0

    const/4 v3, 0x1

    move-object v2, v1

    move/from16 v25, v3

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    goto/16 :goto_31

    .end local v1    # "stringReg":Ljava/lang/String;
    .restart local v44    # "stringReg":Ljava/lang/String;
    :catchall_26
    move-exception v0

    const/4 v3, 0x1

    move/from16 v25, v3

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object v5, v0

    goto/16 :goto_31

    .line 2404
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_69
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    const/4 v3, 0x1

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_44
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v1

    aget-object v1, v33, v1
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_28

    .line 2405
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    :try_start_45
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v4, 0x2

    add-int/2addr v2, v4

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_45
    .catchall {:try_start_45 .. :try_end_45} :catchall_27

    .line 2406
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object v11, v1

    move v10, v3

    move-object v1, v8

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2408
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    :pswitch_6a
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    const/4 v3, 0x1

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_46
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v1

    aget-object v1, v33, v1
    :try_end_46
    .catchall {:try_start_46 .. :try_end_46} :catchall_28

    .line 2409
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "stringReg":Ljava/lang/String;
    :try_start_47
    iget v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v4, v2

    iput v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_47
    .catchall {:try_start_47 .. :try_end_47} :catchall_27

    .line 2410
    move v4, v6

    move-object v12, v7

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object v11, v1

    move v10, v3

    move-object v1, v8

    move v3, v15

    move-object/from16 v15, v38

    move-object/from16 v8, v41

    goto/16 :goto_5

    .line 2475
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "stackTop":I
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    :catchall_27
    move-exception v0

    move-object v2, v1

    move/from16 v25, v3

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    goto/16 :goto_31

    .end local v1    # "stringReg":Ljava/lang/String;
    .restart local v44    # "stringReg":Ljava/lang/String;
    :catchall_28
    move-exception v0

    move/from16 v25, v3

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object v5, v0

    goto/16 :goto_31

    .line 2036
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_6b
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object/from16 v38, v15

    move-object v8, v1

    move v15, v3

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    const/4 v3, 0x1

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v3    # "stackTop":I
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "stackTop":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_48
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v13, v1
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_2a

    move v4, v1

    .line 2039
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :goto_19
    nop

    .line 2040
    move-object/from16 v25, v9

    move-object/from16 v26, v14

    move-object/from16 v27, v8

    move/from16 v28, v15

    move v2, v3

    move v3, v15

    move-object/from16 v15, v38

    .end local v38    # "vars":[Ljava/lang/Object;
    .restart local v3    # "stackTop":I
    .local v15, "vars":[Ljava/lang/Object;
    move-object/from16 v29, v15

    move-object/from16 v30, v16

    move/from16 v31, v4

    :try_start_49
    invoke-static/range {v25 .. v31}, Lorg/mozilla/javascript/Interpreter;->doGetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[DI)I

    move-result v1
    :try_end_49
    .catchall {:try_start_49 .. :try_end_49} :catchall_29

    move v3, v1

    .line 2043
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    move v10, v2

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    :catchall_29
    move-exception v0

    move/from16 v25, v2

    move/from16 v18, v5

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object v5, v0

    goto/16 :goto_31

    .end local v4    # "indexReg":I
    .restart local v6    # "indexReg":I
    :catchall_2a
    move-exception v0

    move v2, v3

    move/from16 v25, v2

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object v5, v0

    goto/16 :goto_31

    .line 2021
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_6c
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    const/4 v2, 0x1

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_4a
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v4, v1, 0x1

    iput v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v13, v1
    :try_end_4a
    .catchall {:try_start_4a .. :try_end_4a} :catchall_2b

    move v4, v1

    .line 2024
    .end local v6    # "indexReg":I
    .restart local v4    # "indexReg":I
    :goto_1a
    nop

    .line 2025
    move-object/from16 v25, v9

    move-object/from16 v26, v14

    move-object/from16 v27, v8

    move/from16 v28, v3

    move-object/from16 v29, v15

    move-object/from16 v30, v16

    move-object/from16 v31, v17

    move/from16 v32, v4

    :try_start_4b
    invoke-static/range {v25 .. v32}, Lorg/mozilla/javascript/Interpreter;->doSetVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I

    move-result v1
    :try_end_4b
    .catchall {:try_start_4b .. :try_end_4b} :catchall_29

    move v3, v1

    .line 2034
    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    move v10, v2

    goto/16 :goto_5

    .line 2085
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    :pswitch_6d
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    const/4 v2, 0x1

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    :try_start_4c
    aput-object v7, v14, v3

    .line 2086
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    move v10, v2

    goto/16 :goto_5

    .line 2060
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    :pswitch_6e
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    const/4 v2, 0x1

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    .line 2061
    aput-object v11, v14, v3

    .line 2062
    aput-wide v28, v8, v3

    .line 2063
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    move v10, v2

    goto/16 :goto_5

    .line 2065
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    :pswitch_6f
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    const/4 v2, 0x1

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    .line 2066
    aput-object v11, v14, v3

    .line 2067
    const-wide/high16 v25, 0x3ff0000000000000L    # 1.0

    aput-wide v25, v8, v3

    .line 2068
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    move v10, v2

    goto/16 :goto_5

    .line 2298
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v1    # "sDbl":[D
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    :pswitch_70
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    const/4 v2, 0x1

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    aget-object v1, v14, v3

    .line 2299
    .local v1, "lhs":Ljava/lang/Object;
    if-ne v1, v11, :cond_3c

    .line 2300
    aget-wide v25, v8, v3

    invoke-static/range {v25 .. v26}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    move-object v1, v4

    .line 2301
    :cond_3c
    add-int/lit8 v3, v3, -0x1

    .line 2302
    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->enterDotQuery(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    iput-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_4c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_2b

    .line 2303
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    move v10, v2

    goto/16 :goto_5

    .line 2475
    .end local v1    # "lhs":Ljava/lang/Object;
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    :catchall_2b
    move-exception v0

    move/from16 v25, v2

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object v5, v0

    goto/16 :goto_31

    .line 2307
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .restart local v4    # "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_71
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    const/4 v2, 0x1

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    :try_start_4d
    invoke-static {v9, v3}, Lorg/mozilla/javascript/Interpreter;->stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z

    move-result v1

    .line 2308
    .local v1, "valBln":Z
    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->updateDotQuery(ZLorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v4

    .line 2309
    .local v4, "x":Ljava/lang/Object;
    if-eqz v4, :cond_3d

    .line 2310
    aput-object v4, v14, v3

    .line 2311
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->leaveDotQuery(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    iput-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2312
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/16 v25, 0x2

    add-int/lit8 v2, v2, 0x2

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2313
    move/from16 v18, v5

    move v5, v6

    move-object/from16 v37, v7

    move-object v4, v8

    move-object v7, v11

    move-object v6, v13

    move-object/from16 v8, v41

    move-object/from16 v11, v44

    move-object v13, v10

    goto/16 :goto_2e

    .line 2316
    :cond_3d
    add-int/lit8 v3, v3, -0x1

    .line 2317
    nop

    .line 2444
    .end local v1    # "valBln":Z
    .end local v4    # "x":Ljava/lang/Object;
    :goto_1b
    if-eqz v42, :cond_3e

    .line 2445
    const/4 v1, 0x2

    invoke-static {v10, v9, v1}, Lorg/mozilla/javascript/Interpreter;->addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V

    .line 2447
    :cond_3e
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v13, v1}, Lorg/mozilla/javascript/Interpreter;->getShort([BI)I

    move-result v1

    .line 2448
    .local v1, "offset":I
    if-eqz v1, :cond_3f

    .line 2450
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v4, v1, -0x1

    add-int/2addr v2, v4

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    goto :goto_1c

    .line 2452
    :cond_3f
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Lorg/mozilla/javascript/UintMap;

    iget v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/UintMap;->getExistingInt(I)I

    move-result v2

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2454
    :goto_1c
    if-eqz v42, :cond_40

    .line 2455
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I
    :try_end_4d
    .catchall {:try_start_4d .. :try_end_4d} :catchall_2c

    .line 1229
    .end local v1    # "offset":I
    .end local v12    # "op":I
    :cond_40
    move v4, v6

    move-object v12, v7

    move-object v1, v8

    move-object v7, v9

    move-object v6, v13

    move-object v5, v14

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v10

    move-object v13, v11

    move-object/from16 v11, v44

    const/4 v10, 0x1

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    :catchall_2c
    move-exception v0

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 1729
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .restart local v5    # "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_72
    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object v11, v13

    move-object v8, v1

    move-object v13, v6

    move-object v9, v7

    move-object v7, v12

    move v6, v4

    move v12, v10

    move-object v10, v14

    move-object v14, v5

    const/4 v5, 0x0

    .end local v1    # "sDbl":[D
    .end local v4    # "indexReg":I
    .end local v5    # "stack":[Ljava/lang/Object;
    .end local v10    # "op":I
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .local v13, "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    if-eqz v42, :cond_41

    .line 1730
    :try_start_4e
    iget v1, v10, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_4e
    .catchall {:try_start_4e .. :try_end_4e} :catchall_2d

    const/16 v4, 0x64

    add-int/2addr v1, v4

    :try_start_4f
    iput v1, v10, Lorg/mozilla/javascript/Context;->instructionCount:I
    :try_end_4f
    .catchall {:try_start_4f .. :try_end_4f} :catchall_2c

    goto :goto_1d

    .line 2475
    .end local v3    # "stackTop":I
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    :catchall_2d
    move-exception v0

    const/16 v4, 0x64

    move/from16 v18, v5

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 1729
    .restart local v3    # "stackTop":I
    .restart local v8    # "sDbl":[D
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :cond_41
    const/16 v4, 0x64

    .line 1734
    :goto_1d
    add-int/lit8 v1, v6, 0x1

    sub-int/2addr v3, v1

    .line 1738
    :try_start_50
    aget-object v1, v14, v3

    check-cast v1, Lorg/mozilla/javascript/Callable;

    move-object v2, v1

    .line 1739
    .local v2, "fun":Lorg/mozilla/javascript/Callable;
    add-int/lit8 v1, v3, 0x1

    aget-object v1, v14, v1

    check-cast v1, Lorg/mozilla/javascript/Scriptable;
    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catchall_40

    .line 1740
    .local v1, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    const/16 v4, 0x47

    if-ne v12, v4, :cond_42

    .line 1741
    add-int/lit8 v4, v3, 0x2

    .line 1742
    :try_start_51
    invoke-static {v14, v8, v4, v6}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v4

    .line 1743
    .local v4, "outArgs":[Ljava/lang/Object;
    nop

    .line 1744
    invoke-static {v2, v1, v4, v10}, Lorg/mozilla/javascript/ScriptRuntime;->callRef(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Ref;

    move-result-object v25

    aput-object v25, v14, v3
    :try_end_51
    .catchall {:try_start_51 .. :try_end_51} :catchall_2c

    .line 1747
    move/from16 v18, v5

    move v5, v6

    move-object/from16 v37, v7

    move-object v4, v8

    move-object/from16 v49, v11

    move-object/from16 v39, v13

    move-object/from16 v38, v15

    move-object v15, v9

    move-object v13, v10

    goto/16 :goto_26

    .line 1749
    .end local v4    # "outArgs":[Ljava/lang/Object;
    :cond_42
    :try_start_52
    iget-object v4, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;
    :try_end_52
    .catchall {:try_start_52 .. :try_end_52} :catchall_40

    .line 1750
    .local v4, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :try_start_53
    iget-boolean v5, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z
    :try_end_53
    .catchall {:try_start_53 .. :try_end_53} :catchall_3f

    if-eqz v5, :cond_43

    .line 1751
    :try_start_54
    iget-object v5, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1752
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5
    :try_end_54
    .catchall {:try_start_54 .. :try_end_54} :catchall_24

    move-object v4, v5

    goto :goto_1e

    .line 1750
    :cond_43
    move-object v5, v4

    .line 1754
    .end local v4    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v5, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :goto_1e
    :try_start_55
    instance-of v4, v2, Lorg/mozilla/javascript/InterpretedFunction;
    :try_end_55
    .catchall {:try_start_55 .. :try_end_55} :catchall_3f

    if-eqz v4, :cond_47

    .line 1755
    :try_start_56
    move-object v4, v2

    check-cast v4, Lorg/mozilla/javascript/InterpretedFunction;

    .line 1756
    .local v4, "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    move-object/from16 p2, v1

    .end local v1    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local p2, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    move-object/from16 v25, v2

    .end local v2    # "fun":Lorg/mozilla/javascript/Callable;
    .local v25, "fun":Lorg/mozilla/javascript/Callable;
    iget-object v2, v4, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;
    :try_end_56
    .catchall {:try_start_56 .. :try_end_56} :catchall_31

    if-ne v1, v2, :cond_46

    .line 1758
    move-object v1, v9

    .line 1759
    .local v1, "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/16 v2, -0x37

    if-ne v12, v2, :cond_44

    .line 1777
    :try_start_57
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;
    :try_end_57
    .catchall {:try_start_57 .. :try_end_57} :catchall_2e

    move-object v1, v2

    .line 1781
    const/4 v2, 0x0

    :try_start_58
    invoke-static {v10, v9, v2}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V
    :try_end_58
    .catchall {:try_start_58 .. :try_end_58} :catchall_24

    move-object/from16 v18, v1

    goto :goto_1f

    .line 2475
    .end local v1    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v3    # "stackTop":I
    .end local v4    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "sDbl":[D
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v25    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local p2    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    :catchall_2e
    move-exception v0

    const/4 v2, 0x0

    move-object v5, v0

    move v4, v6

    move-object/from16 v37, v7

    move-object v13, v10

    move-object v7, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1759
    .restart local v1    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v3    # "stackTop":I
    .restart local v4    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "sDbl":[D
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v25    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local p2    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    :cond_44
    const/4 v2, 0x0

    move-object/from16 v18, v1

    .line 1783
    .end local v1    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v18, "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_1f
    add-int/lit8 v28, v3, 0x2

    .line 1784
    move-object/from16 v29, p2

    .end local p2    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local v29, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v1, p0

    move-object/from16 v26, v2

    move-object/from16 v38, v15

    move-object/from16 v15, v25

    move-object/from16 v25, v11

    const/16 v11, -0x37

    .end local v11    # "DBL_MRK":Ljava/lang/Object;
    .local v15, "fun":Lorg/mozilla/javascript/Callable;
    .local v25, "DBL_MRK":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    move-object v2, v5

    move/from16 v45, v3

    .end local v3    # "stackTop":I
    .local v45, "stackTop":I
    move-object/from16 v3, v29

    move-object/from16 v27, v4

    .end local v4    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .local v27, "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    move-object v4, v14

    move-object/from16 p2, v5

    .end local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local p2, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    move-object v5, v8

    move/from16 v31, v6

    .end local v6    # "indexReg":I
    .restart local v31    # "indexReg":I
    move/from16 v6, v28

    move-object/from16 v46, v7

    .end local v7    # "undefined":Ljava/lang/Object;
    .local v46, "undefined":Ljava/lang/Object;
    move/from16 v7, v31

    move-object/from16 v47, v8

    .end local v8    # "sDbl":[D
    .local v47, "sDbl":[D
    move-object/from16 v8, v27

    move-object/from16 v48, v9

    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v48, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object/from16 v9, v18

    :try_start_59
    invoke-static/range {v1 .. v9}, Lorg/mozilla/javascript/Interpreter;->initFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;[DIILorg/mozilla/javascript/InterpretedFunction;Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v1
    :try_end_59
    .catchall {:try_start_59 .. :try_end_59} :catchall_30

    .line 1794
    .local v1, "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    if-eq v12, v11, :cond_45

    .line 1795
    move/from16 v8, v45

    move-object/from16 v11, v48

    .end local v45    # "stackTop":I
    .end local v48    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "stackTop":I
    .local v11, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :try_start_5a
    iput v8, v11, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 1796
    iput v12, v11, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I
    :try_end_5a
    .catchall {:try_start_5a .. :try_end_5a} :catchall_2f

    goto :goto_20

    .line 2475
    .end local v1    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "stackTop":I
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v18    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v47    # "sDbl":[D
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :catchall_2f
    move-exception v0

    move-object v5, v0

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v37, v46

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1794
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v1    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v18    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v45    # "stackTop":I
    .restart local v47    # "sDbl":[D
    .restart local v48    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_45
    move/from16 v8, v45

    move-object/from16 v11, v48

    .line 1798
    .end local v45    # "stackTop":I
    .end local v48    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "stackTop":I
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_20
    move-object v7, v1

    .line 1799
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v14, v10

    move-object/from16 v1, v24

    move-object/from16 v13, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v2, v44

    move-object/from16 v12, v46

    const/4 v10, 0x1

    goto/16 :goto_3

    .line 2475
    .end local v1    # "calleeFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "stackTop":I
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v18    # "callParentFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v47    # "sDbl":[D
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v48    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_30
    move-exception v0

    move-object/from16 v11, v48

    move-object v5, v0

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v37, v46

    const/16 v18, 0x0

    const/16 v25, 0x1

    .end local v48    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_31

    .line 1756
    .end local v31    # "indexReg":I
    .end local v46    # "undefined":Ljava/lang/Object;
    .restart local v3    # "stackTop":I
    .restart local v4    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .local v25, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .local p2, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    :cond_46
    move-object/from16 v29, p2

    move-object/from16 v27, v4

    move-object/from16 p2, v5

    move/from16 v31, v6

    move-object/from16 v46, v7

    move-object/from16 v47, v8

    move-object/from16 v38, v15

    move-object/from16 v15, v25

    const/16 v26, 0x0

    move v8, v3

    move-object/from16 v25, v11

    move-object v11, v9

    .end local v3    # "stackTop":I
    .end local v4    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "indexReg":I
    .end local v7    # "undefined":Ljava/lang/Object;
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "stackTop":I
    .local v11, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "fun":Lorg/mozilla/javascript/Callable;
    .local v25, "DBL_MRK":Ljava/lang/Object;
    .restart local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v46    # "undefined":Ljava/lang/Object;
    .restart local v47    # "sDbl":[D
    .local p2, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    goto :goto_21

    .line 2475
    .end local v8    # "stackTop":I
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v25    # "DBL_MRK":Ljava/lang/Object;
    .end local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v31    # "indexReg":I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v46    # "undefined":Ljava/lang/Object;
    .end local v47    # "sDbl":[D
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "indexReg":I
    .restart local v7    # "undefined":Ljava/lang/Object;
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    :catchall_31
    move-exception v0

    move/from16 v31, v6

    move-object/from16 v46, v7

    move-object/from16 v25, v11

    const/16 v26, 0x0

    move-object v11, v9

    move-object v5, v0

    move-object v13, v10

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v37, v46

    const/16 v18, 0x0

    const/16 v25, 0x1

    .end local v6    # "indexReg":I
    .end local v7    # "undefined":Ljava/lang/Object;
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v25    # "DBL_MRK":Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v46    # "undefined":Ljava/lang/Object;
    goto/16 :goto_31

    .line 1754
    .end local v25    # "DBL_MRK":Ljava/lang/Object;
    .end local v31    # "indexReg":I
    .end local v46    # "undefined":Ljava/lang/Object;
    .local v1, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v3    # "stackTop":I
    .restart local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "indexReg":I
    .restart local v7    # "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :cond_47
    move-object/from16 v29, v1

    move-object/from16 p2, v5

    move/from16 v31, v6

    move-object/from16 v46, v7

    move-object/from16 v47, v8

    move-object/from16 v25, v11

    move-object/from16 v38, v15

    const/16 v26, 0x0

    move-object v15, v2

    move v8, v3

    move-object v11, v9

    .line 1803
    .end local v1    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v3    # "stackTop":I
    .end local v5    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "indexReg":I
    .end local v7    # "undefined":Ljava/lang/Object;
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "stackTop":I
    .local v11, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v25    # "DBL_MRK":Ljava/lang/Object;
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v31    # "indexReg":I
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v46    # "undefined":Ljava/lang/Object;
    .restart local v47    # "sDbl":[D
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :goto_21
    :try_start_5b
    instance-of v1, v15, Lorg/mozilla/javascript/NativeContinuation;
    :try_end_5b
    .catchall {:try_start_5b .. :try_end_5b} :catchall_3e

    if-eqz v1, :cond_49

    .line 1806
    :try_start_5c
    new-instance v1, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    move-object v2, v15

    check-cast v2, Lorg/mozilla/javascript/NativeContinuation;

    invoke-direct {v1, v2, v11}, Lorg/mozilla/javascript/Interpreter$ContinuationJump;-><init>(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Interpreter$CallFrame;)V
    :try_end_5c
    .catchall {:try_start_5c .. :try_end_5c} :catchall_33

    .line 1812
    .local v1, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    move/from16 v7, v31

    .end local v31    # "indexReg":I
    .local v7, "indexReg":I
    if-nez v7, :cond_48

    .line 1813
    move-object/from16 v6, v46

    .end local v46    # "undefined":Ljava/lang/Object;
    .local v6, "undefined":Ljava/lang/Object;
    :try_start_5d
    iput-object v6, v1, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    move-object/from16 v5, v47

    goto :goto_22

    .line 1815
    .end local v6    # "undefined":Ljava/lang/Object;
    .restart local v46    # "undefined":Ljava/lang/Object;
    :cond_48
    move-object/from16 v6, v46

    .end local v46    # "undefined":Ljava/lang/Object;
    .restart local v6    # "undefined":Ljava/lang/Object;
    add-int/lit8 v3, v8, 0x2

    aget-object v2, v14, v3

    iput-object v2, v1, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 1816
    add-int/lit8 v3, v8, 0x2

    move-object/from16 v5, v47

    .end local v47    # "sDbl":[D
    .local v5, "sDbl":[D
    aget-wide v2, v5, v3

    iput-wide v2, v1, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D
    :try_end_5d
    .catchall {:try_start_5d .. :try_end_5d} :catchall_32

    .line 1820
    :goto_22
    move-object v2, v1

    .line 1821
    .end local v24    # "throwable":Ljava/lang/Object;
    .local v2, "throwable":Ljava/lang/Object;
    move-object/from16 v37, v6

    move v4, v7

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v6, v21

    move-wide/from16 v14, v22

    move-object/from16 v7, v25

    move-object/from16 v8, v41

    move-object/from16 v11, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_32

    .line 2475
    .end local v1    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .end local v2    # "throwable":Ljava/lang/Object;
    .end local v5    # "sDbl":[D
    .end local v8    # "stackTop":I
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v24    # "throwable":Ljava/lang/Object;
    :catchall_32
    move-exception v0

    move-object v5, v0

    move-object/from16 v37, v6

    move v4, v7

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto/16 :goto_31

    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .restart local v31    # "indexReg":I
    .restart local v46    # "undefined":Ljava/lang/Object;
    :catchall_33
    move-exception v0

    move/from16 v7, v31

    move-object/from16 v6, v46

    move-object v5, v0

    move-object/from16 v37, v6

    move v4, v7

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v18, 0x0

    const/16 v25, 0x1

    .end local v31    # "indexReg":I
    .end local v46    # "undefined":Ljava/lang/Object;
    .restart local v6    # "undefined":Ljava/lang/Object;
    .restart local v7    # "indexReg":I
    goto/16 :goto_31

    .line 1824
    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .restart local v8    # "stackTop":I
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v31    # "indexReg":I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v46    # "undefined":Ljava/lang/Object;
    .restart local v47    # "sDbl":[D
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_49
    move/from16 v7, v31

    move-object/from16 v6, v46

    move-object/from16 v5, v47

    .end local v31    # "indexReg":I
    .end local v46    # "undefined":Ljava/lang/Object;
    .end local v47    # "sDbl":[D
    .restart local v5    # "sDbl":[D
    .restart local v6    # "undefined":Ljava/lang/Object;
    .restart local v7    # "indexReg":I
    :try_start_5e
    instance-of v1, v15, Lorg/mozilla/javascript/IdFunctionObject;
    :try_end_5e
    .catchall {:try_start_5e .. :try_end_5e} :catchall_3d

    if-eqz v1, :cond_4e

    .line 1825
    :try_start_5f
    move-object v9, v15

    check-cast v9, Lorg/mozilla/javascript/IdFunctionObject;

    .line 1826
    .local v9, "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {v9}, Lorg/mozilla/javascript/NativeContinuation;->isContinuationConstructor(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v1
    :try_end_5f
    .catchall {:try_start_5f .. :try_end_5f} :catchall_38

    if-eqz v1, :cond_4a

    .line 1827
    :try_start_60
    iget-object v1, v11, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget-object v2, v11, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;
    :try_end_60
    .catchall {:try_start_60 .. :try_end_60} :catchall_35

    .line 1828
    const/4 v4, 0x0

    :try_start_61
    invoke-static {v10, v2, v4}, Lorg/mozilla/javascript/Interpreter;->captureContinuation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Z)Lorg/mozilla/javascript/NativeContinuation;

    move-result-object v2

    aput-object v2, v1, v8
    :try_end_61
    .catchall {:try_start_61 .. :try_end_61} :catchall_34

    .line 1830
    move/from16 v18, v4

    move-object v4, v5

    move-object/from16 v37, v6

    move v5, v7

    move v3, v8

    move-object v15, v11

    move-object/from16 v39, v13

    move-object/from16 v49, v25

    move-object v13, v10

    goto/16 :goto_26

    .line 2475
    .end local v5    # "sDbl":[D
    .end local v8    # "stackTop":I
    .end local v9    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v12    # "op":I
    .end local v13    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :catchall_34
    move-exception v0

    move-object v5, v0

    move/from16 v18, v4

    move-object/from16 v37, v6

    move v4, v7

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    goto/16 :goto_31

    :catchall_35
    move-exception v0

    const/4 v4, 0x0

    move-object v5, v0

    move/from16 v18, v4

    move-object/from16 v37, v6

    move v4, v7

    move-object v13, v10

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1834
    .restart local v5    # "sDbl":[D
    .restart local v8    # "stackTop":I
    .restart local v9    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_4a
    const/4 v4, 0x0

    :try_start_62
    invoke-static {v9}, Lorg/mozilla/javascript/BaseFunction;->isApplyOrCall(Lorg/mozilla/javascript/IdFunctionObject;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 1835
    nop

    .line 1836
    invoke-static/range {v29 .. v29}, Lorg/mozilla/javascript/ScriptRuntime;->getCallable(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    move-object v3, v1

    .line 1837
    .local v3, "applyCallable":Lorg/mozilla/javascript/Callable;
    nop

    instance-of v1, v3, Lorg/mozilla/javascript/InterpretedFunction;

    if-eqz v1, :cond_4c

    .line 1838
    move-object v1, v3

    check-cast v1, Lorg/mozilla/javascript/InterpretedFunction;

    move-object v2, v1

    .line 1840
    .local v2, "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v1, v11, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;
    :try_end_62
    .catchall {:try_start_62 .. :try_end_62} :catchall_37

    :try_start_63
    iget-object v4, v2, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;
    :try_end_63
    .catchall {:try_start_63 .. :try_end_63} :catchall_38

    if-ne v1, v4, :cond_4b

    .line 1842
    nop

    .line 1843
    move-object/from16 v1, p0

    move-object/from16 v27, v2

    .end local v2    # "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    .local v27, "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    move-object v2, v11

    move-object/from16 v28, v3

    .end local v3    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .local v28, "applyCallable":Lorg/mozilla/javascript/Callable;
    move v3, v7

    const/16 v18, 0x0

    move-object v4, v14

    move-object/from16 v36, v5

    .end local v5    # "sDbl":[D
    .local v36, "sDbl":[D
    move-object/from16 v37, v6

    .end local v6    # "undefined":Ljava/lang/Object;
    .local v37, "undefined":Ljava/lang/Object;
    move v6, v8

    move/from16 v31, v7

    .end local v7    # "indexReg":I
    .restart local v31    # "indexReg":I
    move v7, v12

    move/from16 v45, v8

    .end local v8    # "stackTop":I
    .restart local v45    # "stackTop":I
    move-object/from16 v8, p2

    move-object/from16 v39, v13

    move-object v13, v10

    .end local v13    # "iCode":[B
    .local v39, "iCode":[B
    move-object/from16 v10, v27

    :try_start_64
    invoke-static/range {v1 .. v10}, Lorg/mozilla/javascript/Interpreter;->initFrameForApplyOrCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DIILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/InterpretedFunction;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v1
    :try_end_64
    .catchall {:try_start_64 .. :try_end_64} :catchall_36

    move-object v7, v1

    .line 1854
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v14, v13

    move-object/from16 v1, v24

    move-object/from16 v13, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v12, v37

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v2, v44

    const/4 v10, 0x1

    goto/16 :goto_3

    .line 2475
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v9    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v27    # "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v28    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "sDbl":[D
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v45    # "stackTop":I
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_36
    move-exception v0

    move-object v5, v0

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1840
    .end local v31    # "indexReg":I
    .end local v37    # "undefined":Ljava/lang/Object;
    .restart local v2    # "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v3    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .restart local v5    # "sDbl":[D
    .restart local v6    # "undefined":Ljava/lang/Object;
    .local v7, "indexReg":I
    .restart local v8    # "stackTop":I
    .restart local v9    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_4b
    move-object/from16 v27, v2

    move-object/from16 v28, v3

    move-object/from16 v36, v5

    move-object/from16 v37, v6

    move/from16 v31, v7

    move/from16 v45, v8

    move-object/from16 v39, v13

    const/16 v18, 0x0

    move-object v13, v10

    .end local v2    # "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v3    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .end local v5    # "sDbl":[D
    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .end local v8    # "stackTop":I
    .end local v13    # "iCode":[B
    .restart local v27    # "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v28    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .restart local v31    # "indexReg":I
    .restart local v36    # "sDbl":[D
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v45    # "stackTop":I
    goto/16 :goto_24

    .line 1837
    .end local v27    # "iApplyCallable":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v28    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .end local v31    # "indexReg":I
    .end local v36    # "sDbl":[D
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v45    # "stackTop":I
    .restart local v3    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .restart local v5    # "sDbl":[D
    .restart local v6    # "undefined":Ljava/lang/Object;
    .restart local v7    # "indexReg":I
    .restart local v8    # "stackTop":I
    .restart local v13    # "iCode":[B
    :cond_4c
    move-object/from16 v28, v3

    move/from16 v18, v4

    move-object/from16 v36, v5

    move-object/from16 v37, v6

    move/from16 v31, v7

    move/from16 v45, v8

    move-object/from16 v39, v13

    move-object v13, v10

    .end local v3    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .end local v5    # "sDbl":[D
    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .end local v8    # "stackTop":I
    .end local v13    # "iCode":[B
    .restart local v28    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .restart local v31    # "indexReg":I
    .restart local v36    # "sDbl":[D
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v45    # "stackTop":I
    goto :goto_24

    .line 1834
    .end local v28    # "applyCallable":Lorg/mozilla/javascript/Callable;
    .end local v31    # "indexReg":I
    .end local v36    # "sDbl":[D
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v45    # "stackTop":I
    .restart local v5    # "sDbl":[D
    .restart local v6    # "undefined":Ljava/lang/Object;
    .restart local v7    # "indexReg":I
    .restart local v8    # "stackTop":I
    .restart local v13    # "iCode":[B
    :cond_4d
    move/from16 v18, v4

    move-object/from16 v36, v5

    move-object/from16 v37, v6

    move/from16 v31, v7

    move/from16 v45, v8

    move-object/from16 v39, v13

    move-object v13, v10

    .end local v5    # "sDbl":[D
    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .end local v8    # "stackTop":I
    .end local v13    # "iCode":[B
    .restart local v31    # "indexReg":I
    .restart local v36    # "sDbl":[D
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v45    # "stackTop":I
    goto :goto_24

    .line 2475
    .end local v9    # "ifun":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v31    # "indexReg":I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "sDbl":[D
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v45    # "stackTop":I
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "undefined":Ljava/lang/Object;
    .restart local v7    # "indexReg":I
    :catchall_37
    move-exception v0

    move/from16 v18, v4

    move-object/from16 v37, v6

    move/from16 v31, v7

    move-object v13, v10

    goto :goto_23

    :catchall_38
    move-exception v0

    move-object/from16 v37, v6

    move/from16 v31, v7

    move-object v13, v10

    const/16 v18, 0x0

    :goto_23
    move-object v5, v0

    move-object v9, v11

    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    const/16 v25, 0x1

    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .restart local v31    # "indexReg":I
    .restart local v37    # "undefined":Ljava/lang/Object;
    goto/16 :goto_31

    .line 1824
    .end local v31    # "indexReg":I
    .end local v37    # "undefined":Ljava/lang/Object;
    .restart local v5    # "sDbl":[D
    .restart local v6    # "undefined":Ljava/lang/Object;
    .restart local v7    # "indexReg":I
    .restart local v8    # "stackTop":I
    .restart local v12    # "op":I
    .restart local v13    # "iCode":[B
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v15    # "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_4e
    move-object/from16 v36, v5

    move-object/from16 v37, v6

    move/from16 v31, v7

    move/from16 v45, v8

    move-object/from16 v39, v13

    const/16 v18, 0x0

    move-object v13, v10

    .line 1863
    .end local v5    # "sDbl":[D
    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .end local v8    # "stackTop":I
    .end local v13    # "iCode":[B
    .restart local v31    # "indexReg":I
    .restart local v36    # "sDbl":[D
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v45    # "stackTop":I
    :goto_24
    :try_start_65
    instance-of v1, v15, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    :try_end_65
    .catchall {:try_start_65 .. :try_end_65} :catchall_3c

    if-eqz v1, :cond_51

    .line 1865
    :try_start_66
    move-object v1, v15

    check-cast v1, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;

    move-object v10, v1

    .line 1866
    .local v10, "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    iget-object v1, v10, Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;->noSuchMethodMethod:Lorg/mozilla/javascript/Callable;

    move-object v9, v1

    .line 1869
    .local v9, "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    nop

    instance-of v1, v9, Lorg/mozilla/javascript/InterpretedFunction;

    if-eqz v1, :cond_50

    .line 1870
    move-object v1, v9

    check-cast v1, Lorg/mozilla/javascript/InterpretedFunction;

    move-object v8, v1

    .line 1872
    .local v8, "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    iget-object v1, v11, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;

    iget-object v2, v8, Lorg/mozilla/javascript/InterpretedFunction;->securityDomain:Ljava/lang/Object;
    :try_end_66
    .catchall {:try_start_66 .. :try_end_66} :catchall_3a

    if-ne v1, v2, :cond_4f

    .line 1874
    nop

    .line 1875
    move-object/from16 v1, p0

    move-object v2, v11

    move/from16 v3, v31

    move-object v4, v14

    move-object/from16 v5, v36

    move/from16 v6, v45

    move v7, v12

    move-object/from16 v27, v8

    .end local v8    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .local v27, "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    move-object/from16 v8, v29

    move-object/from16 v28, v9

    .end local v9    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .local v28, "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    move-object/from16 v9, p2

    move-object/from16 v30, v10

    .end local v10    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .local v30, "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    move-object/from16 v49, v25

    move-object/from16 v25, v15

    move-object v15, v11

    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v25, "fun":Lorg/mozilla/javascript/Callable;
    .local v49, "DBL_MRK":Ljava/lang/Object;
    move-object/from16 v11, v27

    :try_start_67
    invoke-static/range {v1 .. v11}, Lorg/mozilla/javascript/Interpreter;->initFrameForNoSuchMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I[Ljava/lang/Object;[DIILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;Lorg/mozilla/javascript/InterpretedFunction;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v1
    :try_end_67
    .catchall {:try_start_67 .. :try_end_67} :catchall_39

    move-object v7, v1

    .line 1887
    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v14, v13

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v12, v37

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v2, v44

    move-object/from16 v13, v49

    const/4 v10, 0x1

    goto/16 :goto_3

    .line 2475
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v25    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v28    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v30    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "sDbl":[D
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v45    # "stackTop":I
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_39
    move-exception v0

    move-object v5, v0

    move-object v9, v15

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    goto/16 :goto_31

    .line 1872
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .restart local v8    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v9    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .restart local v10    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v12    # "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .local v25, "DBL_MRK":Ljava/lang/Object;
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v36    # "sDbl":[D
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v45    # "stackTop":I
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_4f
    move-object/from16 v27, v8

    move-object/from16 v28, v9

    move-object/from16 v30, v10

    move-object/from16 v49, v25

    move-object/from16 v25, v15

    move-object v15, v11

    .end local v8    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v9    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .end local v10    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v25, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .restart local v28    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .restart local v30    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto :goto_25

    .line 1869
    .end local v27    # "ifun":Lorg/mozilla/javascript/InterpretedFunction;
    .end local v28    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .end local v30    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .restart local v9    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .restart local v10    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "fun":Lorg/mozilla/javascript/Callable;
    .local v25, "DBL_MRK":Ljava/lang/Object;
    :cond_50
    move-object/from16 v28, v9

    move-object/from16 v30, v10

    move-object/from16 v49, v25

    move-object/from16 v25, v15

    move-object v15, v11

    .end local v9    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .end local v10    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v25, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v28    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .restart local v30    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto :goto_25

    .line 2475
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v28    # "noSuchMethodMethod":Lorg/mozilla/javascript/Callable;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v30    # "noSuchMethodShim":Lorg/mozilla/javascript/ScriptRuntime$NoSuchMethodShim;
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v36    # "sDbl":[D
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v45    # "stackTop":I
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v25, "DBL_MRK":Ljava/lang/Object;
    :catchall_3a
    move-exception v0

    move-object v15, v11

    move-object/from16 v49, v25

    move-object v5, v0

    move-object v9, v15

    move-object/from16 v1, v24

    move/from16 v4, v31

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v25    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto/16 :goto_31

    .line 1863
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v12    # "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v25    # "DBL_MRK":Ljava/lang/Object;
    .restart local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v36    # "sDbl":[D
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v45    # "stackTop":I
    .restart local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    :cond_51
    move-object/from16 v49, v25

    move-object/from16 v25, v15

    move-object v15, v11

    .line 1892
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v25, "fun":Lorg/mozilla/javascript/Callable;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    :goto_25
    :try_start_68
    iput-object v15, v13, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    .line 1893
    iput v12, v15, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 1894
    move/from16 v3, v45

    .end local v45    # "stackTop":I
    .local v3, "stackTop":I
    iput v3, v15, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I
    :try_end_68
    .catchall {:try_start_68 .. :try_end_68} :catchall_3b

    .line 1895
    add-int/lit8 v1, v3, 0x2

    .line 1900
    move/from16 v5, v31

    move-object/from16 v4, v36

    .end local v31    # "indexReg":I
    .end local v36    # "sDbl":[D
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    :try_start_69
    invoke-static {v14, v4, v1, v5}, Lorg/mozilla/javascript/Interpreter;->getArgsArray([Ljava/lang/Object;[DII)[Ljava/lang/Object;

    move-result-object v1

    .line 1896
    move-object/from16 v7, p2

    move-object/from16 v2, v25

    move-object/from16 v6, v29

    .end local v25    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v29    # "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "calleeScope":Lorg/mozilla/javascript/Scriptable;
    .local v2, "fun":Lorg/mozilla/javascript/Callable;
    .local v6, "funThisObj":Lorg/mozilla/javascript/Scriptable;
    .local v7, "calleeScope":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v2, v13, v7, v6, v1}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v14, v3
    :try_end_69
    .catchall {:try_start_69 .. :try_end_69} :catchall_43

    .line 1903
    nop

    .line 1229
    .end local v2    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v4    # "sDbl":[D
    .end local v5    # "indexReg":I
    .end local v12    # "op":I
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .local v8, "sDbl":[D
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    .restart local v13    # "iCode":[B
    .local v15, "vars":[Ljava/lang/Object;
    :goto_26
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object v7, v15

    move-object/from16 v12, v37

    move-object/from16 v15, v38

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v11, v44

    const/4 v10, 0x1

    move-object v14, v13

    move-object/from16 v13, v49

    .end local v6    # "indexReg":I
    .end local v7    # "undefined":Ljava/lang/Object;
    .end local v8    # "sDbl":[D
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "DBL_MRK":Ljava/lang/Object;
    .end local v13    # "iCode":[B
    .restart local v4    # "sDbl":[D
    .restart local v5    # "indexReg":I
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v5    # "indexReg":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    .restart local v31    # "indexReg":I
    :catchall_3b
    move-exception v0

    move/from16 v5, v31

    move v4, v5

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    .end local v31    # "indexReg":I
    .restart local v5    # "indexReg":I
    goto/16 :goto_31

    .end local v5    # "indexReg":I
    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v11, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v25, "DBL_MRK":Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    :catchall_3c
    move-exception v0

    move-object v15, v11

    move-object/from16 v49, v25

    move/from16 v5, v31

    move v4, v5

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v25    # "DBL_MRK":Ljava/lang/Object;
    .end local v31    # "indexReg":I
    .restart local v5    # "indexReg":I
    .restart local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto/16 :goto_31

    .end local v5    # "indexReg":I
    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v6, "undefined":Ljava/lang/Object;
    .local v7, "indexReg":I
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v25    # "DBL_MRK":Ljava/lang/Object;
    :catchall_3d
    move-exception v0

    move-object/from16 v37, v6

    move v5, v7

    move-object v13, v10

    move-object v15, v11

    move-object/from16 v49, v25

    const/16 v18, 0x0

    move v4, v5

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    .end local v6    # "undefined":Ljava/lang/Object;
    .end local v7    # "indexReg":I
    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v25    # "DBL_MRK":Ljava/lang/Object;
    .restart local v5    # "indexReg":I
    .restart local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto/16 :goto_31

    .end local v5    # "indexReg":I
    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .restart local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v25    # "DBL_MRK":Ljava/lang/Object;
    .restart local v31    # "indexReg":I
    .restart local v46    # "undefined":Ljava/lang/Object;
    :catchall_3e
    move-exception v0

    move-object v13, v10

    move-object v15, v11

    move-object/from16 v49, v25

    move/from16 v5, v31

    move-object/from16 v37, v46

    const/16 v18, 0x0

    move v4, v5

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    .end local v11    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v25    # "DBL_MRK":Ljava/lang/Object;
    .end local v31    # "indexReg":I
    .end local v46    # "undefined":Ljava/lang/Object;
    .restart local v5    # "indexReg":I
    .restart local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto/16 :goto_31

    .end local v5    # "indexReg":I
    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v6, "indexReg":I
    .local v7, "undefined":Ljava/lang/Object;
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v11, "DBL_MRK":Ljava/lang/Object;
    :catchall_3f
    move-exception v0

    move v5, v6

    move-object/from16 v37, v7

    move-object v15, v9

    move-object v13, v10

    move-object/from16 v49, v11

    const/16 v18, 0x0

    goto :goto_27

    :catchall_40
    move-exception v0

    move/from16 v18, v5

    move v5, v6

    move-object/from16 v37, v7

    move-object v15, v9

    move-object v13, v10

    move-object/from16 v49, v11

    :goto_27
    move v4, v5

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    .end local v6    # "indexReg":I
    .end local v7    # "undefined":Ljava/lang/Object;
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "DBL_MRK":Ljava/lang/Object;
    .restart local v5    # "indexReg":I
    .restart local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    goto/16 :goto_31

    .line 1664
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v6, "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v8, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .local v10, "op":I
    .local v11, "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .local v13, "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_73
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object/from16 v37, v12

    move-object/from16 v49, v13

    move-object v13, v14

    move-object/from16 v38, v15

    const/16 v18, 0x0

    move-object v14, v5

    move-object v15, v7

    move v12, v10

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v9    # "instructionCounting":Z
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    :try_start_6a
    iget v1, v15, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I
    :try_end_6a
    .catchall {:try_start_6a .. :try_end_6a} :catchall_42

    add-int/2addr v1, v5

    .line 1665
    .end local v5    # "indexReg":I
    .local v1, "indexReg":I
    const/4 v6, 0x0

    :try_start_6b
    aput-object v6, v14, v1
    :try_end_6b
    .catchall {:try_start_6b .. :try_end_6b} :catchall_41

    .line 1666
    move-object v5, v14

    move-object v7, v15

    move-object/from16 v12, v37

    move-object/from16 v15, v38

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v11, v44

    const/4 v10, 0x1

    move-object v14, v13

    move-object/from16 v13, v49

    move-object/from16 v50, v4

    move v4, v1

    move-object/from16 v1, v50

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    :catchall_41
    move-exception v0

    move-object v5, v0

    move v4, v1

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    goto/16 :goto_31

    .end local v1    # "indexReg":I
    .restart local v5    # "indexReg":I
    :catchall_42
    move-exception v0

    const/4 v6, 0x0

    move v4, v5

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 2253
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_74
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object/from16 v37, v12

    move-object/from16 v49, v13

    move-object v13, v14

    move-object/from16 v38, v15

    const/4 v6, 0x0

    const/16 v18, 0x0

    move-object v14, v5

    move-object v15, v7

    move v12, v10

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v9    # "instructionCounting":Z
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    :try_start_6c
    aget-object v1, v14, v3

    .line 2254
    .local v1, "value":Ljava/lang/Object;
    add-int/lit8 v3, v3, -0x1

    .line 2255
    aget-wide v7, v4, v3

    double-to-int v2, v7

    .line 2256
    .local v2, "i":I
    aget-object v7, v14, v3

    check-cast v7, [Ljava/lang/Object;

    check-cast v7, [Ljava/lang/Object;

    aput-object v1, v7, v2

    .line 2257
    add-int/lit8 v7, v3, -0x1

    aget-object v7, v14, v7

    check-cast v7, [I

    check-cast v7, [I

    const/4 v8, -0x1

    aput v8, v7, v2

    .line 2258
    add-int/lit8 v7, v2, 0x1

    int-to-double v7, v7

    aput-wide v7, v4, v3
    :try_end_6c
    .catchall {:try_start_6c .. :try_end_6c} :catchall_43

    .line 2259
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object v7, v15

    move-object/from16 v12, v37

    move-object/from16 v15, v38

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v11, v44

    const/4 v10, 0x1

    move-object v14, v13

    move-object/from16 v13, v49

    goto/16 :goto_5

    .line 2475
    .end local v1    # "value":Ljava/lang/Object;
    .end local v2    # "i":I
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    :catchall_43
    move-exception v0

    move v4, v5

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 2263
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_75
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object/from16 v37, v12

    move-object/from16 v49, v13

    move-object v13, v14

    move-object/from16 v38, v15

    const/4 v6, 0x0

    const/16 v18, 0x0

    move-object v14, v5

    move-object v15, v7

    move v12, v10

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v9    # "instructionCounting":Z
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    :try_start_6d
    aget-object v1, v14, v3

    .line 2264
    .local v1, "value":Ljava/lang/Object;
    add-int/lit8 v3, v3, -0x1

    .line 2265
    aget-wide v7, v4, v3

    double-to-int v2, v7

    .line 2266
    .restart local v2    # "i":I
    aget-object v7, v14, v3

    check-cast v7, [Ljava/lang/Object;

    check-cast v7, [Ljava/lang/Object;

    aput-object v1, v7, v2

    .line 2267
    add-int/lit8 v7, v3, -0x1

    aget-object v7, v14, v7

    check-cast v7, [I

    check-cast v7, [I
    :try_end_6d
    .catchall {:try_start_6d .. :try_end_6d} :catchall_45

    const/4 v8, 0x1

    :try_start_6e
    aput v8, v7, v2

    .line 2268
    add-int/lit8 v7, v2, 0x1

    int-to-double v9, v7

    aput-wide v9, v4, v3
    :try_end_6e
    .catchall {:try_start_6e .. :try_end_6e} :catchall_44

    .line 2269
    move-object v1, v4

    move v4, v5

    move v10, v8

    move-object v5, v14

    move-object v7, v15

    move-object/from16 v12, v37

    move-object/from16 v15, v38

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object/from16 v11, v44

    move-object v14, v13

    move-object/from16 v13, v49

    goto/16 :goto_5

    .line 2475
    .end local v1    # "value":Ljava/lang/Object;
    .end local v2    # "i":I
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    :catchall_44
    move-exception v0

    move v4, v5

    move/from16 v25, v8

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    move-object v5, v0

    goto/16 :goto_31

    :catchall_45
    move-exception v0

    const/4 v8, 0x1

    move v4, v5

    move/from16 v25, v8

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object/from16 v7, v49

    move-object v5, v0

    goto/16 :goto_31

    .line 1545
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .end local v44    # "stringReg":Ljava/lang/String;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .restart local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "instructionCounting":Z
    .restart local v10    # "op":I
    .restart local v11    # "stringReg":Ljava/lang/String;
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_76
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v44, v11

    move-object/from16 v37, v12

    move-object/from16 v49, v13

    move-object v13, v14

    move-object/from16 v38, v15

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/16 v18, 0x0

    move-object v14, v5

    move-object v15, v7

    move v12, v10

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v7    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v9    # "instructionCounting":Z
    .end local v10    # "op":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    .restart local v44    # "stringReg":Ljava/lang/String;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    :try_start_6f
    aget-object v1, v14, v3
    :try_end_6f
    .catchall {:try_start_6f .. :try_end_6f} :catchall_49

    .line 1546
    .local v1, "rhs":Ljava/lang/Object;
    move-object/from16 v7, v49

    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .local v7, "DBL_MRK":Ljava/lang/Object;
    if-ne v1, v7, :cond_52

    .line 1547
    :try_start_70
    aget-wide v9, v4, v3

    invoke-static {v9, v10}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2
    :try_end_70
    .catchall {:try_start_70 .. :try_end_70} :catchall_46

    move-object v1, v2

    goto :goto_28

    .line 2475
    .end local v1    # "rhs":Ljava/lang/Object;
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    :catchall_46
    move-exception v0

    move v4, v5

    move/from16 v25, v8

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object/from16 v2, v44

    move-object v5, v0

    goto/16 :goto_31

    .line 1548
    .restart local v1    # "rhs":Ljava/lang/Object;
    .restart local v3    # "stackTop":I
    .restart local v4    # "sDbl":[D
    .restart local v12    # "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    :cond_52
    :goto_28
    add-int/lit8 v3, v3, -0x1

    .line 1549
    :try_start_71
    aget-object v2, v14, v3

    check-cast v2, Lorg/mozilla/javascript/Scriptable;
    :try_end_71
    .catchall {:try_start_71 .. :try_end_71} :catchall_48

    .line 1550
    .local v2, "lhs":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 1551
    move-object/from16 v11, v44

    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v11    # "stringReg":Ljava/lang/String;
    :try_start_72
    invoke-static {v2, v1, v13, v11}, Lorg/mozilla/javascript/ScriptRuntime;->setConst(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v14, v3
    :try_end_72
    .catchall {:try_start_72 .. :try_end_72} :catchall_47

    .line 1552
    move-object v1, v4

    move v4, v5

    move v10, v8

    move-object v5, v14

    move-object/from16 v12, v37

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    move/from16 v9, v42

    move-object v14, v13

    move-object v13, v7

    move-object v7, v15

    move-object/from16 v15, v38

    goto/16 :goto_5

    .line 2475
    .end local v1    # "rhs":Ljava/lang/Object;
    .end local v2    # "lhs":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v38    # "vars":[Ljava/lang/Object;
    .end local v39    # "iCode":[B
    :catchall_47
    move-exception v0

    move v4, v5

    move/from16 v25, v8

    move-object v2, v11

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    goto/16 :goto_31

    .end local v11    # "stringReg":Ljava/lang/String;
    .restart local v44    # "stringReg":Ljava/lang/String;
    :catchall_48
    move-exception v0

    move-object/from16 v11, v44

    move v4, v5

    move/from16 v25, v8

    move-object v2, v11

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    .end local v44    # "stringReg":Ljava/lang/String;
    .restart local v11    # "stringReg":Ljava/lang/String;
    goto/16 :goto_31

    .end local v7    # "DBL_MRK":Ljava/lang/Object;
    .end local v11    # "stringReg":Ljava/lang/String;
    .restart local v44    # "stringReg":Ljava/lang/String;
    .restart local v49    # "DBL_MRK":Ljava/lang/Object;
    :catchall_49
    move-exception v0

    move-object/from16 v11, v44

    move-object/from16 v7, v49

    move v4, v5

    move/from16 v25, v8

    move-object v2, v11

    move-object v9, v15

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    .end local v44    # "stringReg":Ljava/lang/String;
    .end local v49    # "DBL_MRK":Ljava/lang/Object;
    .restart local v7    # "DBL_MRK":Ljava/lang/Object;
    .restart local v11    # "stringReg":Ljava/lang/String;
    goto/16 :goto_31

    .line 2006
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_77
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v12

    move-object/from16 v38, v15

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/16 v18, 0x0

    move-object v15, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v9    # "instructionCounting":Z
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v38    # "vars":[Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    :try_start_73
    iget v1, v15, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v15, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v39, v1
    :try_end_73
    .catchall {:try_start_73 .. :try_end_73} :catchall_4b

    .line 2009
    .end local v5    # "indexReg":I
    .local v1, "indexReg":I
    :goto_29
    nop

    .line 2010
    move-object/from16 v25, v15

    move-object/from16 v26, v14

    move-object/from16 v27, v4

    move/from16 v28, v3

    move-object v9, v15

    move-object/from16 v15, v38

    .end local v38    # "vars":[Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v15, "vars":[Ljava/lang/Object;
    move-object/from16 v29, v15

    move-object/from16 v30, v16

    move-object/from16 v31, v17

    move/from16 v32, v1

    :try_start_74
    invoke-static/range {v25 .. v32}, Lorg/mozilla/javascript/Interpreter;->doSetConstVar(Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;[DI[Ljava/lang/Object;[D[II)I

    move-result v2
    :try_end_74
    .catchall {:try_start_74 .. :try_end_74} :catchall_4a

    move v3, v2

    .line 2019
    move v10, v8

    move-object v5, v14

    move-object/from16 v12, v37

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    move-object/from16 v50, v4

    move v4, v1

    move-object/from16 v1, v50

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v39    # "iCode":[B
    :catchall_4a
    move-exception v0

    move-object v5, v0

    move v4, v1

    move/from16 v25, v8

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    goto/16 :goto_31

    .end local v1    # "indexReg":I
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v5    # "indexReg":I
    .local v15, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :catchall_4b
    move-exception v0

    move-object v9, v15

    move v4, v5

    move/from16 v25, v8

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    .end local v15    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    goto/16 :goto_31

    .line 1237
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v15, "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_78
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v12

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    :try_start_75
    iget-boolean v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v1, :cond_54

    .line 1240
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    sub-int/2addr v1, v8

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 1241
    invoke-static {v9}, Lorg/mozilla/javascript/Interpreter;->captureFrameForGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;)Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v1

    .line 1242
    .local v1, "generatorFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    iput-boolean v8, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 1243
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    const/16 v10, 0xc8

    if-lt v2, v10, :cond_53

    .line 1244
    new-instance v2, Lorg/mozilla/javascript/ES6Generator;

    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v6, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    invoke-direct {v2, v10, v6, v1}, Lorg/mozilla/javascript/ES6Generator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;Ljava/lang/Object;)V

    iput-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    move-object/from16 v6, v39

    move-object/from16 v8, v41

    goto/16 :goto_2b

    .line 1250
    :cond_53
    new-instance v2, Lorg/mozilla/javascript/NativeGenerator;

    iget-object v6, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v10, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->fnOrScript:Lorg/mozilla/javascript/InterpretedFunction;

    invoke-direct {v2, v6, v10, v1}, Lorg/mozilla/javascript/NativeGenerator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;Ljava/lang/Object;)V

    iput-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;
    :try_end_75
    .catchall {:try_start_75 .. :try_end_75} :catchall_4c

    .line 1256
    move-object/from16 v6, v39

    move-object/from16 v8, v41

    goto/16 :goto_2b

    .line 1237
    .end local v1    # "generatorFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_54
    move-object/from16 v6, v39

    move-object/from16 v8, v41

    goto/16 :goto_2c

    .line 2475
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local v39    # "iCode":[B
    :catchall_4c
    move-exception v0

    move v4, v5

    move/from16 v25, v8

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v8, v41

    move-object v5, v0

    goto/16 :goto_31

    .line 1282
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_79
    move-object/from16 v39, v6

    move-object/from16 v41, v8

    move/from16 v42, v9

    move-object/from16 v37, v12

    const/4 v8, 0x1

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v39    # "iCode":[B
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v42    # "instructionCounting":Z
    :try_start_76
    iput-boolean v8, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 1283
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    move-object/from16 v6, v39

    .end local v39    # "iCode":[B
    .restart local v6    # "iCode":[B
    invoke-static {v6, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v1

    .line 1284
    .local v1, "sourceLine":I
    new-instance v2, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 1286
    invoke-static {v10}, Lorg/mozilla/javascript/NativeIterator;->getStopIterationObject(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v10

    iget-object v8, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v8, v8, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v2, v10, v8, v1}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V
    :try_end_76
    .catchall {:try_start_76 .. :try_end_76} :catchall_4d

    move-object/from16 v8, v41

    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :try_start_77
    iput-object v2, v8, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    .line 1290
    goto/16 :goto_2b

    .line 2475
    .end local v1    # "sourceLine":I
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    :catchall_4d
    move-exception v0

    move-object/from16 v8, v41

    move v4, v5

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    const/16 v25, 0x1

    move-object v5, v0

    .end local v41    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    goto/16 :goto_31

    .line 2345
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_7a
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v1, :cond_5a

    .line 2346
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    invoke-interface {v1, v13}, Lorg/mozilla/javascript/debug/DebugFrame;->onDebuggerStatement(Lorg/mozilla/javascript/Context;)V

    goto/16 :goto_2e

    .line 1295
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_7b
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    const/4 v1, 0x1

    iput-boolean v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 1296
    aget-object v1, v14, v3

    iput-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    .line 1297
    aget-wide v1, v4, v3

    iput-wide v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1298
    add-int/lit8 v3, v3, -0x1

    .line 1300
    new-instance v1, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    sget-object v10, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v2, v10, :cond_55

    move/from16 p2, v3

    .end local v3    # "stackTop":I
    .local p2, "stackTop":I
    iget-wide v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D

    .line 1303
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_2a

    .end local p2    # "stackTop":I
    .restart local v3    # "stackTop":I
    :cond_55
    move/from16 p2, v3

    .end local v3    # "stackTop":I
    .restart local p2    # "stackTop":I
    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;

    :goto_2a
    invoke-direct {v1, v2}, Lorg/mozilla/javascript/NativeIterator$StopIteration;-><init>(Ljava/lang/Object;)V

    .line 1306
    .local v1, "si":Lorg/mozilla/javascript/NativeIterator$StopIteration;
    iget v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v6, v2}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v2

    .line 1307
    .local v2, "sourceLine":I
    new-instance v3, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v10, v10, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v3, v1, v10, v2}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    iput-object v3, v8, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    .line 1310
    move/from16 v3, p2

    .line 2460
    .end local v1    # "si":Lorg/mozilla/javascript/NativeIterator$StopIteration;
    .end local v2    # "sourceLine":I
    .end local v12    # "op":I
    .end local p2    # "stackTop":I
    .restart local v3    # "stackTop":I
    :goto_2b
    const/4 v1, 0x0

    invoke-static {v13, v9, v1}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    .line 2461
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->result:Ljava/lang/Object;
    :try_end_77
    .catchall {:try_start_77 .. :try_end_77} :catchall_50

    .line 2462
    .end local v21    # "interpreterResult":Ljava/lang/Object;
    .local v1, "interpreterResult":Ljava/lang/Object;
    move/from16 p2, v3

    .end local v3    # "stackTop":I
    .restart local p2    # "stackTop":I
    :try_start_78
    iget-wide v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->resultDbl:D
    :try_end_78
    .catchall {:try_start_78 .. :try_end_78} :catchall_4f

    .line 2463
    .end local v22    # "interpreterResultDbl":D
    .local v2, "interpreterResultDbl":D
    :try_start_79
    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v10, :cond_57

    .line 2464
    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-object v9, v10

    .line 2465
    iget-boolean v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-eqz v10, :cond_56

    .line 2466
    invoke-virtual {v9}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object v10

    move-object v9, v10

    .line 2468
    :cond_56
    invoke-static {v9, v1, v2, v3}, Lorg/mozilla/javascript/Interpreter;->setCallResult(Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;D)V
    :try_end_79
    .catchall {:try_start_79 .. :try_end_79} :catchall_4e

    .line 2469
    const/16 v21, 0x0

    .line 2470
    .end local v1    # "interpreterResult":Ljava/lang/Object;
    .restart local v21    # "interpreterResult":Ljava/lang/Object;
    move-wide/from16 v22, v2

    move v4, v5

    move-object v2, v11

    move-object v14, v13

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_3

    .line 2472
    .end local v21    # "interpreterResult":Ljava/lang/Object;
    .restart local v1    # "interpreterResult":Ljava/lang/Object;
    :cond_57
    move v4, v5

    move-object/from16 v5, v24

    goto/16 :goto_3b

    .line 2475
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .end local p2    # "stackTop":I
    :catchall_4e
    move-exception v0

    move-object/from16 v21, v1

    move-wide/from16 v22, v2

    move v4, v5

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .end local v2    # "interpreterResultDbl":D
    .restart local v22    # "interpreterResultDbl":D
    :catchall_4f
    move-exception v0

    move-object/from16 v21, v1

    move v4, v5

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 1234
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v21    # "interpreterResult":Ljava/lang/Object;
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_7c
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .line 1264
    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    :goto_2c
    :try_start_7a
    iget-boolean v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v1, :cond_59

    .line 1265
    const/16 v1, -0x42

    if-ne v12, v1, :cond_58

    const/4 v1, 0x1

    goto :goto_2d

    :cond_58
    move/from16 v1, v18

    :goto_2d
    invoke-static {v13, v9, v3, v8, v1}, Lorg/mozilla/javascript/Interpreter;->freezeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;Z)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 1272
    :cond_59
    invoke-static {v9, v3, v8, v12}, Lorg/mozilla/javascript/Interpreter;->thawGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;I)Ljava/lang/Object;

    move-result-object v1

    .line 1273
    .local v1, "obj":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_5a

    .line 1274
    move-object v2, v1

    .line 1275
    .end local v24    # "throwable":Ljava/lang/Object;
    .local v2, "throwable":Ljava/lang/Object;
    move v4, v5

    move-object/from16 v6, v21

    move-wide/from16 v14, v22

    const/16 v25, 0x1

    goto/16 :goto_32

    .line 1229
    .end local v1    # "obj":Ljava/lang/Object;
    .end local v2    # "throwable":Ljava/lang/Object;
    .end local v12    # "op":I
    .restart local v24    # "throwable":Ljava/lang/Object;
    :cond_5a
    :goto_2e
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2475
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    :catchall_50
    move-exception v0

    move v4, v5

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    const/16 v25, 0x1

    move-object v5, v0

    goto/16 :goto_31

    .line 2412
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .local v1, "sDbl":[D
    .restart local v3    # "stackTop":I
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .restart local v6    # "iCode":[B
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v15    # "vars":[Ljava/lang/Object;
    .restart local v16    # "varDbls":[D
    .restart local v17    # "varAttributes":[I
    .restart local v33    # "strings":[Ljava/lang/String;
    .restart local v34    # "bigInts":[Ljava/math/BigInteger;
    :pswitch_7d
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    aget-object v1, v34, v18

    move-object/from16 v35, v1

    .line 2413
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2415
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_7e
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    const/4 v1, 0x1

    aget-object v2, v34, v1

    move-object/from16 v35, v2

    .line 2416
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2418
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_7f
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    const/4 v1, 0x2

    aget-object v2, v34, v1

    move-object/from16 v35, v2

    .line 2419
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2421
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_80
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    const/4 v1, 0x3

    aget-object v1, v34, v1

    move-object/from16 v35, v1

    .line 2422
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2424
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_81
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    aget-byte v1, v6, v1

    and-int/lit16 v1, v1, 0xff

    aget-object v1, v34, v1

    move-object/from16 v35, v1

    .line 2425
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2426
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2428
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_82
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v6, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v1

    aget-object v1, v34, v1

    move-object/from16 v35, v1

    .line 2429
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2430
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2432
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_83
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v6, v1}, Lorg/mozilla/javascript/Interpreter;->getInt([BI)I

    move-result v1

    aget-object v1, v34, v1

    move-object/from16 v35, v1

    .line 2433
    iget v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    add-int/2addr v1, v2

    iput v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 2434
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2227
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .restart local v1    # "sDbl":[D
    .local v4, "indexReg":I
    .local v5, "stack":[Ljava/lang/Object;
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v10    # "op":I
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :pswitch_84
    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move v12, v10

    move-object v7, v13

    move-object v13, v14

    move-object v14, v5

    move v5, v4

    move-object v4, v1

    .end local v1    # "sDbl":[D
    .end local v10    # "op":I
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .local v4, "sDbl":[D
    .local v5, "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v12, "op":I
    .restart local v14    # "stack":[Ljava/lang/Object;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsTemplateLiterals:[Ljava/lang/Object;

    .line 2228
    .local v1, "templateLiterals":[Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    iget-object v2, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 2229
    invoke-static {v13, v2, v1, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getTemplateLiteralCallSite(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    aput-object v2, v14, v3
    :try_end_7a
    .catchall {:try_start_7a .. :try_end_7a} :catchall_50

    .line 2231
    move-object v1, v4

    move v4, v5

    move-object v5, v14

    move-object/from16 v12, v37

    const/4 v10, 0x1

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_5

    .line 2436
    .end local v1    # "templateLiterals":[Ljava/lang/Object;
    :goto_2f
    :try_start_7b
    invoke-static {v1}, Lorg/mozilla/javascript/Interpreter;->dumpICode(Lorg/mozilla/javascript/InterpreterData;)V

    .line 2437
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Unknown icode : "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, " @ pc : "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I
    :try_end_7b
    .catchall {:try_start_7b .. :try_end_7b} :catchall_52

    const/16 v25, 0x1

    add-int/lit8 v10, v10, -0x1

    :try_start_7c
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v5    # "indexReg":I
    .end local v7    # "DBL_MRK":Ljava/lang/Object;
    .end local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v19    # "INVOCATION_COST":I
    .end local v20    # "EXCEPTION_COST":I
    .end local v21    # "interpreterResult":Ljava/lang/Object;
    .end local v22    # "interpreterResultDbl":D
    .end local v24    # "throwable":Ljava/lang/Object;
    .end local v35    # "bigIntReg":Ljava/math/BigInteger;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    throw v1
    :try_end_7c
    .catchall {:try_start_7c .. :try_end_7c} :catchall_51

    .line 2475
    .end local v3    # "stackTop":I
    .end local v4    # "sDbl":[D
    .end local v6    # "iCode":[B
    .end local v12    # "op":I
    .end local v14    # "stack":[Ljava/lang/Object;
    .end local v15    # "vars":[Ljava/lang/Object;
    .end local v16    # "varDbls":[D
    .end local v17    # "varAttributes":[I
    .end local v33    # "strings":[Ljava/lang/String;
    .end local v34    # "bigInts":[Ljava/math/BigInteger;
    .restart local v5    # "indexReg":I
    .restart local v7    # "DBL_MRK":Ljava/lang/Object;
    .restart local v8    # "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .restart local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v11    # "stringReg":Ljava/lang/String;
    .restart local v19    # "INVOCATION_COST":I
    .restart local v20    # "EXCEPTION_COST":I
    .restart local v21    # "interpreterResult":Ljava/lang/Object;
    .restart local v22    # "interpreterResultDbl":D
    .restart local v24    # "throwable":Ljava/lang/Object;
    .restart local v35    # "bigIntReg":Ljava/math/BigInteger;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_51
    move-exception v0

    move v4, v5

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object v5, v0

    goto :goto_31

    :catchall_52
    move-exception v0

    const/16 v25, 0x1

    move v4, v5

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object v5, v0

    goto :goto_31

    .end local v5    # "indexReg":I
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .local v4, "indexReg":I
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .local v12, "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :catchall_53
    move-exception v0

    move v5, v4

    move/from16 v42, v9

    move-object/from16 v37, v12

    const/16 v18, 0x0

    const/16 v25, 0x1

    goto :goto_30

    :catchall_54
    move-exception v0

    move v5, v4

    move/from16 v42, v9

    move/from16 v25, v10

    move-object/from16 v37, v12

    const/16 v18, 0x0

    :goto_30
    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v2, v11

    move-object/from16 v1, v24

    move-object/from16 v3, v35

    move-object v5, v0

    .end local v4    # "indexReg":I
    .end local v12    # "undefined":Ljava/lang/Object;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .restart local v5    # "indexReg":I
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    goto :goto_31

    .end local v5    # "indexReg":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v35    # "bigIntReg":Ljava/math/BigInteger;
    .end local v37    # "undefined":Ljava/lang/Object;
    .end local v42    # "instructionCounting":Z
    .local v2, "stringReg":Ljava/lang/String;
    .local v3, "bigIntReg":Ljava/math/BigInteger;
    .restart local v4    # "indexReg":I
    .local v7, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .local v9, "instructionCounting":Z
    .restart local v12    # "undefined":Ljava/lang/Object;
    .restart local v13    # "DBL_MRK":Ljava/lang/Object;
    :catchall_55
    move-exception v0

    move/from16 v42, v9

    move/from16 v25, v10

    move-object/from16 v37, v12

    const/16 v18, 0x0

    move-object v9, v7

    move-object v7, v13

    move-object v13, v14

    move-object v5, v0

    move-object/from16 v1, v24

    .line 2476
    .end local v12    # "undefined":Ljava/lang/Object;
    .end local v13    # "DBL_MRK":Ljava/lang/Object;
    .end local v24    # "throwable":Ljava/lang/Object;
    .local v1, "throwable":Ljava/lang/Object;
    .local v5, "ex":Ljava/lang/Throwable;
    .local v7, "DBL_MRK":Ljava/lang/Object;
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .restart local v37    # "undefined":Ljava/lang/Object;
    .restart local v42    # "instructionCounting":Z
    :goto_31
    if-nez v1, :cond_74

    .line 2481
    move-object v1, v5

    move-object v11, v2

    move-object/from16 v35, v3

    move-object/from16 v6, v21

    move-wide/from16 v14, v22

    .line 2487
    .end local v2    # "stringReg":Ljava/lang/String;
    .end local v3    # "bigIntReg":Ljava/math/BigInteger;
    .end local v5    # "ex":Ljava/lang/Throwable;
    .end local v21    # "interpreterResult":Ljava/lang/Object;
    .end local v22    # "interpreterResultDbl":D
    .local v6, "interpreterResult":Ljava/lang/Object;
    .restart local v11    # "stringReg":Ljava/lang/String;
    .local v14, "interpreterResultDbl":D
    .restart local v35    # "bigIntReg":Ljava/math/BigInteger;
    :goto_32
    if-nez v1, :cond_5b

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2490
    :cond_5b
    const/4 v10, 0x2

    .line 2491
    .local v10, "EX_CATCH_STATE":I
    const/4 v12, 0x1

    .line 2492
    .local v12, "EX_FINALLY_STATE":I
    const/16 v16, 0x0

    .line 2495
    .local v16, "EX_NO_JS_STATE":I
    const/4 v2, 0x0

    .line 2497
    .local v2, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    if-eqz v8, :cond_5c

    iget v3, v8, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_5c

    iget-object v3, v8, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    if-ne v1, v3, :cond_5c

    .line 2500
    const/4 v3, 0x1

    .local v3, "exState":I
    goto :goto_35

    .line 2501
    .end local v3    # "exState":I
    :cond_5c
    instance-of v3, v1, Lorg/mozilla/javascript/JavaScriptException;

    if-eqz v3, :cond_5d

    .line 2502
    const/4 v3, 0x2

    .restart local v3    # "exState":I
    goto :goto_35

    .line 2503
    .end local v3    # "exState":I
    :cond_5d
    instance-of v3, v1, Lorg/mozilla/javascript/EcmaError;

    if-eqz v3, :cond_5e

    .line 2505
    const/4 v3, 0x2

    .restart local v3    # "exState":I
    goto :goto_35

    .line 2506
    .end local v3    # "exState":I
    :cond_5e
    instance-of v3, v1, Lorg/mozilla/javascript/EvaluatorException;

    if-eqz v3, :cond_5f

    .line 2507
    const/4 v3, 0x2

    .restart local v3    # "exState":I
    goto :goto_35

    .line 2508
    .end local v3    # "exState":I
    :cond_5f
    instance-of v3, v1, Lorg/mozilla/javascript/ContinuationPending;

    if-eqz v3, :cond_60

    .line 2509
    const/4 v3, 0x0

    .restart local v3    # "exState":I
    goto :goto_35

    .line 2510
    .end local v3    # "exState":I
    :cond_60
    instance-of v3, v1, Ljava/lang/RuntimeException;

    if-eqz v3, :cond_62

    .line 2511
    nop

    .line 2512
    const/16 v3, 0xd

    invoke-virtual {v13, v3}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_61

    const/4 v3, 0x2

    goto :goto_33

    :cond_61
    move/from16 v3, v25

    .restart local v3    # "exState":I
    :goto_33
    goto :goto_35

    .line 2515
    .end local v3    # "exState":I
    :cond_62
    const/16 v3, 0xd

    instance-of v5, v1, Ljava/lang/Error;

    if-eqz v5, :cond_64

    .line 2516
    nop

    .line 2517
    invoke-virtual {v13, v3}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_63

    const/4 v3, 0x2

    goto :goto_34

    :cond_63
    move/from16 v3, v18

    .restart local v3    # "exState":I
    :goto_34
    goto :goto_35

    .line 2520
    .end local v3    # "exState":I
    :cond_64
    instance-of v5, v1, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    if-eqz v5, :cond_65

    .line 2522
    const/4 v3, 0x1

    .line 2523
    .restart local v3    # "exState":I
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    goto :goto_35

    .line 2525
    .end local v3    # "exState":I
    :cond_65
    nop

    .line 2526
    invoke-virtual {v13, v3}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_66

    const/4 v3, 0x2

    goto :goto_35

    :cond_66
    move/from16 v3, v25

    .line 2531
    .restart local v3    # "exState":I
    :goto_35
    if-eqz v42, :cond_67

    .line 2533
    const/16 v5, 0x64

    :try_start_7d
    invoke-static {v13, v9, v5}, Lorg/mozilla/javascript/Interpreter;->addInstructionCount(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;I)V
    :try_end_7d
    .catch Ljava/lang/RuntimeException; {:try_start_7d .. :try_end_7d} :catch_1
    .catch Ljava/lang/Error; {:try_start_7d .. :try_end_7d} :catch_0

    goto :goto_36

    .line 2537
    :catch_0
    move-exception v0

    move-object v5, v0

    .line 2540
    .local v5, "ex":Ljava/lang/Error;
    move-object v1, v5

    .line 2541
    const/4 v2, 0x0

    .line 2542
    const/4 v3, 0x0

    goto :goto_37

    .line 2534
    .end local v5    # "ex":Ljava/lang/Error;
    :catch_1
    move-exception v0

    move-object v5, v0

    .line 2535
    .local v5, "ex":Ljava/lang/RuntimeException;
    move-object v1, v5

    .line 2536
    const/4 v3, 0x1

    .line 2543
    .end local v5    # "ex":Ljava/lang/RuntimeException;
    :goto_36
    nop

    .line 2545
    :cond_67
    :goto_37
    iget-object v5, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    if-eqz v5, :cond_68

    instance-of v5, v1, Ljava/lang/RuntimeException;

    if-eqz v5, :cond_68

    .line 2547
    move-object v5, v1

    check-cast v5, Ljava/lang/RuntimeException;

    .line 2549
    .local v5, "rex":Ljava/lang/RuntimeException;
    move-object/from16 v17, v1

    .end local v1    # "throwable":Ljava/lang/Object;
    .local v17, "throwable":Ljava/lang/Object;
    :try_start_7e
    iget-object v1, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->debuggerFrame:Lorg/mozilla/javascript/debug/DebugFrame;

    invoke-interface {v1, v13, v5}, Lorg/mozilla/javascript/debug/DebugFrame;->onExceptionThrown(Lorg/mozilla/javascript/Context;Ljava/lang/Throwable;)V
    :try_end_7e
    .catchall {:try_start_7e .. :try_end_7e} :catchall_56

    .line 2556
    goto :goto_38

    .line 2550
    :catchall_56
    move-exception v0

    move-object v1, v0

    .line 2553
    .local v1, "ex":Ljava/lang/Throwable;
    move-object/from16 v17, v1

    .line 2554
    const/4 v2, 0x0

    .line 2555
    const/4 v3, 0x0

    goto :goto_39

    .line 2545
    .end local v5    # "rex":Ljava/lang/RuntimeException;
    .end local v17    # "throwable":Ljava/lang/Object;
    .local v1, "throwable":Ljava/lang/Object;
    :cond_68
    move-object/from16 v17, v1

    .line 2560
    .end local v1    # "throwable":Ljava/lang/Object;
    .restart local v17    # "throwable":Ljava/lang/Object;
    :goto_38
    move-object/from16 v1, v17

    .end local v17    # "throwable":Ljava/lang/Object;
    .restart local v1    # "throwable":Ljava/lang/Object;
    :cond_69
    :goto_39
    if-eqz v3, :cond_6b

    .line 2561
    const/4 v5, 0x2

    if-eq v3, v5, :cond_6a

    move/from16 v17, v25

    goto :goto_3a

    :cond_6a
    move/from16 v17, v18

    :goto_3a
    move/from16 p1, v17

    .line 2562
    .local p1, "onlyFinally":Z
    move/from16 v5, p1

    .end local p1    # "onlyFinally":Z
    .local v5, "onlyFinally":Z
    invoke-static {v9, v5}, Lorg/mozilla/javascript/Interpreter;->getExceptionHandler(Lorg/mozilla/javascript/Interpreter$CallFrame;Z)I

    move-result v4

    .line 2563
    if-ltz v4, :cond_6b

    .line 2567
    move-object/from16 v21, v6

    move-object v2, v11

    move-wide/from16 v22, v14

    move/from16 v10, v25

    move-object/from16 v3, v35

    move-object/from16 v12, v37

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_3

    .line 2573
    .end local v5    # "onlyFinally":Z
    :cond_6b
    invoke-static {v13, v9, v1}, Lorg/mozilla/javascript/Interpreter;->exitFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)V

    .line 2575
    iget-object v9, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 2576
    if-nez v9, :cond_73

    .line 2577
    nop

    .line 2588
    if-eqz v2, :cond_6e

    .line 2589
    iget-object v5, v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v5, :cond_6c

    .line 2591
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 2593
    :cond_6c
    iget-object v5, v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v5, :cond_6d

    .line 2595
    const/4 v4, -0x1

    .line 2596
    move-object/from16 v21, v6

    move-object v2, v11

    move-wide/from16 v22, v14

    move/from16 v10, v25

    move-object/from16 v3, v35

    move-object/from16 v12, v37

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_3

    .line 2599
    :cond_6d
    iget-object v5, v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 2600
    .end local v6    # "interpreterResult":Ljava/lang/Object;
    .local v5, "interpreterResult":Ljava/lang/Object;
    iget-wide v14, v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    .line 2601
    const/16 v24, 0x0

    move-object v1, v5

    move-wide v2, v14

    move-object/from16 v5, v24

    .end local v1    # "throwable":Ljava/lang/Object;
    .restart local v24    # "throwable":Ljava/lang/Object;
    goto :goto_3b

    .line 2588
    .end local v5    # "interpreterResult":Ljava/lang/Object;
    .end local v24    # "throwable":Ljava/lang/Object;
    .restart local v1    # "throwable":Ljava/lang/Object;
    .restart local v6    # "interpreterResult":Ljava/lang/Object;
    :cond_6e
    move-object v5, v1

    move-object v1, v6

    move-wide v2, v14

    .line 2608
    .end local v3    # "exState":I
    .end local v6    # "interpreterResult":Ljava/lang/Object;
    .end local v10    # "EX_CATCH_STATE":I
    .end local v12    # "EX_FINALLY_STATE":I
    .end local v14    # "interpreterResultDbl":D
    .end local v16    # "EX_NO_JS_STATE":I
    .local v1, "interpreterResult":Ljava/lang/Object;
    .local v2, "interpreterResultDbl":D
    .local v5, "throwable":Ljava/lang/Object;
    :goto_3b
    iget-object v6, v13, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    if-eqz v6, :cond_6f

    iget-object v6, v13, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    .line 2609
    invoke-virtual {v6}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v6

    if-eqz v6, :cond_6f

    .line 2610
    iget-object v6, v13, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ObjArray;->pop()Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v13, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    goto :goto_3c

    .line 2613
    :cond_6f
    const/4 v6, 0x0

    iput-object v6, v13, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    .line 2615
    iput-object v6, v13, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    .line 2618
    :goto_3c
    if-eqz v5, :cond_71

    .line 2619
    instance-of v6, v5, Ljava/lang/RuntimeException;

    if-eqz v6, :cond_70

    .line 2620
    move-object v6, v5

    check-cast v6, Ljava/lang/RuntimeException;

    throw v6

    .line 2623
    :cond_70
    move-object v6, v5

    check-cast v6, Ljava/lang/Error;

    throw v6

    .line 2626
    :cond_71
    if-eq v1, v7, :cond_72

    move-object v6, v1

    goto :goto_3d

    .line 2628
    :cond_72
    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    .line 2626
    :goto_3d
    return-object v6

    .line 2579
    .end local v5    # "throwable":Ljava/lang/Object;
    .local v1, "throwable":Ljava/lang/Object;
    .local v2, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .restart local v3    # "exState":I
    .restart local v6    # "interpreterResult":Ljava/lang/Object;
    .restart local v10    # "EX_CATCH_STATE":I
    .restart local v12    # "EX_FINALLY_STATE":I
    .restart local v14    # "interpreterResultDbl":D
    .restart local v16    # "EX_NO_JS_STATE":I
    :cond_73
    const/16 v24, 0x0

    if-eqz v2, :cond_69

    iget-object v5, v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-ne v5, v9, :cond_69

    .line 2582
    const/4 v4, -0x1

    .line 2583
    move-object/from16 v21, v6

    move-object v2, v11

    move-wide/from16 v22, v14

    move/from16 v10, v25

    move-object/from16 v3, v35

    move-object/from16 v12, v37

    move-object v14, v13

    move-object v13, v7

    move-object v7, v9

    move/from16 v9, v42

    goto/16 :goto_3

    .line 2478
    .end local v6    # "interpreterResult":Ljava/lang/Object;
    .end local v10    # "EX_CATCH_STATE":I
    .end local v11    # "stringReg":Ljava/lang/String;
    .end local v12    # "EX_FINALLY_STATE":I
    .end local v14    # "interpreterResultDbl":D
    .end local v16    # "EX_NO_JS_STATE":I
    .end local v35    # "bigIntReg":Ljava/math/BigInteger;
    .local v2, "stringReg":Ljava/lang/String;
    .local v3, "bigIntReg":Ljava/math/BigInteger;
    .local v5, "ex":Ljava/lang/Throwable;
    .restart local v21    # "interpreterResult":Ljava/lang/Object;
    .restart local v22    # "interpreterResultDbl":D
    :cond_74
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 2479
    new-instance v6, Ljava/lang/IllegalStateException;

    invoke-direct {v6}, Ljava/lang/IllegalStateException;-><init>()V

    throw v6

    nop

    :pswitch_data_0
    .packed-switch -0x4a
        :pswitch_84
        :pswitch_83
        :pswitch_82
        :pswitch_81
        :pswitch_80
        :pswitch_7f
        :pswitch_7e
        :pswitch_7d
        :pswitch_7c
        :pswitch_7b
        :pswitch_7a
        :pswitch_79
        :pswitch_78
        :pswitch_77
        :pswitch_0
        :pswitch_76
        :pswitch_75
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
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
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_0
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_33
        :pswitch_33
        :pswitch_32
        :pswitch_32
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_33
        :pswitch_33
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_3b
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_72
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_5a
        :pswitch_5a
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_72
        :pswitch_a
        :pswitch_7c
        :pswitch_34
        :pswitch_2e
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
        :pswitch_1
    .end packed-switch
.end method

.method private static processThrowable(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Interpreter$CallFrame;IZ)Lorg/mozilla/javascript/Interpreter$CallFrame;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "throwable"    # Ljava/lang/Object;
    .param p2, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p3, "indexReg"    # I
    .param p4, "instructionCounting"    # Z

    .line 3123
    if-ltz p3, :cond_2

    .line 3127
    iget-boolean v0, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-eqz v0, :cond_0

    .line 3129
    invoke-virtual {p2}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object p2

    .line 3132
    :cond_0
    iget-object v0, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 3134
    .local v0, "table":[I
    add-int/lit8 v1, p3, 0x2

    aget v1, v0, v1

    iput v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3135
    if-eqz p4, :cond_1

    .line 3136
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    iput v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcPrevBranch:I

    .line 3139
    :cond_1
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->emptyStackTop:I

    iput v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    .line 3140
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/lit8 v2, p3, 0x5

    aget v2, v0, v2

    add-int/2addr v1, v2

    .line 3141
    .local v1, "scopeLocal":I
    iget v2, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->localShift:I

    add-int/lit8 v3, p3, 0x4

    aget v3, v0, v3

    add-int/2addr v2, v3

    .line 3142
    .local v2, "exLocal":I
    iget-object v3, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v3, v3, v1

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    iput-object v3, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 3143
    iget-object v3, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aput-object p1, v3, v2

    .line 3145
    const/4 p1, 0x0

    .line 3146
    .end local v0    # "table":[I
    .end local v1    # "scopeLocal":I
    .end local v2    # "exLocal":I
    goto :goto_2

    .line 3148
    :cond_2
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    .line 3151
    .local v0, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    const/4 p1, 0x0

    .line 3153
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eq v1, p2, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3158
    :cond_3
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-nez v1, :cond_4

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3162
    :cond_4
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget v1, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 3163
    .local v1, "rewindCount":I
    iget-object v3, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_5

    .line 3164
    iget-object v3, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget v3, v3, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    sub-int/2addr v1, v3

    .line 3167
    :cond_5
    const/4 v3, 0x0

    .line 3168
    .local v3, "enterCount":I
    const/4 v4, 0x0

    .line 3170
    .local v4, "enterFrames":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v5, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3171
    .local v5, "x":Lorg/mozilla/javascript/Interpreter$CallFrame;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-eq v6, v1, :cond_9

    .line 3172
    iget-boolean v7, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v7, :cond_6

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3173
    :cond_6
    iget-boolean v7, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->useActivation:Z

    if-eqz v7, :cond_8

    .line 3174
    if-nez v4, :cond_7

    .line 3178
    sub-int v7, v1, v6

    new-array v4, v7, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3180
    :cond_7
    aput-object v5, v4, v3

    .line 3181
    add-int/lit8 v3, v3, 0x1

    .line 3183
    :cond_8
    iget-object v5, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 3171
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3186
    .end local v6    # "i":I
    :cond_9
    :goto_1
    if-eqz v3, :cond_a

    .line 3190
    add-int/lit8 v3, v3, -0x1

    .line 3191
    aget-object v5, v4, v3

    .line 3192
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-static {p0, v5, v6, v2}, Lorg/mozilla/javascript/Interpreter;->enterFrame(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;[Ljava/lang/Object;Z)V

    goto :goto_1

    .line 3199
    :cond_a
    iget-object v2, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Interpreter$CallFrame;->cloneFrozen()Lorg/mozilla/javascript/Interpreter$CallFrame;

    move-result-object p2

    .line 3200
    iget-object v2, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    iget-wide v6, v0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->resultDbl:D

    invoke-static {p2, v2, v6, v7}, Lorg/mozilla/javascript/Interpreter;->setCallResult(Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;D)V

    .line 3203
    .end local v0    # "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    .end local v1    # "rewindCount":I
    .end local v3    # "enterCount":I
    .end local v4    # "enterFrames":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v5    # "x":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_2
    iput-object p1, p2, Lorg/mozilla/javascript/Interpreter$CallFrame;->throwable:Ljava/lang/Object;

    .line 3204
    return-object p2
.end method

.method public static restartContinuation(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "c"    # Lorg/mozilla/javascript/NativeContinuation;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1112
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->hasTopCall(Lorg/mozilla/javascript/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1113
    const/4 v4, 0x0

    iget-boolean v6, p1, Lorg/mozilla/javascript/Context;->isTopLevelStrict:Z

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptRuntime;->doTopCall(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1117
    :cond_0
    array-length v0, p3

    if-nez v0, :cond_1

    .line 1118
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .local v0, "arg":Ljava/lang/Object;
    goto :goto_0

    .line 1120
    .end local v0    # "arg":Ljava/lang/Object;
    :cond_1
    const/4 v0, 0x0

    aget-object v0, p3, v0

    .line 1123
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeContinuation;->getImplementation()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1124
    .local v1, "capturedFrame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    if-nez v1, :cond_2

    .line 1126
    return-object v0

    .line 1129
    :cond_2
    new-instance v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lorg/mozilla/javascript/Interpreter$ContinuationJump;-><init>(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Interpreter$CallFrame;)V

    .line 1131
    .local v2, "cjump":Lorg/mozilla/javascript/Interpreter$ContinuationJump;
    iput-object v0, v2, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->result:Ljava/lang/Object;

    .line 1132
    invoke-static {p1, v3, v2}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method

.method public static resumeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "operation"    # I
    .param p3, "savedState"    # Ljava/lang/Object;
    .param p4, "value"    # Ljava/lang/Object;

    .line 1094
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1095
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    new-instance v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;

    invoke-direct {v1, p2, p4}, Lorg/mozilla/javascript/Interpreter$GeneratorState;-><init>(ILjava/lang/Object;)V

    .line 1096
    .local v1, "generatorState":Lorg/mozilla/javascript/Interpreter$GeneratorState;
    const/4 v2, 0x2

    if-ne p2, v2, :cond_1

    .line 1098
    :try_start_0
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 1099
    :catch_0
    move-exception v2

    .line 1101
    .local v2, "e":Ljava/lang/RuntimeException;
    if-ne v2, p4, :cond_0

    .line 1103
    .end local v2    # "e":Ljava/lang/RuntimeException;
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v2

    .line 1101
    .restart local v2    # "e":Ljava/lang/RuntimeException;
    :cond_0
    throw v2

    .line 1105
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :cond_1
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Interpreter;->interpretLoop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1106
    .local v2, "result":Ljava/lang/Object;
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    if-nez v3, :cond_2

    .line 1107
    return-object v2

    .line 1106
    :cond_2
    iget-object v3, v1, Lorg/mozilla/javascript/Interpreter$GeneratorState;->returnedException:Ljava/lang/RuntimeException;

    throw v3
.end method

.method private static setCallResult(Lorg/mozilla/javascript/Interpreter$CallFrame;Ljava/lang/Object;D)V
    .locals 2
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "callResult"    # Ljava/lang/Object;
    .param p2, "callResultDbl"    # D

    .line 3425
    iget v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v1, 0x26

    if-ne v0, v1, :cond_0

    .line 3426
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-object p1, v0, v1

    .line 3427
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-wide p2, v0, v1

    goto :goto_0

    .line 3428
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_1

    .line 3432
    instance-of v0, p1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_2

    .line 3433
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedStackTop:I

    aput-object p1, v0, v1

    goto :goto_0

    .line 3436
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 3438
    :cond_2
    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->savedCallOp:I

    .line 3439
    return-void
.end method

.method private static stack_boolean(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Z
    .locals 8
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3518
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3519
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 3520
    return v2

    .line 3521
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 3522
    return v3

    .line 3523
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    const-wide/16 v4, 0x0

    if-ne v0, v1, :cond_3

    .line 3524
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v6, v1, p1

    .line 3525
    .local v6, "d":D
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_2

    cmpl-double v1, v6, v4

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    return v2

    .line 3526
    .end local v6    # "d":D
    :cond_3
    if-eqz v0, :cond_8

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_4

    goto :goto_2

    .line 3528
    :cond_4
    instance-of v1, v0, Ljava/math/BigInteger;

    if-eqz v1, :cond_5

    .line 3529
    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v2

    return v1

    .line 3530
    :cond_5
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_7

    .line 3531
    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    .line 3532
    .restart local v6    # "d":D
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_6

    cmpl-double v1, v6, v4

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    move v2, v3

    :goto_1
    return v2

    .line 3534
    .end local v6    # "d":D
    :cond_7
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 3527
    :cond_8
    :goto_2
    return v3
.end method

.method private static stack_double(Lorg/mozilla/javascript/Interpreter$CallFrame;I)D
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3502
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3503
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v1, :cond_0

    .line 3504
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v1

    return-wide v1

    .line 3506
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p1

    return-wide v2
.end method

.method private static stack_int32(Lorg/mozilla/javascript/Interpreter$CallFrame;I)I
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3494
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3495
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 3496
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p1

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    return v1

    .line 3498
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method private static stack_numeric(Lorg/mozilla/javascript/Interpreter$CallFrame;I)Ljava/lang/Number;
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "i"    # I

    .line 3510
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 3511
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->DOUBLE_MARK:Lorg/mozilla/javascript/UniqueTag;

    if-eq v0, v1, :cond_0

    .line 3512
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumeric(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v1

    return-object v1

    .line 3514
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->sDbl:[D

    aget-wide v2, v1, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    return-object v1
.end method

.method private static thawGenerator(Lorg/mozilla/javascript/Interpreter$CallFrame;ILorg/mozilla/javascript/Interpreter$GeneratorState;I)Ljava/lang/Object;
    .locals 4
    .param p0, "frame"    # Lorg/mozilla/javascript/Interpreter$CallFrame;
    .param p1, "stackTop"    # I
    .param p2, "generatorState"    # Lorg/mozilla/javascript/Interpreter$GeneratorState;
    .param p3, "op"    # I

    .line 3237
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    .line 3238
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v0

    .line 3239
    .local v0, "sourceLine":I
    iget v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pc:I

    .line 3240
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 3243
    new-instance v1, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v2, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    return-object v1

    .line 3246
    :cond_0
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    if-ne v1, v2, :cond_1

    .line 3247
    iget-object v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    return-object v1

    .line 3249
    :cond_1
    iget v1, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->operation:I

    if-nez v1, :cond_4

    .line 3250
    const/16 v1, 0x49

    if-eq p3, v1, :cond_2

    const/16 v1, -0x42

    if-ne p3, v1, :cond_3

    .line 3251
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$CallFrame;->stack:[Ljava/lang/Object;

    iget-object v2, p2, Lorg/mozilla/javascript/Interpreter$GeneratorState;->value:Ljava/lang/Object;

    aput-object v2, v1, p1

    .line 3253
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 3249
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method


# virtual methods
.method public captureStackInfo(Lorg/mozilla/javascript/RhinoException;)V
    .locals 8
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;

    .line 867
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 868
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_8

    iget-object v1, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-nez v1, :cond_0

    goto :goto_5

    .line 876
    :cond_0
    iget-object v1, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    .line 877
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 880
    :cond_1
    iget-object v1, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v1

    .line 881
    .local v1, "previousCount":I
    iget-object v3, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ObjArray;->peek()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    if-ne v3, v4, :cond_2

    .line 886
    add-int/lit8 v1, v1, -0x1

    .line 888
    :cond_2
    add-int/lit8 v3, v1, 0x1

    new-array v3, v3, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 889
    .local v3, "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v4, v0, Lorg/mozilla/javascript/Context;->previousInterpreterInvocations:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ObjArray;->toArray([Ljava/lang/Object;)V

    goto :goto_1

    .line 878
    .end local v1    # "previousCount":I
    .end local v3    # "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_3
    :goto_0
    new-array v3, v2, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 891
    .restart local v3    # "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_1
    array-length v1, v3

    sub-int/2addr v1, v2

    iget-object v4, v0, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    check-cast v4, Lorg/mozilla/javascript/Interpreter$CallFrame;

    aput-object v4, v3, v1

    .line 893
    const/4 v1, 0x0

    .line 894
    .local v1, "interpreterFrameCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    array-length v5, v3

    if-eq v4, v5, :cond_4

    .line 895
    aget-object v5, v3, v4

    iget v5, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    add-int/2addr v5, v2

    add-int/2addr v1, v5

    .line 894
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 898
    .end local v4    # "i":I
    :cond_4
    new-array v2, v1, [I

    .line 901
    .local v2, "linePC":[I
    move v4, v1

    .line 902
    .local v4, "linePCIndex":I
    array-length v5, v3

    .local v5, "i":I
    :goto_3
    if-eqz v5, :cond_6

    .line 903
    add-int/lit8 v5, v5, -0x1

    .line 904
    aget-object v6, v3, v5

    .line 905
    .local v6, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_4
    if-eqz v6, :cond_5

    .line 906
    add-int/lit8 v4, v4, -0x1

    .line 907
    iget v7, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    aput v7, v2, v4

    .line 908
    iget-object v6, v6, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_4

    .line 910
    .end local v6    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_5
    goto :goto_3

    .line 911
    .end local v5    # "i":I
    :cond_6
    if-eqz v4, :cond_7

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 913
    :cond_7
    iput-object v3, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    .line 914
    iput-object v2, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 915
    return-void

    .line 870
    .end local v1    # "interpreterFrameCount":I
    .end local v2    # "linePC":[I
    .end local v3    # "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v4    # "linePCIndex":I
    :cond_8
    :goto_5
    const/4 v1, 0x0

    iput-object v1, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    .line 871
    iput-object v1, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 872
    return-void
.end method

.method public compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 2
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p3, "encodedSource"    # Ljava/lang/String;
    .param p4, "returnFunction"    # Z

    .line 422
    new-instance v0, Lorg/mozilla/javascript/CodeGenerator;

    invoke-direct {v0}, Lorg/mozilla/javascript/CodeGenerator;-><init>()V

    .line 423
    .local v0, "cgen":Lorg/mozilla/javascript/CodeGenerator;
    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/CodeGenerator;->compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Lorg/mozilla/javascript/InterpreterData;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    .line 424
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    return-object v1
.end method

.method public createFunctionObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "bytecode"    # Ljava/lang/Object;
    .param p4, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 443
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    if-eq p3, v0, :cond_0

    .line 444
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 446
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-static {p1, p2, v0, p4}, Lorg/mozilla/javascript/InterpretedFunction;->createFunction(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/InterpreterData;Ljava/lang/Object;)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v0

    return-object v0
.end method

.method public createScriptObject(Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Script;
    .locals 1
    .param p1, "bytecode"    # Ljava/lang/Object;
    .param p2, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 429
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    if-eq p1, v0, :cond_0

    .line 430
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 432
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-static {v0, p2}, Lorg/mozilla/javascript/InterpretedFunction;->createScript(Lorg/mozilla/javascript/InterpreterData;Ljava/lang/Object;)Lorg/mozilla/javascript/InterpretedFunction;

    move-result-object v0

    return-object v0
.end method

.method public getPatchedStack(Lorg/mozilla/javascript/RhinoException;Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .param p2, "nativeStackTrace"    # Ljava/lang/String;

    .line 931
    const-string v0, "org.mozilla.javascript.Interpreter.interpretLoop"

    .line 932
    .local v0, "tag":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit16 v2, v2, 0x3e8

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 933
    .local v1, "sb":Ljava/lang/StringBuilder;
    const-string v2, "line.separator"

    invoke-static {v2}, Lorg/mozilla/javascript/SecurityUtilities;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 935
    .local v2, "lineSeparator":Ljava/lang/String;
    iget-object v3, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    check-cast v3, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    check-cast v3, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 936
    .local v3, "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v4, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 937
    .local v4, "linePC":[I
    array-length v5, v3

    .line 938
    .local v5, "arrayIndex":I
    array-length v6, v4

    .line 939
    .local v6, "linePCIndex":I
    const/4 v7, 0x0

    .line 940
    .local v7, "offset":I
    :goto_0
    if-eqz v5, :cond_7

    .line 941
    add-int/lit8 v5, v5, -0x1

    .line 942
    invoke-virtual {p2, v0, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v8

    .line 943
    .local v8, "pos":I
    if-gez v8, :cond_0

    .line 944
    goto/16 :goto_4

    .line 948
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v8, v9

    .line 950
    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v9

    if-eq v8, v9, :cond_2

    .line 951
    invoke-virtual {p2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 952
    .local v9, "c":C
    const/16 v10, 0xa

    if-eq v9, v10, :cond_2

    const/16 v10, 0xd

    if-ne v9, v10, :cond_1

    .line 953
    goto :goto_2

    .line 950
    .end local v9    # "c":C
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 956
    :cond_2
    :goto_2
    invoke-virtual {v1, p2, v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 957
    move v7, v8

    .line 959
    aget-object v9, v3, v5

    .line 960
    .local v9, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :goto_3
    if-eqz v9, :cond_6

    .line 961
    if-nez v6, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 962
    :cond_3
    add-int/lit8 v6, v6, -0x1

    .line 963
    iget-object v10, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    .line 964
    .local v10, "idata":Lorg/mozilla/javascript/InterpreterData;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 965
    const-string v11, "\tat script"

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 966
    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    if-eqz v11, :cond_4

    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-eqz v11, :cond_4

    .line 967
    const/16 v11, 0x2e

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 968
    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 970
    :cond_4
    const/16 v11, 0x28

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 971
    iget-object v11, v10, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 972
    aget v11, v4, v6

    .line 973
    .local v11, "pc":I
    if-ltz v11, :cond_5

    .line 975
    const/16 v12, 0x3a

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 976
    iget-object v12, v10, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    invoke-static {v12, v11}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 978
    :cond_5
    const/16 v12, 0x29

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 979
    iget-object v9, v9, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 980
    .end local v10    # "idata":Lorg/mozilla/javascript/InterpreterData;
    .end local v11    # "pc":I
    goto :goto_3

    .line 981
    .end local v8    # "pos":I
    .end local v9    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    :cond_6
    goto :goto_0

    .line 982
    :cond_7
    :goto_4
    invoke-virtual {p2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 984
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8
.end method

.method public getScriptStack(Lorg/mozilla/javascript/RhinoException;)Ljava/util/List;
    .locals 11
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/RhinoException;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 989
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Interpreter;->getScriptStackElements(Lorg/mozilla/javascript/RhinoException;)[[Lorg/mozilla/javascript/ScriptStackElement;

    move-result-object v0

    .line 990
    .local v0, "stack":[[Lorg/mozilla/javascript/ScriptStackElement;
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 991
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "line.separator"

    invoke-static {v2}, Lorg/mozilla/javascript/SecurityUtilities;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 992
    .local v2, "lineSeparator":Ljava/lang/String;
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v0, v5

    .line 993
    .local v6, "group":[Lorg/mozilla/javascript/ScriptStackElement;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 994
    .local v7, "sb":Ljava/lang/StringBuilder;
    array-length v8, v6

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_0

    aget-object v10, v6, v9

    .line 995
    .local v10, "elem":Lorg/mozilla/javascript/ScriptStackElement;
    invoke-virtual {v10, v7}, Lorg/mozilla/javascript/ScriptStackElement;->renderJavaStyle(Ljava/lang/StringBuilder;)V

    .line 996
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 994
    .end local v10    # "elem":Lorg/mozilla/javascript/ScriptStackElement;
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 998
    :cond_0
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 992
    .end local v6    # "group":[Lorg/mozilla/javascript/ScriptStackElement;
    .end local v7    # "sb":Ljava/lang/StringBuilder;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1000
    :cond_1
    return-object v1
.end method

.method public getScriptStackElements(Lorg/mozilla/javascript/RhinoException;)[[Lorg/mozilla/javascript/ScriptStackElement;
    .locals 13
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;

    .line 1004
    iget-object v0, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1005
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[Lorg/mozilla/javascript/ScriptStackElement;

    return-object v0

    .line 1008
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1010
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<[Lorg/mozilla/javascript/ScriptStackElement;>;"
    iget-object v1, p1, Lorg/mozilla/javascript/RhinoException;->interpreterStackInfo:Ljava/lang/Object;

    check-cast v1, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    check-cast v1, [Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1011
    .local v1, "array":[Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v2, p1, Lorg/mozilla/javascript/RhinoException;->interpreterLineData:[I

    .line 1012
    .local v2, "linePC":[I
    array-length v3, v1

    .line 1013
    .local v3, "arrayIndex":I
    array-length v4, v2

    .line 1014
    .local v4, "linePCIndex":I
    :goto_0
    if-eqz v3, :cond_5

    .line 1015
    add-int/lit8 v3, v3, -0x1

    .line 1016
    aget-object v5, v1, v3

    .line 1017
    .local v5, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1018
    .local v6, "group":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ScriptStackElement;>;"
    :goto_1
    if-eqz v5, :cond_4

    .line 1019
    if-nez v4, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1020
    :cond_1
    add-int/lit8 v4, v4, -0x1

    .line 1021
    iget-object v7, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    .line 1022
    .local v7, "idata":Lorg/mozilla/javascript/InterpreterData;
    iget-object v8, v7, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    .line 1023
    .local v8, "fileName":Ljava/lang/String;
    const/4 v9, 0x0

    .line 1024
    .local v9, "functionName":Ljava/lang/String;
    const/4 v10, -0x1

    .line 1025
    .local v10, "lineNumber":I
    aget v11, v2, v4

    .line 1026
    .local v11, "pc":I
    if-ltz v11, :cond_2

    .line 1027
    iget-object v12, v7, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    invoke-static {v12, v11}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v10

    .line 1029
    :cond_2
    iget-object v12, v7, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    if-eqz v12, :cond_3

    iget-object v12, v7, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_3

    .line 1030
    iget-object v9, v7, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    .line 1032
    :cond_3
    iget-object v5, v5, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 1033
    new-instance v12, Lorg/mozilla/javascript/ScriptStackElement;

    invoke-direct {v12, v8, v9, v10}, Lorg/mozilla/javascript/ScriptStackElement;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1034
    .end local v7    # "idata":Lorg/mozilla/javascript/InterpreterData;
    .end local v8    # "fileName":Ljava/lang/String;
    .end local v9    # "functionName":Ljava/lang/String;
    .end local v10    # "lineNumber":I
    .end local v11    # "pc":I
    goto :goto_1

    .line 1035
    :cond_4
    const/4 v7, 0x0

    new-array v7, v7, [Lorg/mozilla/javascript/ScriptStackElement;

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1036
    .end local v5    # "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v6    # "group":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ScriptStackElement;>;"
    goto :goto_0

    .line 1037
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [[Lorg/mozilla/javascript/ScriptStackElement;

    invoke-interface {v0, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Lorg/mozilla/javascript/ScriptStackElement;

    return-object v5
.end method

.method public getSourcePositionFromStack(Lorg/mozilla/javascript/Context;[I)Ljava/lang/String;
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "linep"    # [I

    .line 919
    iget-object v0, p1, Lorg/mozilla/javascript/Context;->lastInterpreterFrame:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 920
    .local v0, "frame":Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget-object v1, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->idata:Lorg/mozilla/javascript/InterpreterData;

    .line 921
    .local v1, "idata":Lorg/mozilla/javascript/InterpreterData;
    iget v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    const/4 v3, 0x0

    if-ltz v2, :cond_0

    .line 922
    iget-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v4, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->pcSourceLineStart:I

    invoke-static {v2, v4}, Lorg/mozilla/javascript/Interpreter;->getIndex([BI)I

    move-result v2

    aput v2, p2, v3

    goto :goto_0

    .line 924
    :cond_0
    aput v3, p2, v3

    .line 926
    :goto_0
    iget-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsSourceFile:Ljava/lang/String;

    return-object v2
.end method

.method public setEvalScriptFlag(Lorg/mozilla/javascript/Script;)V
    .locals 2
    .param p1, "script"    # Lorg/mozilla/javascript/Script;

    .line 437
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/InterpretedFunction;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpretedFunction;->idata:Lorg/mozilla/javascript/InterpreterData;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/javascript/InterpreterData;->evalScriptFlag:Z

    .line 438
    return-void
.end method
