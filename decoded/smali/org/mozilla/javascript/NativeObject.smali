.class public Lorg/mozilla/javascript/NativeObject;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeObject.java"

# interfaces
.implements Ljava/util/Map;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/NativeObject$ValueCollection;,
        Lorg/mozilla/javascript/NativeObject$KeySet;,
        Lorg/mozilla/javascript/NativeObject$EntrySet;
    }
.end annotation


# static fields
.field private static final ConstructorId_assign:I = -0x10

.field private static final ConstructorId_create:I = -0xa

.field private static final ConstructorId_defineProperties:I = -0x9

.field private static final ConstructorId_defineProperty:I = -0x6

.field private static final ConstructorId_entries:I = -0x13

.field private static final ConstructorId_freeze:I = -0xe

.field private static final ConstructorId_fromEntries:I = -0x14

.field private static final ConstructorId_getOwnPropertyDescriptor:I = -0x4

.field private static final ConstructorId_getOwnPropertyDescriptors:I = -0x5

.field private static final ConstructorId_getOwnPropertyNames:I = -0x3

.field private static final ConstructorId_getOwnPropertySymbols:I = -0xf

.field private static final ConstructorId_getPrototypeOf:I = -0x1

.field private static final ConstructorId_hasOwn:I = -0x16

.field private static final ConstructorId_is:I = -0x11

.field private static final ConstructorId_isExtensible:I = -0x7

.field private static final ConstructorId_isFrozen:I = -0xc

.field private static final ConstructorId_isSealed:I = -0xb

.field private static final ConstructorId_keys:I = -0x2

.field private static final ConstructorId_preventExtensions:I = -0x8

.field private static final ConstructorId_seal:I = -0xd

.field private static final ConstructorId_setPrototypeOf:I = -0x12

.field private static final ConstructorId_values:I = -0x15

.field private static final Id___defineGetter__:I = 0x9

.field private static final Id___defineSetter__:I = 0xa

.field private static final Id___lookupGetter__:I = 0xb

.field private static final Id___lookupSetter__:I = 0xc

.field private static final Id_constructor:I = 0x1

.field private static final Id_hasOwnProperty:I = 0x5

.field private static final Id_isPrototypeOf:I = 0x7

.field private static final Id_propertyIsEnumerable:I = 0x6

.field private static final Id_toLocaleString:I = 0x3

.field private static final Id_toSource:I = 0x8

.field private static final Id_toString:I = 0x2

.field private static final Id_valueOf:I = 0x4

.field private static final MAX_PROTOTYPE_ID:I = 0xc

.field private static final OBJECT_TAG:Ljava/lang/Object;

.field private static final serialVersionUID:J = -0x580f0dd5006845f4L


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-string v0, "Object"

    sput-object v0, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    return-void
.end method

.method private static getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Ljava/lang/Object;

    .line 724
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    .line 725
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 726
    .local v0, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 728
    .end local v0    # "s":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 31
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 32
    .local v0, "obj":Lorg/mozilla/javascript/NativeObject;
    const/16 v1, 0xc

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeObject;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 33
    return-void
.end method

.method private isEnumerable(ILjava/lang/Object;)Z
    .locals 4
    .param p1, "index"    # I
    .param p2, "obj"    # Ljava/lang/Object;

    .line 694
    instance-of v0, p2, Lorg/mozilla/javascript/ScriptableObject;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 695
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 696
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(I)I

    move-result v2

    .line 697
    .local v2, "attrs":I
    and-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 699
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "attrs":I
    :cond_1
    return v1
.end method

.method private isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "obj"    # Ljava/lang/Object;

    .line 704
    instance-of v0, p2, Lorg/mozilla/javascript/ScriptableObject;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 705
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 706
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Ljava/lang/String;)I

    move-result v2

    .line 707
    .local v2, "attrs":I
    and-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 709
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "attrs":I
    :cond_1
    return v1
.end method

.method private isEnumerable(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)Z
    .locals 4
    .param p1, "sym"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "obj"    # Ljava/lang/Object;

    .line 714
    instance-of v0, p2, Lorg/mozilla/javascript/ScriptableObject;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 715
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 716
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Lorg/mozilla/javascript/Symbol;)I

    move-result v2

    .line 717
    .local v2, "attrs":I
    and-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 719
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "attrs":I
    :cond_1
    return v1
.end method

