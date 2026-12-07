.class public final Lorg/mozilla/javascript/NativeJSON;
.super Lorg/mozilla/javascript/ScriptableObject;
.source "NativeJSON.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/NativeJSON$StringifyState;
    }
.end annotation


# static fields
.field private static final JSON_TAG:Ljava/lang/String; = "JSON"

.field private static final MAX_STRINGIFY_GAP_LENGTH:I = 0xa

.field private static final serialVersionUID:J = -0x3f635fb98b5ee348L


# direct methods
.method public static synthetic $r8$lambda$_C1Ta0iwOL0kspBVatu37mcm_ec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativeJSON;->parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_c8a4Vab1mW2B0FUt9IQep6h_QA(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativeJSON;->stringify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lorg/mozilla/javascript/ScriptableObject;-><init>()V

    return-void
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 8
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 34
    new-instance v0, Lorg/mozilla/javascript/NativeJSON;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeJSON;-><init>()V

    .line 35
    .local v0, "json":Lorg/mozilla/javascript/NativeJSON;
    invoke-static {p0}, Lorg/mozilla/javascript/NativeJSON;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/NativeJSON;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 36
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/NativeJSON;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 38
    new-instance v5, Lorg/mozilla/javascript/NativeJSON$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/mozilla/javascript/NativeJSON$$ExternalSyntheticLambda0;-><init>()V

    const/4 v6, 0x2

    const/4 v7, 0x3

    const-string v3, "parse"

    const/4 v4, 0x2

    move-object v1, v0

    move-object v2, p0

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/javascript/NativeJSON;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 39
    new-instance v5, Lorg/mozilla/javascript/NativeJSON$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lorg/mozilla/javascript/NativeJSON$$ExternalSyntheticLambda1;-><init>()V

    const-string v3, "stringify"

    const/4 v4, 0x3

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/javascript/NativeJSON;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 42
    const/4 v1, 0x7

    const-string v2, "toSource"

    const-string v3, "JSON"

    invoke-virtual {v0, v2, v3, v1}, Lorg/mozilla/javascript/NativeJSON;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 44
    sget-object v1, Lorg/mozilla/javascript/SymbolKey;->TO_STRING_TAG:Lorg/mozilla/javascript/SymbolKey;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v3, v2}, Lorg/mozilla/javascript/NativeJSON;->defineProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 46
    const/4 v1, 0x2

    invoke-static {p0, v3, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 47
    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeJSON;->sealObject()V

    .line 50
    :cond_0
    return-void
.end method

.method private static isObjectArrayLike(Ljava/lang/Object;)Z
    .locals 4
    .param p0, "o"    # Ljava/lang/Object;

    .line 577
    instance-of v0, p0, Lorg/mozilla/javascript/NativeArray;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 578
    return v1

    .line 580
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/NativeJavaObject;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 581
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/NativeJavaObject;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeJavaObject;->unwrap()Ljava/lang/Object;

    move-result-object v0

    .line 582
    .local v0, "unwrapped":Ljava/lang/Object;
    instance-of v3, v0, Ljava/util/Collection;

    if-nez v3, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->isArray()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :cond_2
    :goto_0
    return v1

    .line 584
    .end local v0    # "unwrapped":Ljava/lang/Object;
    :cond_3
    return v2
.end method

.method private static ja(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/String;
    .locals 12
    .param p0, "value"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "state"    # Lorg/mozilla/javascript/NativeJSON$StringifyState;

    .line 452
    move-object v0, p0

    .local v0, "trackValue":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 453
    .local v1, "unwrapped":Ljava/lang/Object;
    instance-of v2, p0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v2, :cond_0

    .line 454
    move-object v2, p0

    check-cast v2, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v2}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v2

    move-object v1, v2

    move-object v0, v2

    .line 456
    :cond_0
    iget-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->stack:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->search(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_b

    .line 459
    iget-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->stack:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    iget-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    .line 462
    .local v2, "stepback":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->gap:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    .line 463
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 465
    .local v3, "partial":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    if-eqz v1, :cond_5

    .line 466
    const/4 v4, 0x0

    .line 467
    .local v4, "elements":[Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 468
    invoke-static {v1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v5

    .line 469
    .local v5, "length":I
    new-array v4, v5, [Ljava/lang/Object;

    .line 470
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v5, :cond_1

    .line 471
    invoke-static {v1, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v7

    iget-object v8, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v9, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v7, v8, v9}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v7

    aput-object v7, v4, v6

    .line 470
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .end local v5    # "length":I
    .end local v6    # "i":I
    :cond_1
    goto :goto_2

    .line 473
    :cond_2
    instance-of v5, v1, Ljava/util/Collection;

    if-eqz v5, :cond_3

    .line 474
    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    .line 475
    .local v5, "collection":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v6

    new-array v4, v6, [Ljava/lang/Object;

    .line 476
    const/4 v6, 0x0

    .line 477
    .restart local v6    # "i":I
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 478
    .local v8, "o":Ljava/lang/Object;
    add-int/lit8 v9, v6, 0x1

    .end local v6    # "i":I
    .local v9, "i":I
    iget-object v10, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v11, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v8, v10, v11}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v10

    aput-object v10, v4, v6

    .line 479
    .end local v8    # "o":Ljava/lang/Object;
    move v6, v9

    goto :goto_1

    .line 473
    .end local v5    # "collection":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    .end local v9    # "i":I
    :cond_3
    :goto_2
    nop

    .line 481
    :cond_4
    if-eqz v4, :cond_5

    .line 482
    iget-object v5, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    iget-object v6, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {v5, v6, v4}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 486
    .end local v4    # "elements":[Ljava/lang/Object;
    :cond_5
    move-object v4, p0

    check-cast v4, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v4}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v4

    .line 488
    .local v4, "len":J
    const-wide/16 v6, 0x0

    .local v6, "index":J
    :goto_3
    cmp-long v8, v6, v4

    if-gez v8, :cond_8

    .line 490
    const-wide/32 v8, 0x7fffffff

    cmp-long v8, v6, v8

    if-lez v8, :cond_6

    .line 491
    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, p0, p1}, Lorg/mozilla/javascript/NativeJSON;->str(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;

    move-result-object v8

    .local v8, "strP":Ljava/lang/Object;
    goto :goto_4

    .line 493
    .end local v8    # "strP":Ljava/lang/Object;
    :cond_6
    long-to-int v8, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v8, p0, p1}, Lorg/mozilla/javascript/NativeJSON;->str(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;

    move-result-object v8

    .line 495
    .restart local v8    # "strP":Ljava/lang/Object;
    :goto_4
    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v8, v9, :cond_7

    .line 496
    const-string v9, "null"

    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 498
    :cond_7
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 488
    .end local v8    # "strP":Ljava/lang/Object;
    :goto_5
    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    goto :goto_3

    .line 504
    .end local v6    # "index":J
    :cond_8
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 505
    const-string v6, "[]"

    .local v6, "finalValue":Ljava/lang/String;
    goto :goto_6

    .line 507
    .end local v6    # "finalValue":Ljava/lang/String;
    :cond_9
    iget-object v6, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->gap:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x5d

    if-nez v6, :cond_a

    .line 508
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v8, 0x5b

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ","

    invoke-static {v3, v8}, Lorg/mozilla/javascript/NativeJSON;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .restart local v6    # "finalValue":Ljava/lang/String;
    goto :goto_6

    .line 510
    .end local v6    # "finalValue":Ljava/lang/String;
    :cond_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ",\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 511
    .local v6, "separator":Ljava/lang/String;
    invoke-static {v3, v6}, Lorg/mozilla/javascript/NativeJSON;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 512
    .local v8, "properties":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0xa

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v6, v7

    .line 516
    .end local v8    # "properties":Ljava/lang/String;
    .local v6, "finalValue":Ljava/lang/String;
    :goto_6
    iget-object v7, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 517
    iput-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    .line 518
    return-object v6

    .line 457
    .end local v2    # "stepback":Ljava/lang/String;
    .end local v3    # "partial":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .end local v4    # "len":J
    .end local v6    # "finalValue":Ljava/lang/String;
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "msg.cyclic.value"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2
.end method

.method private static javaToJSON(Ljava/lang/Object;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;
    .locals 3
    .param p0, "value"    # Ljava/lang/Object;
    .param p1, "state"    # Lorg/mozilla/javascript/NativeJSON$StringifyState;

    .line 566
    iget-object v0, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getJavaToJSONConverter()Ljava/util/function/UnaryOperator;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/function/UnaryOperator;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 567
    iget-object v0, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v1, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object p0

    .line 569
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 570
    .local v0, "wrapper":Lorg/mozilla/javascript/ScriptableObject;
    iget-object v1, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 571
    iget-object v1, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptableObject;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 572
    const/4 v1, 0x0

    const-string v2, ""

    invoke-virtual {v0, v2, p0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 573
    invoke-static {v2, v0, p1}, Lorg/mozilla/javascript/NativeJSON;->str(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method private static jo(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/String;
    .locals 12
    .param p0, "value"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "state"    # Lorg/mozilla/javascript/NativeJSON$StringifyState;

    .line 370
    move-object v0, p0

    .local v0, "trackValue":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 371
    .local v1, "unwrapped":Ljava/lang/Object;
    instance-of v2, p0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v2, :cond_0

    .line 372
    move-object v2, p0

    check-cast v2, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v2}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v2

    move-object v1, v2

    move-object v0, v2

    .line 375
    :cond_0
    iget-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->stack:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->search(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_b

    .line 378
    iget-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->stack:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    instance-of v2, v1, Ljava/util/Map;

    if-eqz v2, :cond_4

    .line 381
    move-object v2, v1

    check-cast v2, Ljava/util/Map;

    .line 382
    .local v2, "map":Ljava/util/Map;, "Ljava/util/Map<**>;"
    iget-object v3, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    iget-object v4, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 383
    .local v3, "nObj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 384
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<**>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Lorg/mozilla/javascript/Symbol;

    if-eqz v6, :cond_1

    goto :goto_0

    .line 385
    :cond_1
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    iget-object v7, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    iget-object v8, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v6, v7, v8}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v6

    .line 388
    .local v6, "wrappedValue":Ljava/lang/Object;
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_2

    .line 391
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 392
    .local v7, "key":Ljava/lang/String;
    const/4 v8, 0x5

    .local v8, "attributes":I
    goto :goto_1

    .line 396
    .end local v7    # "key":Ljava/lang/String;
    .end local v8    # "attributes":I
    :cond_2
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 397
    .restart local v7    # "key":Ljava/lang/String;
    const/4 v8, 0x0

    .line 400
    .restart local v8    # "attributes":I
    :goto_1
    :try_start_0
    invoke-static {v3, v7, v6, v8}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V
    :try_end_0
    .catch Lorg/mozilla/javascript/EcmaError; {:try_start_0 .. :try_end_0} :catch_0

    .line 404
    goto :goto_2

    .line 401
    :catch_0
    move-exception v9

    .line 405
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<**>;"
    .end local v6    # "wrappedValue":Ljava/lang/Object;
    .end local v7    # "key":Ljava/lang/String;
    .end local v8    # "attributes":I
    :goto_2
    goto :goto_0

    .line 406
    :cond_3
    move-object p0, v3

    .line 409
    .end local v2    # "map":Ljava/util/Map;, "Ljava/util/Map<**>;"
    .end local v3    # "nObj":Lorg/mozilla/javascript/Scriptable;
    :cond_4
    iget-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    .line 410
    .local v2, "stepback":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->gap:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    .line 411
    const/4 v3, 0x0

    .line 412
    .local v3, "k":[Ljava/lang/Object;
    iget-object v4, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->propertyList:[Ljava/lang/Object;

    if-eqz v4, :cond_5

    .line 413
    iget-object v3, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->propertyList:[Ljava/lang/Object;

    goto :goto_3

    .line 415
    :cond_5
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v3

    .line 418
    :goto_3
    new-instance v4, Ljava/util/LinkedList;

    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    .line 420
    .local v4, "partial":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    array-length v5, v3

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v5, :cond_8

    aget-object v7, v3, v6

    .line 421
    .local v7, "p":Ljava/lang/Object;
    invoke-static {v7, p0, p1}, Lorg/mozilla/javascript/NativeJSON;->str(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;

    move-result-object v8

    .line 422
    .local v8, "strP":Ljava/lang/Object;
    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v8, v9, :cond_7

    .line 423
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/mozilla/javascript/NativeJSON;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 424
    .local v9, "member":Ljava/lang/String;
    iget-object v10, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->gap:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_6

    .line 425
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 427
    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 428
    invoke-interface {v4, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 420
    .end local v7    # "p":Ljava/lang/Object;
    .end local v8    # "strP":Ljava/lang/Object;
    .end local v9    # "member":Ljava/lang/String;
    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 434
    :cond_8
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 435
    const-string v5, "{}"

    .local v5, "finalValue":Ljava/lang/String;
    goto :goto_5

    .line 437
    .end local v5    # "finalValue":Ljava/lang/String;
    :cond_9
    iget-object v5, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->gap:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x7d

    if-nez v5, :cond_a

    .line 438
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v7, 0x7b

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ","

    invoke-static {v4, v7}, Lorg/mozilla/javascript/NativeJSON;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .restart local v5    # "finalValue":Ljava/lang/String;
    goto :goto_5

    .line 440
    .end local v5    # "finalValue":Ljava/lang/String;
    :cond_a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ",\n"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 441
    .local v5, "separator":Ljava/lang/String;
    invoke-static {v4, v5}, Lorg/mozilla/javascript/NativeJSON;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 442
    .local v7, "properties":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "{\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0xa

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .line 446
    .end local v7    # "properties":Ljava/lang/String;
    .local v5, "finalValue":Ljava/lang/String;
    :goto_5
    iget-object v6, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->stack:Ljava/util/Stack;

    invoke-virtual {v6}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 447
    iput-object v2, p1, Lorg/mozilla/javascript/NativeJSON$StringifyState;->indent:Ljava/lang/String;

    .line 448
    return-object v5

    .line 376
    .end local v2    # "stepback":Ljava/lang/String;
    .end local v3    # "k":[Ljava/lang/Object;
    .end local v4    # "partial":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .end local v5    # "finalValue":Ljava/lang/String;
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "msg.cyclic.value"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2
.end method

.method private static join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "delimiter"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 357
    .local p0, "objs":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    const-string v0, ""

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 360
    :cond_0
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 361
    .local v1, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Object;>;"
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    .line 362
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 363
    .local v0, "builder":Ljava/lang/StringBuilder;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 364
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 366
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 358
    .end local v0    # "builder":Ljava/lang/StringBuilder;
    .end local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Object;>;"
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "jtext"    # Ljava/lang/String;

    .line 89
    :try_start_0
    new-instance v0, Lorg/mozilla/javascript/json/JsonParser;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/json/JsonParser;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/json/JsonParser;->parseValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/json/JsonParser$ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 90
    :catch_0
    move-exception v0

    .line 91
    .local v0, "ex":Lorg/mozilla/javascript/json/JsonParser$ParseException;
    const-string v1, "SyntaxError"

    invoke-virtual {v0}, Lorg/mozilla/javascript/json/JsonParser$ParseException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method public static parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Callable;)Ljava/lang/Object;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "jtext"    # Ljava/lang/String;
    .param p3, "reviver"    # Lorg/mozilla/javascript/Callable;

    .line 96
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeJSON;->parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 97
    .local v0, "unfiltered":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 98
    .local v1, "root":Lorg/mozilla/javascript/Scriptable;
    const-string v2, ""

    invoke-interface {v1, v2, v1, v0}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 99
    invoke-static {p0, p1, p3, v1, v2}, Lorg/mozilla/javascript/NativeJSON;->walk(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method private static parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 60
    const/4 v0, 0x0

    invoke-static {p3, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    .line 61
    .local v0, "jtext":Ljava/lang/String;
    const/4 v1, 0x0

    .line 62
    .local v1, "reviver":Ljava/lang/Object;
    array-length v2, p3

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    .line 63
    aget-object v1, p3, v3

    .line 65
    :cond_0
    instance-of v2, v1, Lorg/mozilla/javascript/Callable;

    if-eqz v2, :cond_1

    .line 66
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Callable;

    invoke-static {p0, p1, v0, v2}, Lorg/mozilla/javascript/NativeJSON;->parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Callable;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 68
    :cond_1
    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/NativeJSON;->parse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "string"    # Ljava/lang/String;

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    .line 523
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 524
    .local v0, "product":Ljava/lang/StringBuilder;
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 525
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 526
    .local v2, "length":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v2, :cond_1

    .line 527
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 528
    .local v4, "c":C
    sparse-switch v4, :sswitch_data_0

    .line 551
    const/16 v5, 0x20

    if-ge v4, v5, :cond_0

    .line 552
    const-string v5, "\\u"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%04x"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 554
    .local v5, "hex":Ljava/lang/String;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    .end local v5    # "hex":Ljava/lang/String;
    goto :goto_1

    .line 533
    :sswitch_0
    const-string v5, "\\\\"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 534
    goto :goto_1

    .line 530
    :sswitch_1
    const-string v5, "\\\""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 531
    goto :goto_1

    .line 545
    :sswitch_2
    const-string v5, "\\r"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    goto :goto_1

    .line 539
    :sswitch_3
    const-string v5, "\\f"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    goto :goto_1

    .line 542
    :sswitch_4
    const-string v5, "\\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    goto :goto_1

    .line 548
    :sswitch_5
    const-string v5, "\\t"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    goto :goto_1

    .line 536
    :sswitch_6
    const-string v5, "\\b"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    goto :goto_1

    .line 556
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 526
    .end local v4    # "c":C
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 561
    .end local v3    # "i":I
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 562
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_6
        0x9 -> :sswitch_5
        0xa -> :sswitch_4
        0xc -> :sswitch_3
        0xd -> :sswitch_2
        0x22 -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method private static repeat(CI)Ljava/lang/String;
    .locals 2
    .param p0, "c"    # C
    .param p1, "count"    # I

    .line 154
    new-array v0, p1, [C

    .line 155
    .local v0, "chars":[C
    invoke-static {v0, p0}, Ljava/util/Arrays;->fill([CC)V

    .line 156
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    return-object v1
.end method

.method private static str(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;
    .locals 9
    .param p0, "key"    # Ljava/lang/Object;
    .param p1, "holder"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "state"    # Lorg/mozilla/javascript/NativeJSON$StringifyState;

    .line 251
    const/4 v0, 0x0

    .line 252
    .local v0, "value":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 254
    .local v1, "unwrappedJavaValue":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 255
    .local v2, "keyString":Ljava/lang/String;
    const/4 v3, 0x0

    .line 256
    .local v3, "keyInt":I
    instance-of v4, p0, Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 257
    move-object v2, p0

    check-cast v2, Ljava/lang/String;

    .line 258
    invoke-static {p1, v2}, Lorg/mozilla/javascript/NativeJSON;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 260
    :cond_0
    move-object v4, p0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 261
    invoke-static {p1, v3}, Lorg/mozilla/javascript/NativeJSON;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v0

    .line 264
    :goto_0
    instance-of v4, v0, Lorg/mozilla/javascript/Scriptable;

    const-string v5, "toJSON"

    if-eqz v4, :cond_3

    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/Scriptable;

    invoke-static {v4, v5}, Lorg/mozilla/javascript/NativeJSON;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 265
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/Scriptable;

    invoke-static {v4, v5}, Lorg/mozilla/javascript/NativeJSON;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 266
    .local v4, "toJSON":Ljava/lang/Object;
    instance-of v6, v4, Lorg/mozilla/javascript/Callable;

    if-eqz v6, :cond_2

    .line 267
    iget-object v6, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    move-object v7, v0

    check-cast v7, Lorg/mozilla/javascript/Scriptable;

    if-nez v2, :cond_1

    .line 273
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_1
    move-object v8, v2

    :goto_1
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 268
    invoke-static {v6, v7, v5, v8}, Lorg/mozilla/javascript/NativeJSON;->callMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 276
    .end local v4    # "toJSON":Ljava/lang/Object;
    :cond_2
    goto :goto_3

    :cond_3
    instance-of v4, v0, Ljava/math/BigInteger;

    if-eqz v4, :cond_2

    .line 277
    iget-object v4, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    iget-object v6, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    invoke-static {v4, v6, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 278
    .local v4, "bigInt":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v4, v5}, Lorg/mozilla/javascript/NativeJSON;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 279
    invoke-static {v4, v5}, Lorg/mozilla/javascript/NativeJSON;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 280
    .local v6, "toJSON":Ljava/lang/Object;
    instance-of v7, v6, Lorg/mozilla/javascript/Callable;

    if-eqz v7, :cond_5

    .line 281
    iget-object v7, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    if-nez v2, :cond_4

    .line 287
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_4
    move-object v8, v2

    :goto_2
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 282
    invoke-static {v7, v4, v5, v8}, Lorg/mozilla/javascript/NativeJSON;->callMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 293
    .end local v4    # "bigInt":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "toJSON":Ljava/lang/Object;
    :cond_5
    :goto_3
    iget-object v4, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->replacer:Lorg/mozilla/javascript/Callable;

    if-eqz v4, :cond_6

    .line 294
    iget-object v4, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->replacer:Lorg/mozilla/javascript/Callable;

    iget-object v5, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    iget-object v6, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->scope:Lorg/mozilla/javascript/Scriptable;

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v4, v5, v6, p1, v7}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 297
    :cond_6
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v4

    .line 299
    :cond_7
    instance-of v4, v0, Lorg/mozilla/javascript/NativeNumber;

    if-eqz v4, :cond_8

    .line 300
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_4

    .line 301
    :cond_8
    instance-of v4, v0, Lorg/mozilla/javascript/NativeString;

    if-eqz v4, :cond_9

    .line 302
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 303
    :cond_9
    instance-of v4, v0, Lorg/mozilla/javascript/NativeBoolean;

    if-eqz v4, :cond_a

    .line 304
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/NativeBoolean;

    sget-object v5, Lorg/mozilla/javascript/ScriptRuntime;->BooleanClass:Ljava/lang/Class;

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/NativeBoolean;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_4

    .line 305
    :cond_a
    iget-object v4, p2, Lorg/mozilla/javascript/NativeJSON$StringifyState;->cx:Lorg/mozilla/javascript/Context;

    invoke-virtual {v4}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    const/16 v5, 0xc8

    if-lt v4, v5, :cond_b

    instance-of v4, v0, Lorg/mozilla/javascript/NativeBigInt;

    if-eqz v4, :cond_b

    .line 307
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/NativeBigInt;

    sget-object v5, Lorg/mozilla/javascript/ScriptRuntime;->BigIntegerClass:Ljava/lang/Class;

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/NativeBigInt;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_4

    .line 308
    :cond_b
    instance-of v4, v0, Lorg/mozilla/javascript/NativeJavaObject;

    if-eqz v4, :cond_d

    .line 309
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/NativeJavaObject;

    invoke-virtual {v4}, Lorg/mozilla/javascript/NativeJavaObject;->unwrap()Ljava/lang/Object;

    move-result-object v1

    .line 310
    instance-of v4, v1, Ljava/util/Map;

    if-nez v4, :cond_c

    instance-of v4, v1, Ljava/util/Collection;

    if-nez v4, :cond_c

    .line 312
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v4

    if-nez v4, :cond_c

    .line 313
    move-object v0, v1

    goto :goto_4

    .line 316
    :cond_c
    const/4 v1, 0x0

    goto :goto_4

    .line 318
    :cond_d
    instance-of v4, v0, Lorg/mozilla/javascript/xml/XMLObject;

    if-eqz v4, :cond_e

    .line 319
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 322
    :cond_e
    :goto_4
    const-string v4, "null"

    if-nez v0, :cond_f

    return-object v4

    .line 323
    :cond_f
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    const-string v4, "true"

    return-object v4

    .line 324
    :cond_10
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    const-string v4, "false"

    return-object v4

    .line 326
    :cond_11
    instance-of v5, v0, Ljava/lang/CharSequence;

    if-eqz v5, :cond_12

    .line 327
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/NativeJSON;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 330
    :cond_12
    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_15

    .line 331
    instance-of v5, v0, Ljava/math/BigInteger;

    if-nez v5, :cond_14

    .line 334
    move-object v5, v0

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    .line 335
    .local v5, "d":D
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_13

    const-wide/high16 v7, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v7, v5, v7

    if-eqz v7, :cond_13

    const-wide/high16 v7, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double v7, v5, v7

    if-eqz v7, :cond_13

    .line 338
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 340
    :cond_13
    return-object v4

    .line 332
    .end local v5    # "d":D
    :cond_14
    const-string v4, "BigInt"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "msg.json.cant.serialize"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 343
    :cond_15
    if-eqz v1, :cond_16

    .line 344
    invoke-static {v0, p2}, Lorg/mozilla/javascript/NativeJSON;->javaToJSON(Ljava/lang/Object;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;

    move-result-object v4

    return-object v4

    .line 347
    :cond_16
    instance-of v4, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v4, :cond_18

    instance-of v4, v0, Lorg/mozilla/javascript/Callable;

    if-nez v4, :cond_18

    .line 348
    invoke-static {v0}, Lorg/mozilla/javascript/NativeJSON;->isObjectArrayLike(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 349
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/Scriptable;

    invoke-static {v4, p2}, Lorg/mozilla/javascript/NativeJSON;->ja(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 351
    :cond_17
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/Scriptable;

    invoke-static {v4, p2}, Lorg/mozilla/javascript/NativeJSON;->jo(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 353
    :cond_18
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v4
.end method

.method public static stringify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "replacer"    # Ljava/lang/Object;
    .param p4, "space"    # Ljava/lang/Object;

    .line 188
    move-object/from16 v0, p3

    move-object/from16 v1, p4

    const-string v8, ""

    .line 189
    .local v8, "indent":Ljava/lang/String;
    const-string v2, ""

    .line 191
    .local v2, "gap":Ljava/lang/String;
    const/4 v3, 0x0

    .line 192
    .local v3, "propertyList":[Ljava/lang/Object;
    const/4 v4, 0x0

    .line 194
    .local v4, "replacerFunction":Lorg/mozilla/javascript/Callable;
    instance-of v5, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v5, :cond_0

    .line 195
    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/Callable;

    move-object v9, v3

    move-object v10, v4

    goto/16 :goto_4

    .line 196
    :cond_0
    instance-of v5, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_7

    .line 197
    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 198
    .local v5, "propertySet":Ljava/util/LinkedHashSet;, "Ljava/util/LinkedHashSet<Ljava/lang/Object;>;"
    move-object v6, v0

    check-cast v6, Lorg/mozilla/javascript/NativeArray;

    .line 199
    .local v6, "replacerArray":Lorg/mozilla/javascript/NativeArray;
    invoke-virtual {v6}, Lorg/mozilla/javascript/NativeArray;->getIndexIds()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 200
    .local v9, "i":I
    invoke-virtual {v6, v9, v6}, Lorg/mozilla/javascript/NativeArray;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v10

    .line 201
    .local v10, "v":Ljava/lang/Object;
    instance-of v11, v10, Ljava/lang/String;

    if-eqz v11, :cond_1

    .line 202
    invoke-virtual {v5, v10}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 203
    :cond_1
    instance-of v11, v10, Ljava/lang/Number;

    if-nez v11, :cond_2

    instance-of v11, v10, Lorg/mozilla/javascript/NativeString;

    if-nez v11, :cond_2

    instance-of v11, v10, Lorg/mozilla/javascript/NativeNumber;

    if-eqz v11, :cond_3

    .line 208
    :cond_2
    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 210
    .end local v9    # "i":I
    .end local v10    # "v":Ljava/lang/Object;
    :cond_3
    :goto_1
    goto :goto_0

    .line 213
    :cond_4
    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->size()I

    move-result v7

    new-array v3, v7, [Ljava/lang/Object;

    .line 214
    const/4 v7, 0x0

    .line 215
    .local v7, "i":I
    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 216
    .local v10, "prop":Ljava/lang/Object;
    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v11

    .line 218
    .local v11, "idOrIndex":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    add-int/lit8 v12, v7, 0x1

    .end local v7    # "i":I
    .local v12, "i":I
    iget-object v13, v11, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v13, :cond_5

    iget v13, v11, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    .line 219
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_3

    :cond_5
    iget-object v13, v11, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    :goto_3
    aput-object v13, v3, v7

    .line 220
    .end local v10    # "prop":Ljava/lang/Object;
    .end local v11    # "idOrIndex":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    move v7, v12

    goto :goto_2

    .line 215
    .end local v12    # "i":I
    .restart local v7    # "i":I
    :cond_6
    move-object v9, v3

    move-object v10, v4

    goto :goto_4

    .line 196
    .end local v5    # "propertySet":Ljava/util/LinkedHashSet;, "Ljava/util/LinkedHashSet<Ljava/lang/Object;>;"
    .end local v6    # "replacerArray":Lorg/mozilla/javascript/NativeArray;
    .end local v7    # "i":I
    :cond_7
    move-object v9, v3

    move-object v10, v4

    .line 223
    .end local v3    # "propertyList":[Ljava/lang/Object;
    .end local v4    # "replacerFunction":Lorg/mozilla/javascript/Callable;
    .local v9, "propertyList":[Ljava/lang/Object;
    .local v10, "replacerFunction":Lorg/mozilla/javascript/Callable;
    :goto_4
    instance-of v3, v1, Lorg/mozilla/javascript/NativeNumber;

    if-eqz v3, :cond_8

    .line 224
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    move-object v11, v1

    .end local p4    # "space":Ljava/lang/Object;
    .local v1, "space":Ljava/lang/Object;
    goto :goto_5

    .line 225
    .end local v1    # "space":Ljava/lang/Object;
    .restart local p4    # "space":Ljava/lang/Object;
    :cond_8
    instance-of v3, v1, Lorg/mozilla/javascript/NativeString;

    if-eqz v3, :cond_9

    .line 226
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v11, v1

    .end local p4    # "space":Ljava/lang/Object;
    .restart local v1    # "space":Ljava/lang/Object;
    goto :goto_5

    .line 225
    .end local v1    # "space":Ljava/lang/Object;
    .restart local p4    # "space":Ljava/lang/Object;
    :cond_9
    move-object v11, v1

    .line 229
    .end local p4    # "space":Ljava/lang/Object;
    .local v11, "space":Ljava/lang/Object;
    :goto_5
    nop

    instance-of v1, v11, Ljava/lang/Number;

    const/4 v12, 0x0

    const-string v13, ""

    const/16 v3, 0xa

    if-eqz v1, :cond_b

    .line 230
    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    double-to-int v1, v4

    .line 231
    .local v1, "gapLength":I
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 232
    if-lez v1, :cond_a

    const/16 v3, 0x20

    invoke-static {v3, v1}, Lorg/mozilla/javascript/NativeJSON;->repeat(CI)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_a
    move-object v3, v13

    :goto_6
    move-object v2, v3

    .end local v1    # "gapLength":I
    goto :goto_7

    .line 233
    :cond_b
    instance-of v1, v11, Ljava/lang/String;

    if-eqz v1, :cond_d

    .line 234
    move-object v2, v11

    check-cast v2, Ljava/lang/String;

    .line 235
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v3, :cond_c

    .line 236
    invoke-virtual {v2, v12, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    move-object v14, v2

    goto :goto_8

    .line 235
    :cond_c
    move-object v14, v2

    goto :goto_8

    .line 233
    :cond_d
    :goto_7
    move-object v14, v2

    .line 240
    .end local v2    # "gap":Ljava/lang/String;
    .local v14, "gap":Ljava/lang/String;
    :goto_8
    new-instance v15, Lorg/mozilla/javascript/NativeJSON$StringifyState;

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v8

    move-object v5, v14

    move-object v6, v10

    move-object v7, v9

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/javascript/NativeJSON$StringifyState;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Callable;[Ljava/lang/Object;)V

    .line 243
    .local v1, "state":Lorg/mozilla/javascript/NativeJSON$StringifyState;
    new-instance v2, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v2}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 244
    .local v2, "wrapper":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 245
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/ScriptableObject;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 246
    move-object/from16 v4, p2

    invoke-virtual {v2, v13, v4, v12}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 247
    invoke-static {v13, v2, v1}, Lorg/mozilla/javascript/NativeJSON;->str(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeJSON$StringifyState;)Ljava/lang/Object;

    move-result-object v5

    return-object v5
.end method

.method private static stringify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 73
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .local v0, "value":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "replacer":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 75
    .local v2, "space":Ljava/lang/Object;
    array-length v3, p3

    if-lez v3, :cond_0

    .line 76
    const/4 v3, 0x0

    aget-object v0, p3, v3

    .line 77
    array-length v3, p3

    const/4 v4, 0x1

    if-le v3, v4, :cond_0

    .line 78
    aget-object v1, p3, v4

    .line 79
    array-length v3, p3

    const/4 v4, 0x2

    if-le v3, v4, :cond_0

    .line 80
    aget-object v2, p3, v4

    .line 84
    :cond_0
    invoke-static {p0, p1, v0, v1, v2}, Lorg/mozilla/javascript/NativeJSON;->stringify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method

.method private static walk(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "reviver"    # Lorg/mozilla/javascript/Callable;
    .param p3, "holder"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "name"    # Ljava/lang/Object;

    .line 105
    instance-of v0, p4, Ljava/lang/Number;

    if-eqz v0, :cond_0

    .line 106
    move-object v0, p4

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface {p3, v0, p3}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "property":Ljava/lang/Object;
    goto :goto_0

    .line 108
    .end local v0    # "property":Ljava/lang/Object;
    :cond_0
    move-object v0, p4

    check-cast v0, Ljava/lang/String;

    invoke-interface {p3, v0, p3}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 111
    .restart local v0    # "property":Ljava/lang/Object;
    :goto_0
    instance-of v1, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_9

    .line 112
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 113
    .local v1, "val":Lorg/mozilla/javascript/Scriptable;
    instance-of v2, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v2, :cond_5

    .line 114
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v2

    .line 115
    .local v2, "len":J
    const-wide/16 v4, 0x0

    .local v4, "i":J
    :goto_1
    cmp-long v6, v4, v2

    if-gez v6, :cond_4

    .line 117
    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-lez v6, :cond_2

    .line 118
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    .line 119
    .local v6, "id":Ljava/lang/String;
    invoke-static {p0, p1, p2, v1, v6}, Lorg/mozilla/javascript/NativeJSON;->walk(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 120
    .local v7, "newElement":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v7, v8, :cond_1

    .line 121
    invoke-interface {v1, v6}, Lorg/mozilla/javascript/Scriptable;->delete(Ljava/lang/String;)V

    goto :goto_2

    .line 123
    :cond_1
    invoke-interface {v1, v6, v1, v7}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 125
    .end local v6    # "id":Ljava/lang/String;
    .end local v7    # "newElement":Ljava/lang/Object;
    :goto_2
    goto :goto_3

    .line 126
    :cond_2
    long-to-int v6, v4

    .line 127
    .local v6, "idx":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p0, p1, p2, v1, v7}, Lorg/mozilla/javascript/NativeJSON;->walk(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 128
    .restart local v7    # "newElement":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v7, v8, :cond_3

    .line 129
    invoke-interface {v1, v6}, Lorg/mozilla/javascript/Scriptable;->delete(I)V

    goto :goto_3

    .line 131
    :cond_3
    invoke-interface {v1, v6, v1, v7}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 115
    .end local v6    # "idx":I
    .end local v7    # "newElement":Ljava/lang/Object;
    :goto_3
    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    goto :goto_1

    .line 135
    .end local v2    # "len":J
    .end local v4    # "i":J
    :cond_4
    goto :goto_6

    .line 136
    :cond_5
    invoke-interface {v1}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v2

    .line 137
    .local v2, "keys":[Ljava/lang/Object;
    array-length v3, v2

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_9

    aget-object v5, v2, v4

    .line 138
    .local v5, "p":Ljava/lang/Object;
    invoke-static {p0, p1, p2, v1, v5}, Lorg/mozilla/javascript/NativeJSON;->walk(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 139
    .local v6, "newElement":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v6, v7, :cond_7

    .line 140
    instance-of v7, v5, Ljava/lang/Number;

    if-eqz v7, :cond_6

    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-interface {v1, v7}, Lorg/mozilla/javascript/Scriptable;->delete(I)V

    goto :goto_5

    .line 141
    :cond_6
    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    invoke-interface {v1, v7}, Lorg/mozilla/javascript/Scriptable;->delete(Ljava/lang/String;)V

    goto :goto_5

    .line 143
    :cond_7
    instance-of v7, v5, Ljava/lang/Number;

    if-eqz v7, :cond_8

    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-interface {v1, v7, v1, v6}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_5

    .line 144
    :cond_8
    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    invoke-interface {v1, v7, v1, v6}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 137
    .end local v5    # "p":Ljava/lang/Object;
    .end local v6    # "newElement":Ljava/lang/Object;
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 150
    .end local v1    # "val":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "keys":[Ljava/lang/Object;
    :cond_9
    :goto_6
    filled-new-array {p4, v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p2, p0, p1, p3, v1}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 56
    const-string v0, "JSON"

    return-object v0
.end method