.method static synthetic lambda$execIdCall$0(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    .line 437
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 438
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, v0, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 439
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/Symbol;

    if-eqz v0, :cond_1

    instance-of v0, p0, Lorg/mozilla/javascript/SymbolScriptable;

    if-eqz v0, :cond_1

    .line 441
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/SymbolScriptable;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/Symbol;

    invoke-interface {v0, v1, p0, p2}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 443
    :cond_1
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 445
    :goto_0
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 791
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 735
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 736
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0, p0}, Lorg/mozilla/javascript/NativeObject;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 737
    :cond_0
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 738
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, p0}, Lorg/mozilla/javascript/NativeObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 740
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "value"    # Ljava/lang/Object;

    .line 745
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeObject;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 746
    .local v1, "obj":Ljava/lang/Object;
    if-eq p1, v1, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 749
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 747
    .restart local v1    # "obj":Ljava/lang/Object;
    :cond_1
    :goto_1
    const/4 v0, 0x1

    return v0

    .line 750
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 776
    new-instance v0, Lorg/mozilla/javascript/NativeObject$EntrySet;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/NativeObject$EntrySet;-><init>(Lorg/mozilla/javascript/NativeObject;)V

    return-object v0
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 151
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    sget-object v0, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 152
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 154
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v7

    .line 155
    .local v7, "id":I
    const/4 v0, 0x0

    const-string v8, ".to.object"

    const-string v9, "undef"

    const-string v10, "msg."

    const/16 v11, 0xb4

    const-string v12, "null"

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/4 v13, 0x1

    packed-switch v7, :pswitch_data_0

    .line 689
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 313
    :pswitch_1
    array-length v0, v6

    if-lt v0, v13, :cond_8

    instance-of v0, v5, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_1

    goto :goto_3

    .line 316
    :cond_1
    move-object v0, v5

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 317
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    aget-object v8, v6, v15

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v8

    .line 318
    .local v8, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v9, v8, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-eqz v9, :cond_2

    move v9, v15

    goto :goto_0

    :cond_2
    iget v9, v8, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    .line 319
    .local v9, "index":I
    :goto_0
    const/16 v10, 0xc

    if-ne v7, v10, :cond_3

    move v15, v13

    :cond_3
    move v10, v15

    .line 322
    .local v10, "isSetter":Z
    :goto_1
    iget-object v11, v8, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-virtual {v0, v11, v9, v1, v10}, Lorg/mozilla/javascript/ScriptableObject;->getGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;

    move-result-object v11

    .line 323
    .local v11, "gs":Ljava/lang/Object;
    if-eqz v11, :cond_4

    .line 324
    goto :goto_2

    .line 328
    :cond_4
    invoke-virtual {v0}, Lorg/mozilla/javascript/ScriptableObject;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 329
    .local v12, "v":Lorg/mozilla/javascript/Scriptable;
    if-nez v12, :cond_5

    .line 330
    goto :goto_2

    .line 332
    :cond_5
    instance-of v13, v12, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v13, :cond_6

    .line 333
    move-object v0, v12

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 337
    .end local v12    # "v":Lorg/mozilla/javascript/Scriptable;
    goto :goto_1

    .line 338
    :cond_6
    :goto_2
    if-eqz v11, :cond_7

    .line 339
    return-object v11

    .line 342
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v8    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .end local v9    # "index":I
    .end local v10    # "isSetter":Z
    .end local v11    # "gs":Ljava/lang/Object;
    :cond_7
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 314
    :cond_8
    :goto_3
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 290
    :pswitch_2
    array-length v0, v6

    if-lt v0, v14, :cond_f

    aget-object v0, v6, v13

    instance-of v0, v0, Lorg/mozilla/javascript/Callable;

    if-nez v0, :cond_9

    goto :goto_7

    .line 294
    :cond_9
    instance-of v0, v5, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_b

    .line 295
    if-nez v5, :cond_a

    goto :goto_4

    .line 297
    :cond_a
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    :goto_4
    aget-object v0, v6, v15

    .line 298
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 295
    const-string v8, "msg.extend.scriptable"

    invoke-static {v8, v0}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 300
    :cond_b
    move-object v0, v5

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 301
    .restart local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    aget-object v8, v6, v15

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v8

    .line 302
    .restart local v8    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v9, v8, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-eqz v9, :cond_c

    move v9, v15

    goto :goto_5

    :cond_c
    iget v9, v8, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    .line 303
    .restart local v9    # "index":I
    :goto_5
    aget-object v10, v6, v13

    check-cast v10, Lorg/mozilla/javascript/Callable;

    .line 304
    .local v10, "getterOrSetter":Lorg/mozilla/javascript/Callable;
    const/16 v11, 0xa

    if-ne v7, v11, :cond_d

    goto :goto_6

    :cond_d
    move v13, v15

    :goto_6
    move v11, v13

    .line 305
    .local v11, "isSetter":Z
    iget-object v12, v8, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-virtual {v0, v12, v9, v10, v11}, Lorg/mozilla/javascript/ScriptableObject;->setGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Callable;Z)V

    .line 306
    instance-of v12, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v12, :cond_e

    move-object v12, v0

    check-cast v12, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v12, v15}, Lorg/mozilla/javascript/NativeArray;->setDenseOnly(Z)V

    .line 308
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v8    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .end local v9    # "index":I
    .end local v10    # "getterOrSetter":Lorg/mozilla/javascript/Callable;
    .end local v11    # "isSetter":Z
    :cond_e
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 291
    :cond_f
    :goto_7
    array-length v0, v6

    if-lt v0, v14, :cond_10

    aget-object v0, v6, v13

    goto :goto_8

    :cond_10
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 292
    .local v0, "badArg":Ljava/lang/Object;
    :goto_8
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v8

    throw v8

    .line 286
    .end local v0    # "badArg":Ljava/lang/Object;
    :pswitch_3
    invoke-static/range {p2 .. p5}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToSource(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 265
    :pswitch_4
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    if-lt v0, v11, :cond_13

    if-eqz v5, :cond_11

    .line 266
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 267
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v5, :cond_12

    move-object v9, v12

    :cond_12
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v8, v15, [Ljava/lang/Object;

    invoke-static {v0, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 271
    :cond_13
    const/4 v0, 0x0

    .line 272
    .local v0, "result":Z
    array-length v8, v6

    if-eqz v8, :cond_16

    aget-object v8, v6, v15

    instance-of v8, v8, Lorg/mozilla/javascript/Scriptable;

    if-eqz v8, :cond_16

    .line 273
    aget-object v8, v6, v15

    check-cast v8, Lorg/mozilla/javascript/Scriptable;

    .line 275
    .local v8, "v":Lorg/mozilla/javascript/Scriptable;
    :cond_14
    invoke-interface {v8}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 276
    if-ne v8, v5, :cond_15

    .line 277
    const/4 v0, 0x1

    .line 278
    goto :goto_9

    .line 280
    :cond_15
    if-nez v8, :cond_14

    .line 282
    .end local v8    # "v":Lorg/mozilla/javascript/Scriptable;
    :cond_16
    :goto_9
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    .line 221
    .end local v0    # "result":Z
    :pswitch_5
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    if-lt v0, v11, :cond_19

    if-eqz v5, :cond_17

    .line 222
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 223
    :cond_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v5, :cond_18

    move-object v9, v12

    :cond_18
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v8, v15, [Ljava/lang/Object;

    invoke-static {v0, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 228
    :cond_19
    array-length v0, v6

    if-ge v0, v13, :cond_1a

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_a

    :cond_1a
    aget-object v0, v6, v15

    :goto_a
    move-object v8, v0

    .line 230
    .local v8, "arg":Ljava/lang/Object;
    nop

    instance-of v0, v8, Lorg/mozilla/javascript/Symbol;

    if-eqz v0, :cond_1c

    .line 231
    move-object v0, v5

    check-cast v0, Lorg/mozilla/javascript/SymbolScriptable;

    move-object v9, v8

    check-cast v9, Lorg/mozilla/javascript/Symbol;

    invoke-interface {v0, v9, v5}, Lorg/mozilla/javascript/SymbolScriptable;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 232
    .restart local v0    # "result":Z
    if-eqz v0, :cond_1b

    move-object v9, v8

    check-cast v9, Lorg/mozilla/javascript/Symbol;

    invoke-direct {v1, v9, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1b

    move v15, v13

    :cond_1b
    move v0, v15

    goto :goto_d

    .line 234
    .end local v0    # "result":Z
    :cond_1c
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v9

    .line 239
    .local v9, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :try_start_0
    iget-object v0, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 240
    iget v0, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-interface {v5, v0, v5}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 241
    .restart local v0    # "result":Z
    if-eqz v0, :cond_1d

    iget v10, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-direct {v1, v10, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1d

    move v15, v13

    :cond_1d
    move v0, v15

    goto :goto_b

    .line 243
    .end local v0    # "result":Z
    :cond_1e
    iget-object v0, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-interface {v5, v0, v5}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 244
    .restart local v0    # "result":Z
    if-eqz v0, :cond_1f

    iget-object v10, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-direct {v1, v10, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v10
    :try_end_0
    .catch Lorg/mozilla/javascript/EvaluatorException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v10, :cond_1f

    move v15, v13

    :cond_1f
    move v0, v15

    .line 258
    :goto_b
    goto :goto_d

    .line 246
    .end local v0    # "result":Z
    :catch_0
    move-exception v0

    .line 247
    .local v0, "ee":Lorg/mozilla/javascript/EvaluatorException;
    invoke-virtual {v0}, Lorg/mozilla/javascript/EvaluatorException;->getMessage()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v11, :cond_20

    iget v11, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    .line 252
    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_c

    :cond_20
    iget-object v11, v9, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    :goto_c
    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 249
    const-string v12, "msg.prop.not.found"

    invoke-static {v12, v11}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 248
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_21

    .line 254
    const/4 v10, 0x0

    move v0, v10

    .line 260
    .end local v9    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .local v0, "result":Z
    :goto_d
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v9

    return-object v9

    .line 256
    .local v0, "ee":Lorg/mozilla/javascript/EvaluatorException;
    .restart local v9    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :cond_21
    throw v0

    .line 208
    .end local v0    # "ee":Lorg/mozilla/javascript/EvaluatorException;
    .end local v8    # "arg":Ljava/lang/Object;
    .end local v9    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :pswitch_6
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    if-lt v0, v11, :cond_24

    if-eqz v5, :cond_22

    .line 209
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 210
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v5, :cond_23

    move-object v9, v12

    :cond_23
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v8, v15, [Ljava/lang/Object;

    invoke-static {v0, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 214
    :cond_24
    array-length v0, v6

    if-ge v0, v13, :cond_25

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_e

    :cond_25
    aget-object v0, v6, v15

    .line 216
    .local v0, "arg":Ljava/lang/Object;
    :goto_e
    invoke-static {v3, v5, v0}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->hasOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    .line 199
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_7
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    if-lt v0, v11, :cond_28

    if-eqz v5, :cond_26

    .line 200
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 201
    :cond_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v5, :cond_27

    move-object v9, v12

    :cond_27
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v8, v15, [Ljava/lang/Object;

    invoke-static {v0, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 204
    :cond_28
    return-object v5

    .line 170
    :pswitch_8
    if-eqz v5, :cond_2a

    .line 173
    const-string v0, "toString"

    invoke-static {v5, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 174
    .local v0, "toString":Ljava/lang/Object;
    instance-of v8, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v8, :cond_29

    .line 177
    move-object v8, v0

    check-cast v8, Lorg/mozilla/javascript/Callable;

    .line 178
    .local v8, "fun":Lorg/mozilla/javascript/Callable;
    sget-object v9, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v8, v3, v4, v5, v9}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    return-object v9

    .line 175
    .end local v8    # "fun":Lorg/mozilla/javascript/Callable;
    :cond_29
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v8

    throw v8

    .line 171
    .end local v0    # "toString":Ljava/lang/Object;
    :cond_2a
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 183
    :pswitch_9
    const/4 v0, 0x4

    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 184
    nop

    .line 185
    invoke-static/range {p2 .. p5}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToSource(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 188
    .local v0, "s":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    .line 189
    .local v8, "L":I
    if-eqz v8, :cond_2b

    invoke-virtual {v0, v15}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x28

    if-ne v9, v10, :cond_2b

    add-int/lit8 v9, v8, -0x1

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x29

    if-ne v9, v10, :cond_2b

    .line 191
    add-int/lit8 v9, v8, -0x1

    invoke-virtual {v0, v13, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 193
    :cond_2b
    return-object v0

    .line 195
    .end local v0    # "s":Ljava/lang/String;
    .end local v8    # "L":I
    :cond_2c
    invoke-static/range {p4 .. p4}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToString(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 158
    :pswitch_a
    if-eqz v5, :cond_2d

    .line 160
    invoke-virtual {v2, v3, v4, v6}, Lorg/mozilla/javascript/IdFunctionObject;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 162
    :cond_2d
    array-length v0, v6

    if-eqz v0, :cond_2f

    aget-object v0, v6, v15

    if-eqz v0, :cond_2f

    aget-object v0, v6, v15

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_f

    .line 165
    :cond_2e
    aget-object v0, v6, v15

    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 163
    :cond_2f
    :goto_f
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 346
    :pswitch_b
    array-length v0, v6

    if-ge v0, v13, :cond_30

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_10

    :cond_30
    aget-object v0, v6, v15

    .line 347
    .local v0, "arg":Ljava/lang/Object;
    :goto_10
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 348
    .local v8, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v8}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    return-object v9

    .line 391
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_c
    array-length v0, v6

    if-ge v0, v13, :cond_31

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_11

    :cond_31
    aget-object v0, v6, v15

    .line 392
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_11
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 393
    .restart local v8    # "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v8}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v9

    .line 394
    .local v9, "ids":[Ljava/lang/Object;
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_12
    array-length v11, v9

    if-ge v10, v11, :cond_32

    .line 395
    aget-object v11, v9, v10

    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v9, v10

    .line 394
    add-int/lit8 v10, v10, 0x1

    goto :goto_12

    .line 397
    .end local v10    # "i":I
    :cond_32
    invoke-virtual {v3, v4, v9}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    return-object v10

    .line 481
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "ids":[Ljava/lang/Object;
    :pswitch_d
    array-length v0, v6

    if-ge v0, v13, :cond_33

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_13

    :cond_33
    aget-object v0, v6, v15

    .line 482
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_13
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 483
    .local v8, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v8}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v9

    .line 484
    .local v9, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v9, v13, v15}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v10

    .line 485
    .local v10, "ids":[Ljava/lang/Object;
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_14
    array-length v12, v10

    if-ge v11, v12, :cond_34

    .line 486
    aget-object v12, v10, v11

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    .line 485
    add-int/lit8 v11, v11, 0x1

    goto :goto_14

    .line 488
    .end local v11    # "i":I
    :cond_34
    invoke-virtual {v3, v4, v10}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    return-object v11

    .line 506
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v10    # "ids":[Ljava/lang/Object;
    :pswitch_e
    array-length v0, v6

    if-ge v0, v13, :cond_35

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_15

    :cond_35
    aget-object v0, v6, v15

    .line 510
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_15
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 511
    .restart local v8    # "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v8}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v9

    .line 512
    .restart local v9    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    array-length v10, v6

    if-ge v10, v14, :cond_36

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_16

    :cond_36
    aget-object v10, v6, v13

    .line 513
    .local v10, "nameArg":Ljava/lang/Object;
    :goto_16
    invoke-virtual {v9, v3, v10}, Lorg/mozilla/javascript/ScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    .line 514
    .local v11, "desc":Lorg/mozilla/javascript/Scriptable;
    if-nez v11, :cond_37

    sget-object v12, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_17

    :cond_37
    move-object v12, v11

    :goto_17
    return-object v12

    .line 518
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v10    # "nameArg":Ljava/lang/Object;
    .end local v11    # "desc":Lorg/mozilla/javascript/Scriptable;
    :pswitch_f
    array-length v0, v6

    if-ge v0, v13, :cond_38

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_18

    :cond_38
    aget-object v0, v6, v15

    .line 519
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_18
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 520
    .restart local v8    # "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v8}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v9

    .line 522
    .restart local v9    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/ScriptableObject;

    .line 523
    .local v10, "descs":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v9, v13, v13}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v11

    array-length v12, v11

    :goto_19
    if-ge v15, v12, :cond_3c

    aget-object v13, v11, v15

    .line 524
    .local v13, "key":Ljava/lang/Object;
    invoke-virtual {v9, v3, v13}, Lorg/mozilla/javascript/ScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v14

    .line 525
    .local v14, "desc":Lorg/mozilla/javascript/Scriptable;
    if-nez v14, :cond_39

    .line 526
    move-object/from16 v16, v0

    goto :goto_1a

    .line 527
    :cond_39
    move-object/from16 v16, v0

    .end local v0    # "arg":Ljava/lang/Object;
    .local v16, "arg":Ljava/lang/Object;
    instance-of v0, v13, Lorg/mozilla/javascript/Symbol;

    if-eqz v0, :cond_3a

    .line 528
    move-object v0, v13

    check-cast v0, Lorg/mozilla/javascript/Symbol;

    invoke-virtual {v10, v0, v10, v14}, Lorg/mozilla/javascript/ScriptableObject;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_1a

    .line 529
    :cond_3a
    instance-of v0, v13, Ljava/lang/Integer;

    if-eqz v0, :cond_3b

    .line 530
    move-object v0, v13

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v10, v0, v10, v14}, Lorg/mozilla/javascript/ScriptableObject;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_1a

    .line 532
    :cond_3b
    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0, v10, v14}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 523
    .end local v13    # "key":Ljava/lang/Object;
    .end local v14    # "desc":Lorg/mozilla/javascript/Scriptable;
    :goto_1a
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v16

    goto :goto_19

    .line 535
    .end local v16    # "arg":Ljava/lang/Object;
    .restart local v0    # "arg":Ljava/lang/Object;
    :cond_3c
    return-object v10

    .line 539
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v10    # "descs":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_10
    array-length v0, v6

    if-ge v0, v13, :cond_3d

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1b

    :cond_3d
    aget-object v0, v6, v15

    .line 540
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_1b
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v8

    .line 541
    .local v8, "obj":Lorg/mozilla/javascript/ScriptableObject;
    array-length v9, v6

    if-ge v9, v14, :cond_3e

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1c

    :cond_3e
    aget-object v9, v6, v13

    .line 542
    .local v9, "name":Ljava/lang/Object;
    :goto_1c
    array-length v10, v6

    const/4 v11, 0x3

    if-ge v10, v11, :cond_3f

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1d

    :cond_3f
    aget-object v10, v6, v14

    .line 543
    .local v10, "descArg":Ljava/lang/Object;
    :goto_1d
    invoke-static {v10}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    .line 544
    .local v11, "desc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v8, v3, v9, v11}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 545
    return-object v8

    .line 549
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v9    # "name":Ljava/lang/Object;
    .end local v10    # "descArg":Ljava/lang/Object;
    .end local v11    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_11
    array-length v0, v6

    if-ge v0, v13, :cond_40

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1e

    :cond_40
    aget-object v0, v6, v15

    .line 550
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_1e
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_41

    instance-of v8, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v8, :cond_41

    .line 552
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v8

    .line 555
    :cond_41
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v8

    .line 556
    .restart local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v8}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    return-object v9

    .line 560
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_12
    array-length v0, v6

    if-ge v0, v13, :cond_42

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1f

    :cond_42
    aget-object v0, v6, v15

    .line 561
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_1f
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_43

    instance-of v8, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v8, :cond_43

    .line 563
    return-object v0

    .line 566
    :cond_43
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v8

    .line 567
    .restart local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v8}, Lorg/mozilla/javascript/ScriptableObject;->preventExtensions()V

    .line 568
    return-object v8

    .line 572
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_13
    array-length v0, v6

    if-ge v0, v13, :cond_44

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_20

    :cond_44
    aget-object v0, v6, v15

    .line 573
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_20
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v8

    .line 574
    .restart local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    array-length v9, v6

    if-ge v9, v14, :cond_45

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_21

    :cond_45
    aget-object v9, v6, v13

    .line 575
    .local v9, "propsObj":Ljava/lang/Object;
    :goto_21
    invoke-static {v9, v4}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .line 576
    .local v10, "props":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v10}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    invoke-virtual {v8, v3, v11}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperties(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 577
    return-object v8

    .line 581
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v9    # "propsObj":Ljava/lang/Object;
    .end local v10    # "props":Lorg/mozilla/javascript/Scriptable;
    :pswitch_14
    array-length v8, v6

    if-ge v8, v13, :cond_46

    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_22

    :cond_46
    aget-object v8, v6, v15

    .line 582
    .local v8, "arg":Ljava/lang/Object;
    :goto_22
    if-nez v8, :cond_47

    goto :goto_23

    :cond_47
    invoke-static {v8}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 584
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :goto_23
    new-instance v9, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v9}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 585
    .local v9, "newObject":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v9, v4}, Lorg/mozilla/javascript/ScriptableObject;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 586
    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 588
    array-length v10, v6

    if-le v10, v13, :cond_48

    aget-object v10, v6, v13

    invoke-static {v10}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_48

    .line 589
    aget-object v10, v6, v13

    invoke-static {v10, v4}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .line 590
    .restart local v10    # "props":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v10}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    invoke-virtual {v9, v3, v11}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperties(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 593
    .end local v10    # "props":Lorg/mozilla/javascript/Scriptable;
    :cond_48
    return-object v9

    .line 597
    .end local v0    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "arg":Ljava/lang/Object;
    .end local v9    # "newObject":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_15
    array-length v0, v6

    if-ge v0, v13, :cond_49

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_24

    :cond_49
    aget-object v0, v6, v15

    .line 598
    .local v0, "arg":Ljava/lang/Object;
    :goto_24
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_4a

    instance-of v8, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v8, :cond_4a

    .line 600
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v8

    .line 603
    :cond_4a
    sget-object v8, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->SEALED:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    invoke-static {v3, v0, v8}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->testIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    .line 608
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_16
    array-length v0, v6

    if-ge v0, v13, :cond_4b

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_25

    :cond_4b
    aget-object v0, v6, v15

    .line 609
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_25
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_4c

    instance-of v8, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v8, :cond_4c

    .line 611
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v8

    .line 614
    :cond_4c
    sget-object v8, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->FROZEN:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    invoke-static {v3, v0, v8}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->testIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    .line 619
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_17
    array-length v0, v6

    if-ge v0, v13, :cond_4d

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_26

    :cond_4d
    aget-object v0, v6, v15

    .line 620
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_26
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_4e

    instance-of v8, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v8, :cond_4e

    .line 622
    return-object v0

    .line 625
    :cond_4e
    sget-object v8, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->SEALED:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    invoke-static {v3, v0, v8}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->setIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    .line 628
    return-object v0

    .line 632
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_18
    array-length v0, v6

    if-ge v0, v13, :cond_4f

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_27

    :cond_4f
    aget-object v0, v6, v15

    .line 633
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_27
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_50

    instance-of v8, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v8, :cond_50

    .line 635
    return-object v0

    .line 638
    :cond_50
    sget-object v8, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->FROZEN:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    invoke-static {v3, v0, v8}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->setIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    .line 641
    return-object v0

    .line 492
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_19
    array-length v0, v6

    if-ge v0, v13, :cond_51

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_28

    :cond_51
    aget-object v0, v6, v15

    .line 493
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_28
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 494
    .local v8, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v8}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v9

    .line 495
    .local v9, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v9, v13, v13}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v10

    .line 496
    .local v10, "ids":[Ljava/lang/Object;
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 497
    .local v11, "syms":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    array-length v12, v10

    :goto_29
    if-ge v15, v12, :cond_53

    aget-object v13, v10, v15

    .line 498
    .local v13, "o":Ljava/lang/Object;
    instance-of v14, v13, Lorg/mozilla/javascript/Symbol;

    if-eqz v14, :cond_52

    .line 499
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 497
    .end local v13    # "o":Ljava/lang/Object;
    :cond_52
    add-int/lit8 v15, v15, 0x1

    goto :goto_29

    .line 502
    :cond_53
    invoke-virtual {v11}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v3, v4, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    return-object v12

    .line 647
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v8    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v10    # "ids":[Ljava/lang/Object;
    .end local v11    # "syms":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :pswitch_1a
    array-length v0, v6

    if-lez v0, :cond_54

    .line 648
    aget-object v0, v6, v15

    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .local v0, "targetObj":Lorg/mozilla/javascript/Scriptable;
    goto :goto_2a

    .line 650
    .end local v0    # "targetObj":Lorg/mozilla/javascript/Scriptable;
    :cond_54
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 652
    .restart local v0    # "targetObj":Lorg/mozilla/javascript/Scriptable;
    :goto_2a
    const/4 v8, 0x1

    .local v8, "i":I
    :goto_2b
    array-length v9, v6

    if-ge v8, v9, :cond_5a

    .line 653
    aget-object v9, v6, v8

    if-eqz v9, :cond_59

    aget-object v9, v6, v8

    invoke-static {v9}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_55

    .line 654
    goto :goto_2e

    .line 656
    :cond_55
    aget-object v9, v6, v8

    invoke-static {v3, v4, v9}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    .line 657
    .local v9, "sourceObj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v9}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v10

    .line 658
    .restart local v10    # "ids":[Ljava/lang/Object;
    array-length v11, v10

    move v12, v15

    :goto_2c
    if-ge v12, v11, :cond_59

    aget-object v14, v10, v12

    .line 659
    .local v14, "key":Ljava/lang/Object;
    instance-of v15, v14, Ljava/lang/Integer;

    if-eqz v15, :cond_57

    .line 660
    move-object v15, v14

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 661
    .local v15, "intId":I
    invoke-interface {v9, v15, v9}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v16

    if-eqz v16, :cond_56

    .line 662
    invoke-direct {v1, v15, v9}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_56

    .line 663
    invoke-interface {v9, v15, v9}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 664
    .local v5, "val":Ljava/lang/Object;
    invoke-static {v3, v0, v15, v5, v13}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->put(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Z)V

    .line 667
    .end local v5    # "val":Ljava/lang/Object;
    .end local v15    # "intId":I
    :cond_56
    goto :goto_2d

    .line 668
    :cond_57
    invoke-static {v14}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 669
    .local v5, "stringId":Ljava/lang/String;
    invoke-interface {v9, v5, v9}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v15

    if-eqz v15, :cond_58

    .line 670
    invoke-direct {v1, v5, v9}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_58

    .line 671
    invoke-interface {v9, v5, v9}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v15

    .line 672
    .local v15, "val":Ljava/lang/Object;
    invoke-static {v3, v0, v5, v15, v13}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->put(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 658
    .end local v5    # "stringId":Ljava/lang/String;
    .end local v14    # "key":Ljava/lang/Object;
    .end local v15    # "val":Ljava/lang/Object;
    :cond_58
    :goto_2d
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, p4

    const/4 v15, 0x0

    goto :goto_2c

    .line 652
    .end local v9    # "sourceObj":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "ids":[Ljava/lang/Object;
    :cond_59
    :goto_2e
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v5, p4

    const/4 v15, 0x0

    goto :goto_2b

    .line 678
    .end local v8    # "i":I
    :cond_5a
    return-object v0

    .line 683
    .end local v0    # "targetObj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1b
    array-length v0, v6

    if-ge v0, v13, :cond_5b

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_2f

    :cond_5b
    const/4 v0, 0x0

    aget-object v0, v6, v0

    .line 684
    .local v0, "a1":Ljava/lang/Object;
    :goto_2f
    array-length v5, v6

    if-ge v5, v14, :cond_5c

    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_30

    :cond_5c
    aget-object v5, v6, v13

    .line 685
    .local v5, "a2":Ljava/lang/Object;
    :goto_30
    invoke-static {v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->same(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    .line 352
    .end local v0    # "a1":Ljava/lang/Object;
    .end local v5    # "a2":Ljava/lang/Object;
    :pswitch_1c
    array-length v5, v6

    if-lt v5, v14, :cond_64

    .line 359
    aget-object v5, v6, v13

    if-nez v5, :cond_5d

    goto :goto_31

    :cond_5d
    aget-object v0, v6, v13

    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 360
    .local v0, "proto":Lorg/mozilla/javascript/Scriptable;
    :goto_31
    instance-of v5, v0, Lorg/mozilla/javascript/Symbol;

    if-nez v5, :cond_63

    .line 365
    const/4 v5, 0x0

    aget-object v8, v6, v5

    .line 366
    .local v8, "arg0":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    const/16 v9, 0xc8

    if-lt v5, v9, :cond_5e

    .line 367
    invoke-static {v3, v8, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    .line 369
    :cond_5e
    instance-of v5, v8, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_5f

    .line 370
    return-object v8

    .line 372
    :cond_5f
    move-object v5, v8

    check-cast v5, Lorg/mozilla/javascript/ScriptableObject;

    .line 373
    .local v5, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v5}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v9

    if-eqz v9, :cond_62

    .line 378
    move-object v9, v0

    .line 379
    .local v9, "prototypeProto":Lorg/mozilla/javascript/Scriptable;
    :goto_32
    if-eqz v9, :cond_61

    .line 380
    if-eq v9, v5, :cond_60

    .line 384
    invoke-interface {v9}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    goto :goto_32

    .line 381
    :cond_60
    nop

    .line 382
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    .line 381
    const-string v11, "msg.object.cyclic.prototype"

    invoke-static {v11, v10}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v10

    throw v10

    .line 386
    :cond_61
    invoke-virtual {v5, v0}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 387
    return-object v5

    .line 374
    .end local v9    # "prototypeProto":Lorg/mozilla/javascript/Scriptable;
    :cond_62
    const-string v9, "msg.not.extensible"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v9, v10}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v9

    throw v9

    .line 361
    .end local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v8    # "arg0":Ljava/lang/Object;
    :cond_63
    nop

    .line 362
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 361
    const-string v8, "msg.arg.not.object"

    invoke-static {v8, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 353
    .end local v0    # "proto":Lorg/mozilla/javascript/Scriptable;
    :cond_64
    array-length v0, v6

    .line 357
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Object.setPrototypeOf"

    const-string v8, "2"

    filled-new-array {v5, v8, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 353
    const-string v5, "msg.method.missing.parameter"

    invoke-static {v5, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 402
    :pswitch_1d
    array-length v0, v6

    if-ge v0, v13, :cond_65

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_33

    :cond_65
    const/4 v0, 0x0

    aget-object v0, v6, v0

    .line 403
    .local v0, "arg":Ljava/lang/Object;
    :goto_33
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 404
    .local v5, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v8

    .line 405
    .local v8, "ids":[Ljava/lang/Object;
    const/4 v9, 0x0

    .line 406
    .local v9, "j":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_34
    array-length v11, v8

    if-ge v10, v11, :cond_69

    .line 407
    aget-object v11, v8, v10

    instance-of v11, v11, Ljava/lang/Integer;

    if-eqz v11, :cond_67

    .line 408
    aget-object v11, v8, v10

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 409
    .local v11, "intId":I
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v12

    if-eqz v12, :cond_66

    invoke-direct {v1, v11, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_66

    .line 410
    aget-object v12, v8, v10

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 411
    .local v12, "stringId":Ljava/lang/String;
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    filled-new-array {v12, v13}, [Ljava/lang/Object;

    move-result-object v13

    .line 412
    .local v13, "entry":[Ljava/lang/Object;
    add-int/lit8 v14, v9, 0x1

    .end local v9    # "j":I
    .local v14, "j":I
    invoke-virtual {v3, v4, v13}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v15

    aput-object v15, v8, v9

    move v9, v14

    .line 414
    .end local v11    # "intId":I
    .end local v12    # "stringId":Ljava/lang/String;
    .end local v13    # "entry":[Ljava/lang/Object;
    .end local v14    # "j":I
    .restart local v9    # "j":I
    :cond_66
    goto :goto_35

    .line 415
    :cond_67
    aget-object v11, v8, v10

    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 416
    .local v11, "stringId":Ljava/lang/String;
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v12

    if-eqz v12, :cond_68

    invoke-direct {v1, v11, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_68

    .line 417
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v12

    filled-new-array {v11, v12}, [Ljava/lang/Object;

    move-result-object v12

    .line 418
    .local v12, "entry":[Ljava/lang/Object;
    add-int/lit8 v13, v9, 0x1

    .end local v9    # "j":I
    .local v13, "j":I
    invoke-virtual {v3, v4, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    aput-object v14, v8, v9

    move v9, v13

    .line 406
    .end local v11    # "stringId":Ljava/lang/String;
    .end local v12    # "entry":[Ljava/lang/Object;
    .end local v13    # "j":I
    .restart local v9    # "j":I
    :cond_68
    :goto_35
    add-int/lit8 v10, v10, 0x1

    goto :goto_34

    .line 422
    .end local v10    # "i":I
    :cond_69
    array-length v10, v8

    if-eq v9, v10, :cond_6a

    .line 423
    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    .line 425
    :cond_6a
    invoke-virtual {v3, v4, v8}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    return-object v10

    .line 429
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "ids":[Ljava/lang/Object;
    .end local v9    # "j":I
    :pswitch_1e
    array-length v0, v6

    if-ge v0, v13, :cond_6b

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_36

    :cond_6b
    const/4 v0, 0x0

    aget-object v0, v6, v0

    .line 430
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_36
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 431
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 432
    .restart local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    new-instance v8, Lorg/mozilla/javascript/NativeObject$$ExternalSyntheticLambda0;

    invoke-direct {v8, v5}, Lorg/mozilla/javascript/NativeObject$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/Scriptable;)V

    invoke-static {v3, v4, v0, v8}, Lorg/mozilla/javascript/ScriptRuntime;->loadFromIterable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/util/function/BiConsumer;)Z

    .line 446
    return-object v5

    .line 450
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1f
    array-length v0, v6

    if-ge v0, v13, :cond_6c

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_37

    :cond_6c
    const/4 v0, 0x0

    aget-object v0, v6, v0

    .line 451
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_37
    invoke-static {v3, v4, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 452
    .restart local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v8

    .line 453
    .restart local v8    # "ids":[Ljava/lang/Object;
    const/4 v9, 0x0

    .line 454
    .restart local v9    # "j":I
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_38
    array-length v11, v8

    if-ge v10, v11, :cond_70

    .line 455
    aget-object v11, v8, v10

    instance-of v11, v11, Ljava/lang/Integer;

    if-eqz v11, :cond_6e

    .line 456
    aget-object v11, v8, v10

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 457
    .local v11, "intId":I
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v12

    if-eqz v12, :cond_6d

    invoke-direct {v1, v11, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6d

    .line 458
    add-int/lit8 v12, v9, 0x1

    .end local v9    # "j":I
    .local v12, "j":I
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    aput-object v13, v8, v9

    move v9, v12

    .line 460
    .end local v11    # "intId":I
    .end local v12    # "j":I
    .restart local v9    # "j":I
    :cond_6d
    goto :goto_39

    .line 461
    :cond_6e
    aget-object v11, v8, v10

    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 463
    .local v11, "stringId":Ljava/lang/String;
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v12

    if-eqz v12, :cond_6f

    invoke-direct {v1, v11, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6f

    .line 464
    add-int/lit8 v12, v9, 0x1

    .end local v9    # "j":I
    .restart local v12    # "j":I
    invoke-interface {v5, v11, v5}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    aput-object v13, v8, v9

    move v9, v12

    .line 454
    .end local v11    # "stringId":Ljava/lang/String;
    .end local v12    # "j":I
    .restart local v9    # "j":I
    :cond_6f
    :goto_39
    add-int/lit8 v10, v10, 0x1

    goto :goto_38

    .line 468
    .end local v10    # "i":I
    :cond_70
    array-length v10, v8

    if-eq v9, v10, :cond_71

    .line 469
    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    .line 471
    :cond_71
    invoke-virtual {v3, v4, v8}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    return-object v10

    .line 475
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "ids":[Ljava/lang/Object;
    .end local v9    # "j":I
    :pswitch_20
    array-length v0, v6

    if-ge v0, v13, :cond_72

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_3a

    :cond_72
    const/4 v0, 0x0

    aget-object v0, v6, v0

    .line 476
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_3a
    array-length v5, v6

    if-ge v5, v14, :cond_73

    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_3b

    :cond_73
    aget-object v5, v6, v13

    .line 477
    .local v5, "propertyName":Ljava/lang/Object;
    :goto_3b
    invoke-static {v3, v0, v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->hasOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    nop

    :pswitch_data_0
    .packed-switch -0x16
        :pswitch_20
        :pswitch_1f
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
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 14
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 47
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "getPrototypeOf"

    const/4 v5, 0x1

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 48
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/javascript/Context;->version:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    .line 49
    sget-object v4, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v6, "setPrototypeOf"

    const/4 v7, 0x2

    const/16 v5, -0x12

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 51
    sget-object v10, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v12, "entries"

    const/4 v13, 0x1

    const/16 v11, -0x13

    move-object v8, p0

    move-object v9, p1

    invoke-virtual/range {v8 .. v13}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 52
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "fromEntries"

    const/4 v5, 0x1

    const/16 v3, -0x14

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 53
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "values"

    const/4 v11, 0x1

    const/16 v9, -0x15

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 54
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "hasOwn"

    const/16 v3, -0x16

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 56
    :cond_0
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "keys"

    const/4 v11, 0x1

    const/4 v9, -0x2

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 57
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "getOwnPropertyNames"

    const/4 v5, 0x1

    const/4 v3, -0x3

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 59
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "getOwnPropertySymbols"

    const/16 v9, -0xf

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 61
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "getOwnPropertyDescriptor"

    const/4 v5, 0x2

    const/4 v3, -0x4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 67
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "getOwnPropertyDescriptors"

    const/4 v9, -0x5

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 73
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "defineProperty"

    const/4 v5, 0x3

    const/4 v3, -0x6

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 74
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "isExtensible"

    const/4 v9, -0x7

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 75
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "preventExtensions"

    const/4 v5, 0x1

    const/4 v3, -0x8

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 77
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "defineProperties"

    const/4 v11, 0x2

    const/16 v9, -0x9

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 79
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "create"

    const/4 v5, 0x2

    const/16 v3, -0xa

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 80
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "isSealed"

    const/4 v11, 0x1

    const/16 v9, -0xb

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 81
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "isFrozen"

    const/4 v5, 0x1

    const/16 v3, -0xc

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 82
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "seal"

    const/16 v9, -0xd

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 83
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "freeze"

    const/16 v3, -0xe

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 84
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "assign"

    const/4 v11, 0x2

    const/16 v9, -0x10

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 85
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "is"

    const/4 v5, 0x2

    const/16 v3, -0x11

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 86
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 87
    return-void
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 954
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "__defineGetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "__defineSetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "__lookupGetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_3
    const-string v0, "__lookupSetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_4
    const-string v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_5
    const-string v0, "propertyIsEnumerable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_6
    const-string v0, "isPrototypeOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_7
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_8
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_9
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_a
    const-string v0, "hasOwnProperty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_b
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

    .line 992
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 989
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0xc

    .line 990
    .restart local v0    # "id":I
    goto :goto_2

    .line 986
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0xb

    .line 987
    .restart local v0    # "id":I
    goto :goto_2

    .line 983
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0xa

    .line 984
    .restart local v0    # "id":I
    goto :goto_2

    .line 980
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x9

    .line 981
    .restart local v0    # "id":I
    goto :goto_2

    .line 977
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x8

    .line 978
    .restart local v0    # "id":I
    goto :goto_2

    .line 974
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x7

    .line 975
    .restart local v0    # "id":I
    goto :goto_2

    .line 971
    .end local v0    # "id":I
    :pswitch_6
    const/4 v0, 0x6

    .line 972
    .restart local v0    # "id":I
    goto :goto_2

    .line 968
    .end local v0    # "id":I
    :pswitch_7
    const/4 v0, 0x5

    .line 969
    .restart local v0    # "id":I
    goto :goto_2

    .line 965
    .end local v0    # "id":I
    :pswitch_8
    const/4 v0, 0x4

    .line 966
    .restart local v0    # "id":I
    goto :goto_2

    .line 962
    .end local v0    # "id":I
    :pswitch_9
    const/4 v0, 0x3

    .line 963
    .restart local v0    # "id":I
    goto :goto_2

    .line 959
    .end local v0    # "id":I
    :pswitch_a
    const/4 v0, 0x2

    .line 960
    .restart local v0    # "id":I
    goto :goto_2

    .line 956
    .end local v0    # "id":I
    :pswitch_b
    const/4 v0, 0x1

    .line 957
    .restart local v0    # "id":I
    nop

    .line 995
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7866ceda -> :sswitch_b
        -0x6aaca37f -> :sswitch_a
        -0x6a2ea58a -> :sswitch_9
        -0x69e9ad94 -> :sswitch_8
        -0x5ead2806 -> :sswitch_7
        -0x4ef0f4f1 -> :sswitch_6
        -0x22bb54f9 -> :sswitch_5
        0xdce0328 -> :sswitch_4
        0x3068b019 -> :sswitch_3
        0x51da95a5 -> :sswitch_2
        0x54610f5a -> :sswitch_1
        0x75d2f4e6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 37
    const-string v0, "Object"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 3
    .param p1, "id"    # I

    .line 93
    packed-switch p1, :pswitch_data_0

    .line 143
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :pswitch_0
    const/4 v0, 0x1

    .line 140
    .local v0, "arity":I
    const-string v1, "__lookupSetter__"

    .line 141
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 135
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x1

    .line 136
    .restart local v0    # "arity":I
    const-string v1, "__lookupGetter__"

    .line 137
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 131
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x2

    .line 132
    .restart local v0    # "arity":I
    const-string v1, "__defineSetter__"

    .line 133
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 127
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x2

    .line 128
    .restart local v0    # "arity":I
    const-string v1, "__defineGetter__"

    .line 129
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 123
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x0

    .line 124
    .restart local v0    # "arity":I
    const-string v1, "toSource"

    .line 125
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 119
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x1

    .line 120
    .restart local v0    # "arity":I
    const-string v1, "isPrototypeOf"

    .line 121
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 115
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x1

    .line 116
    .restart local v0    # "arity":I
    const-string v1, "propertyIsEnumerable"

    .line 117
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 111
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x1

    .line 112
    .restart local v0    # "arity":I
    const-string v1, "hasOwnProperty"

    .line 113
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 107
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x0

    .line 108
    .restart local v0    # "arity":I
    const-string v1, "valueOf"

    .line 109
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 103
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x0

    .line 104
    .restart local v0    # "arity":I
    const-string v1, "toLocaleString"

    .line 105
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 99
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x0

    .line 100
    .restart local v0    # "arity":I
    const-string v1, "toString"

    .line 101
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 95
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x1

    .line 96
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 97
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 145
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/NativeObject;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 146
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public keySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 766
    new-instance v0, Lorg/mozilla/javascript/NativeObject$KeySet;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/NativeObject$KeySet;-><init>(Lorg/mozilla/javascript/NativeObject;)V

    return-object v0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    .line 781
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 1
    .param p1, "m"    # Ljava/util/Map;

    .line 786
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 755
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/NativeObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 756
    .local v0, "value":Ljava/lang/Object;
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 757
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeObject;->delete(Ljava/lang/String;)V

    goto :goto_0

    .line 758
    :cond_0
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_1

    .line 759
    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeObject;->delete(I)V

    .line 761
    :cond_1
    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToString(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 771
    new-instance v0, Lorg/mozilla/javascript/NativeObject$ValueCollection;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/NativeObject$ValueCollection;-><init>(Lorg/mozilla/javascript/NativeObject;)V

    return-object v0
.end method
