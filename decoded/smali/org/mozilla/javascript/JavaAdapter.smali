.class public final Lorg/mozilla/javascript/JavaAdapter;
.super Ljava/lang/Object;
.source "JavaAdapter.java"

# interfaces
.implements Lorg/mozilla/javascript/IdFunctionCall;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;
    }
.end annotation


# static fields
.field private static final FTAG:Ljava/lang/Object;

.field private static final Id_JavaAdapter:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1130
    const-string v0, "JavaAdapter"

    sput-object v0, Lorg/mozilla/javascript/JavaAdapter;->FTAG:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static appendMethodSignature([Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/StringBuilder;)I
    .locals 5
    .param p2, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/StringBuilder;",
            ")I"
        }
    .end annotation

    .line 1078
    .local p0, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p1, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/16 v0, 0x28

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1079
    array-length v0, p0

    add-int/lit8 v0, v0, 0x1

    .line 1080
    .local v0, "firstLocal":I
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 1081
    .local v3, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p2, v3}, Lorg/mozilla/javascript/JavaAdapter;->appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;

    .line 1082
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v3, v4, :cond_0

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_1

    .line 1084
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 1080
    .end local v3    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1087
    :cond_2
    const/16 v1, 0x29

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1088
    invoke-static {p2, p1}, Lorg/mozilla/javascript/JavaAdapter;->appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;

    .line 1089
    return v0
.end method

.method private static appendOverridableMethods(Ljava/lang/Class;Ljava/util/ArrayList;Ljava/util/HashSet;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 465
    .local p0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/reflect/Method;>;"
    .local p2, "skip":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 467
    .local v0, "methods":[Ljava/lang/reflect/Method;
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_6

    aget-object v3, v0, v2

    .line 468
    .local v3, "method":Ljava/lang/reflect/Method;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 469
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    invoke-static {v3, v5}, Lorg/mozilla/javascript/JavaAdapter;->getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 470
    .local v4, "methodKey":Ljava/lang/String;
    invoke-virtual {p2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 471
    :cond_1
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v5

    .line 472
    .local v5, "mods":I
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    .line 473
    :cond_2
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 476
    invoke-virtual {p2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 477
    goto :goto_2

    .line 479
    :cond_3
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isProtected(I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 480
    :cond_4
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 481
    invoke-virtual {p2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 467
    .end local v3    # "method":Ljava/lang/reflect/Method;
    .end local v4    # "methodKey":Ljava/lang/String;
    .end local v5    # "mods":I
    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 484
    :cond_6
    return-void
.end method

.method private static appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;
    .locals 3
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/StringBuilder;"
        }
    .end annotation

    .line 1093
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1094
    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1095
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    .line 1097
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1099
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_1

    .line 1100
    const/16 v0, 0x5a

    .local v0, "typeLetter":C
    goto :goto_1

    .line 1101
    .end local v0    # "typeLetter":C
    :cond_1
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_2

    .line 1102
    const/16 v0, 0x4a

    .restart local v0    # "typeLetter":C
    goto :goto_1

    .line 1104
    .end local v0    # "typeLetter":C
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1105
    .local v0, "typeName":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    move v0, v1

    .line 1107
    .local v0, "typeLetter":C
    :goto_1
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1108
    .end local v0    # "typeLetter":C
    goto :goto_2

    .line 1109
    :cond_3
    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1110
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2f

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1111
    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1113
    :goto_2
    return-object p0
.end method

.method public static callMethod(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 10
    .param p0, "factory"    # Lorg/mozilla/javascript/ContextFactory;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/Function;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "argsToWrap"    # J

    .line 534
    if-nez p2, :cond_0

    .line 536
    const/4 v0, 0x0

    return-object v0

    .line 538
    :cond_0
    if-nez p0, :cond_1

    .line 539
    invoke-static {}, Lorg/mozilla/javascript/ContextFactory;->getGlobal()Lorg/mozilla/javascript/ContextFactory;

    move-result-object p0

    .line 542
    :cond_1
    invoke-interface {p2}, Lorg/mozilla/javascript/Function;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 543
    .local v7, "scope":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v0, 0x0

    cmp-long v0, p4, v0

    if-nez v0, :cond_2

    .line 544
    invoke-static {p0, p2, v7, p1, p3}, Lorg/mozilla/javascript/Context;->call(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 547
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v8

    .line 548
    .local v8, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v8, :cond_3

    .line 549
    move-object v0, v8

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/JavaAdapter;->doCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 551
    :cond_3
    new-instance v9, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda0;

    move-object v0, v9

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)V

    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static convertResult(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .param p0, "result"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 91
    .local p1, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    if-eq p1, v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    if-eq p1, v0, :cond_0

    .line 94
    const/4 v0, 0x0

    return-object v0

    .line 96
    :cond_0
    invoke-static {p0, p1}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static createAdapterCode(Lorg/mozilla/javascript/ObjToIntMap;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/String;)[B
    .locals 28
    .param p0, "functionNames"    # Lorg/mozilla/javascript/ObjToIntMap;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p4, "scriptClassName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ObjToIntMap;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")[B"
        }
    .end annotation

    .line 325
    .local p2, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p3, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    new-instance v0, Lorg/mozilla/classfile/ClassFileWriter;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "<adapter>"

    invoke-direct {v0, v9, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v12, v0

    .line 326
    .local v12, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    const-string v0, "factory"

    const-string v2, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v3, 0x11

    invoke-virtual {v12, v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 330
    const-string v0, "delegee"

    const-string v2, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v12, v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 334
    const-string v0, "self"

    invoke-virtual {v12, v0, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 338
    if-nez v10, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    array-length v0, v10

    :goto_0
    move v14, v0

    .line 339
    .local v14, "interfacesCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, v14, :cond_2

    .line 340
    aget-object v2, v10, v0

    if-eqz v2, :cond_1

    aget-object v2, v10, v0

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInterface(Ljava/lang/String;)V

    .line 339
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 343
    .end local v0    # "i":I
    :cond_2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x2e

    const/16 v3, 0x2f

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v15

    .line 344
    .local v15, "superName":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v8

    .line 345
    .local v8, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    array-length v0, v8

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v0, :cond_5

    aget-object v3, v8, v2

    .line 346
    .local v3, "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {v3}, Ljava/lang/reflect/Constructor;->getModifiers()I

    move-result v4

    .line 347
    .local v4, "mod":I
    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isProtected(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 348
    :cond_3
    invoke-static {v12, v9, v15, v3}, Lorg/mozilla/javascript/JavaAdapter;->generateCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Constructor;)V

    .line 345
    .end local v3    # "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v4    # "mod":I
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 351
    :cond_5
    invoke-static {v12, v9, v15}, Lorg/mozilla/javascript/JavaAdapter;->generateSerialCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    if-eqz v11, :cond_6

    .line 353
    invoke-static {v12, v9, v15, v11}, Lorg/mozilla/javascript/JavaAdapter;->generateEmptyCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    :cond_6
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    move-object v7, v0

    .line 357
    .local v7, "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjToIntMap;-><init>()V

    move-object v6, v0

    .line 360
    .local v6, "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    const/4 v0, 0x0

    move v5, v0

    .local v5, "i":I
    :goto_3
    if-ge v5, v14, :cond_c

    .line 361
    aget-object v0, v10, v5

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    .line 362
    .local v4, "methods":[Ljava/lang/reflect/Method;
    array-length v3, v4

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v3, :cond_b

    aget-object v13, v4, v2

    .line 363
    .local v13, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v17

    .line 364
    .local v17, "mods":I
    invoke-static/range {v17 .. v17}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static/range {v17 .. v17}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {v13}, Ljava/lang/reflect/Method;->isDefault()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 365
    move/from16 v19, v2

    move/from16 v23, v3

    move-object/from16 v24, v4

    move/from16 v25, v5

    move-object v9, v6

    move-object v10, v7

    move-object/from16 v18, v8

    goto/16 :goto_6

    .line 367
    :cond_7
    move-object/from16 v18, v8

    .end local v8    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .local v18, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 368
    .local v8, "methodName":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 369
    .local v9, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/ObjToIntMap;->has(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 371
    move-object/from16 v10, p2

    :try_start_0
    invoke-virtual {v10, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 375
    move/from16 v19, v2

    move/from16 v23, v3

    move-object/from16 v24, v4

    move/from16 v25, v5

    move-object v9, v6

    move-object v10, v7

    goto/16 :goto_6

    .line 376
    :catch_0
    move-exception v0

    goto :goto_5

    .line 369
    :cond_8
    move-object/from16 v10, p2

    .line 382
    :goto_5
    invoke-static {v13, v9}, Lorg/mozilla/javascript/JavaAdapter;->getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 383
    .local v0, "methodSignature":Ljava/lang/String;
    move/from16 v19, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 384
    .local v2, "methodKey":Ljava/lang/String;
    invoke-virtual {v7, v2}, Lorg/mozilla/javascript/ObjToIntMap;->has(Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_9

    .line 385
    nop

    .line 386
    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v20

    .line 385
    const/16 v21, 0x1

    move-object/from16 v22, v2

    .end local v2    # "methodKey":Ljava/lang/String;
    .local v22, "methodKey":Ljava/lang/String;
    move-object v2, v12

    move/from16 v23, v3

    move-object/from16 v3, p1

    move-object/from16 v24, v4

    .end local v4    # "methods":[Ljava/lang/reflect/Method;
    .local v24, "methods":[Ljava/lang/reflect/Method;
    move-object v4, v8

    move/from16 v25, v5

    .end local v5    # "i":I
    .local v25, "i":I
    move-object v5, v9

    move-object/from16 v26, v9

    move-object v9, v6

    .end local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .local v9, "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .local v26, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object/from16 v6, v20

    move-object v10, v7

    .end local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .local v10, "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    move/from16 v7, v21

    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/JavaAdapter;->generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V

    .line 387
    move-object/from16 v2, v22

    const/4 v3, 0x0

    .end local v22    # "methodKey":Ljava/lang/String;
    .restart local v2    # "methodKey":Ljava/lang/String;
    invoke-virtual {v10, v2, v3}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 388
    invoke-virtual {v9, v8, v3}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    goto :goto_6

    .line 384
    .end local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v24    # "methods":[Ljava/lang/reflect/Method;
    .end local v25    # "i":I
    .end local v26    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v4    # "methods":[Ljava/lang/reflect/Method;
    .restart local v5    # "i":I
    .restart local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .local v9, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_9
    move/from16 v23, v3

    move-object/from16 v24, v4

    move/from16 v25, v5

    move-object v10, v7

    move-object/from16 v26, v9

    move-object v9, v6

    .end local v4    # "methods":[Ljava/lang/reflect/Method;
    .end local v5    # "i":I
    .end local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .local v9, "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v24    # "methods":[Ljava/lang/reflect/Method;
    .restart local v25    # "i":I
    .restart local v26    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    goto :goto_6

    .line 364
    .end local v0    # "methodSignature":Ljava/lang/String;
    .end local v2    # "methodKey":Ljava/lang/String;
    .end local v9    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v24    # "methods":[Ljava/lang/reflect/Method;
    .end local v25    # "i":I
    .end local v26    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v4    # "methods":[Ljava/lang/reflect/Method;
    .restart local v5    # "i":I
    .restart local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .local v8, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    :cond_a
    move/from16 v19, v2

    move/from16 v23, v3

    move-object/from16 v24, v4

    move/from16 v25, v5

    move-object v9, v6

    move-object v10, v7

    move-object/from16 v18, v8

    .line 362
    .end local v4    # "methods":[Ljava/lang/reflect/Method;
    .end local v5    # "i":I
    .end local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v8    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v13    # "method":Ljava/lang/reflect/Method;
    .end local v17    # "mods":I
    .restart local v9    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v24    # "methods":[Ljava/lang/reflect/Method;
    .restart local v25    # "i":I
    :goto_6
    add-int/lit8 v2, v19, 0x1

    move-object v6, v9

    move-object v7, v10

    move-object/from16 v8, v18

    move/from16 v3, v23

    move-object/from16 v4, v24

    move/from16 v5, v25

    move-object/from16 v9, p1

    move-object/from16 v10, p3

    goto/16 :goto_4

    .end local v9    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v24    # "methods":[Ljava/lang/reflect/Method;
    .end local v25    # "i":I
    .restart local v4    # "methods":[Ljava/lang/reflect/Method;
    .restart local v5    # "i":I
    .restart local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v8    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    :cond_b
    move-object/from16 v24, v4

    move/from16 v25, v5

    move-object v9, v6

    move-object v10, v7

    move-object/from16 v18, v8

    .line 360
    .end local v4    # "methods":[Ljava/lang/reflect/Method;
    .end local v5    # "i":I
    .end local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v8    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v9    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v25    # "i":I
    add-int/lit8 v5, v25, 0x1

    move-object/from16 v9, p1

    move-object/from16 v10, p3

    .end local v25    # "i":I
    .restart local v5    # "i":I
    goto/16 :goto_3

    .end local v9    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v8    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    :cond_c
    move/from16 v25, v5

    move-object v9, v6

    move-object v10, v7

    move-object/from16 v18, v8

    .line 397
    .end local v5    # "i":I
    .end local v6    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v7    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .end local v8    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v9    # "generatedMethods":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v10    # "generatedOverrides":Lorg/mozilla/javascript/ObjToIntMap;
    .restart local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    invoke-static/range {p2 .. p2}, Lorg/mozilla/javascript/JavaAdapter;->getOverridableMethods(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 398
    .local v0, "methods":[Ljava/lang/reflect/Method;
    array-length v13, v0

    const/4 v8, 0x0

    :goto_7
    if-ge v8, v13, :cond_11

    aget-object v7, v0, v8

    .line 399
    .local v7, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v17

    .line 403
    .restart local v17    # "mods":I
    invoke-static/range {v17 .. v17}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v19

    .line 404
    .local v19, "isAbstractMethod":Z
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    .line 405
    .local v6, "methodName":Ljava/lang/String;
    if-nez v19, :cond_e

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ObjToIntMap;->has(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_8

    :cond_d
    move-object/from16 v24, v0

    move/from16 v26, v8

    const/16 v21, 0x0

    goto/16 :goto_9

    .line 408
    :cond_e
    :goto_8
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 409
    .local v5, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {v7, v5}, Lorg/mozilla/javascript/JavaAdapter;->getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v4

    .line 410
    .local v4, "methodSignature":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 411
    .local v3, "methodKey":Ljava/lang/String;
    invoke-virtual {v10, v3}, Lorg/mozilla/javascript/ObjToIntMap;->has(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 412
    nop

    .line 413
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v20

    .line 412
    const/16 v21, 0x1

    move-object v2, v12

    move-object/from16 v27, v3

    .end local v3    # "methodKey":Ljava/lang/String;
    .local v27, "methodKey":Ljava/lang/String;
    move-object/from16 v3, p1

    move-object/from16 v22, v4

    .end local v4    # "methodSignature":Ljava/lang/String;
    .local v22, "methodSignature":Ljava/lang/String;
    move-object v4, v6

    move-object/from16 v23, v5

    .end local v5    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v23, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object/from16 v24, v0

    move-object v0, v6

    .end local v6    # "methodName":Ljava/lang/String;
    .local v0, "methodName":Ljava/lang/String;
    .restart local v24    # "methods":[Ljava/lang/reflect/Method;
    move-object/from16 v6, v20

    move-object/from16 v20, v7

    .end local v7    # "method":Ljava/lang/reflect/Method;
    .local v20, "method":Ljava/lang/reflect/Method;
    move/from16 v7, v21

    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/JavaAdapter;->generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V

    .line 414
    move-object/from16 v7, v27

    const/4 v6, 0x0

    .end local v27    # "methodKey":Ljava/lang/String;
    .local v7, "methodKey":Ljava/lang/String;
    invoke-virtual {v10, v7, v6}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 415
    invoke-virtual {v9, v0, v6}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 419
    if-nez v19, :cond_f

    .line 420
    nop

    .line 427
    invoke-virtual/range {v20 .. v20}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v16

    .line 420
    move-object v2, v12

    move-object/from16 v3, p1

    move-object v4, v15

    move-object v5, v0

    move/from16 v21, v6

    move-object/from16 v6, v22

    move-object/from16 v25, v7

    .end local v7    # "methodKey":Ljava/lang/String;
    .local v25, "methodKey":Ljava/lang/String;
    move-object/from16 v7, v23

    move/from16 v26, v8

    move-object/from16 v8, v16

    invoke-static/range {v2 .. v8}, Lorg/mozilla/javascript/JavaAdapter;->generateSuper(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_9

    .line 419
    .end local v25    # "methodKey":Ljava/lang/String;
    .restart local v7    # "methodKey":Ljava/lang/String;
    :cond_f
    move/from16 v21, v6

    move-object/from16 v25, v7

    move/from16 v26, v8

    .end local v7    # "methodKey":Ljava/lang/String;
    .restart local v25    # "methodKey":Ljava/lang/String;
    goto :goto_9

    .line 411
    .end local v20    # "method":Ljava/lang/reflect/Method;
    .end local v22    # "methodSignature":Ljava/lang/String;
    .end local v23    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v24    # "methods":[Ljava/lang/reflect/Method;
    .end local v25    # "methodKey":Ljava/lang/String;
    .local v0, "methods":[Ljava/lang/reflect/Method;
    .restart local v3    # "methodKey":Ljava/lang/String;
    .restart local v4    # "methodSignature":Ljava/lang/String;
    .restart local v5    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v6    # "methodName":Ljava/lang/String;
    .local v7, "method":Ljava/lang/reflect/Method;
    :cond_10
    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v5

    move-object v0, v6

    move-object/from16 v20, v7

    move/from16 v26, v8

    const/16 v21, 0x0

    .line 398
    .end local v0    # "methods":[Ljava/lang/reflect/Method;
    .end local v3    # "methodKey":Ljava/lang/String;
    .end local v4    # "methodSignature":Ljava/lang/String;
    .end local v5    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v6    # "methodName":Ljava/lang/String;
    .end local v7    # "method":Ljava/lang/reflect/Method;
    .end local v17    # "mods":I
    .end local v19    # "isAbstractMethod":Z
    .restart local v24    # "methods":[Ljava/lang/reflect/Method;
    :goto_9
    add-int/lit8 v8, v26, 0x1

    move-object/from16 v0, v24

    goto/16 :goto_7

    .line 435
    .end local v24    # "methods":[Ljava/lang/reflect/Method;
    .restart local v0    # "methods":[Ljava/lang/reflect/Method;
    :cond_11
    move-object/from16 v24, v0

    .end local v0    # "methods":[Ljava/lang/reflect/Method;
    .restart local v24    # "methods":[Ljava/lang/reflect/Method;
    new-instance v0, Lorg/mozilla/javascript/ObjToIntMap$Iterator;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;-><init>(Lorg/mozilla/javascript/ObjToIntMap;)V

    .line 436
    .local v0, "iter":Lorg/mozilla/javascript/ObjToIntMap$Iterator;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->start()V

    :goto_a
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->done()Z

    move-result v2

    if-nez v2, :cond_14

    .line 437
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->getKey()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .line 438
    .local v8, "functionName":Ljava/lang/String;
    invoke-virtual {v9, v8}, Lorg/mozilla/javascript/ObjToIntMap;->has(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_c

    .line 439
    :cond_12
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->getValue()I

    move-result v13

    .line 440
    .local v13, "length":I
    new-array v7, v13, [Ljava/lang/Class;

    .line 441
    .local v7, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v2, 0x0

    .local v2, "k":I
    :goto_b
    if-ge v2, v13, :cond_13

    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    aput-object v3, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 442
    .end local v2    # "k":I
    :cond_13
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    const/16 v16, 0x0

    move-object v2, v12

    move-object/from16 v3, p1

    move-object v4, v8

    move-object v5, v7

    move-object/from16 v17, v7

    .end local v7    # "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v17, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move/from16 v7, v16

    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/JavaAdapter;->generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V

    .line 436
    .end local v8    # "functionName":Ljava/lang/String;
    .end local v13    # "length":I
    .end local v17    # "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :goto_c
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjToIntMap$Iterator;->next()V

    goto :goto_a

    .line 444
    :cond_14
    invoke-virtual {v12}, Lorg/mozilla/classfile/ClassFileWriter;->toByteArray()[B

    move-result-object v2

    return-object v2
.end method

.method public static createAdapterWrapper(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "adapter"    # Ljava/lang/Object;

    .line 100
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 101
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    new-instance v1, Lorg/mozilla/javascript/NativeJavaObject;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v0, p1, v2, v3}, Lorg/mozilla/javascript/NativeJavaObject;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;Z)V

    .line 102
    .local v1, "res":Lorg/mozilla/javascript/NativeJavaObject;
    invoke-virtual {v1, p0}, Lorg/mozilla/javascript/NativeJavaObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 103
    return-object v1
.end method

.method private static doCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "f"    # Lorg/mozilla/javascript/Function;
    .param p4, "args"    # [Ljava/lang/Object;
    .param p5, "argsToWrap"    # J

    .line 562
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p4

    if-eq v0, v1, :cond_1

    .line 563
    const/4 v1, 0x1

    shl-int/2addr v1, v0

    int-to-long v1, v1

    and-long/2addr v1, p5

    const-wide/16 v3, 0x0

    cmp-long v1, v3, v1

    if-eqz v1, :cond_0

    .line 564
    aget-object v1, p4, v0

    .line 565
    .local v1, "arg":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-nez v2, :cond_0

    .line 566
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getWrapFactory()Lorg/mozilla/javascript/WrapFactory;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p0, p1, v1, v3}, Lorg/mozilla/javascript/WrapFactory;->wrap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p4, v0

    .line 562
    .end local v1    # "arg":Ljava/lang/Object;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 570
    .end local v0    # "i":I
    :cond_1
    invoke-interface {p3, p0, p1, p2, p4}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static generateCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Constructor;)V
    .locals 16
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Constructor<",
            "*>;)V"
        }
    .end annotation

    .line 585
    .local p3, "superCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x3

    .line 586
    .local v3, "locals":S
    invoke-virtual/range {p3 .. p3}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 590
    .local v4, "parameters":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v5, v4

    const/16 v6, 0xb7

    const-string v7, "<init>"

    const/4 v8, 0x1

    const/16 v9, 0x2a

    if-nez v5, :cond_0

    .line 591
    const-string v5, "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ContextFactory;)V"

    invoke-virtual {v0, v7, v5, v8}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 598
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 599
    const-string v5, "()V"

    invoke-virtual {v0, v6, v2, v7, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 601
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ContextFactory;"

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 605
    .local v5, "sig":Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    .line 606
    .local v10, "marker":I
    array-length v11, v4

    const/4 v12, 0x0

    move v13, v12

    :goto_0
    if-ge v13, v11, :cond_1

    aget-object v14, v4, v13

    .line 607
    .local v14, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v5, v14}, Lorg/mozilla/javascript/JavaAdapter;->appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;

    .line 606
    .end local v14    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 609
    :cond_1
    const-string v11, ")V"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 610
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v7, v11, v8}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 613
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 614
    const/4 v11, 0x3

    .line 615
    .local v11, "paramOffset":S
    array-length v13, v4

    :goto_1
    if-ge v12, v13, :cond_2

    aget-object v14, v4, v12

    .line 616
    .local v14, "parameter":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v0, v11, v14}, Lorg/mozilla/javascript/JavaAdapter;->generatePushParam(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I

    move-result v15

    add-int/2addr v15, v11

    int-to-short v11, v15

    .line 615
    .end local v14    # "parameter":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 618
    :cond_2
    move v3, v11

    .line 619
    invoke-virtual {v5, v8, v10}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 620
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v6, v2, v7, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 624
    .end local v5    # "sig":Ljava/lang/StringBuilder;
    .end local v10    # "marker":I
    .end local v11    # "paramOffset":S
    :goto_2
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 625
    const/16 v5, 0x2b

    invoke-virtual {v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 626
    const-string v6, "delegee"

    const/16 v7, 0xb5

    const-string v8, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v0, v7, v1, v6, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 629
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 630
    const/16 v6, 0x2c

    invoke-virtual {v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 631
    const-string v6, "factory"

    const-string v10, "Lorg/mozilla/javascript/ContextFactory;"

    invoke-virtual {v0, v7, v1, v6, v10}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 637
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 639
    invoke-virtual {v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 640
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 641
    const-string v5, "createAdapterWrapper"

    const-string v6, "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;"

    const/16 v9, 0xb8

    const-string v10, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {v0, v9, v10, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 648
    const-string v5, "self"

    invoke-virtual {v0, v7, v1, v5, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    const/16 v5, 0xb1

    invoke-virtual {v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 651
    invoke-virtual {v0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 652
    return-void
.end method

.method private static generateEmptyCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;
    .param p3, "scriptClassName"    # Ljava/lang/String;

    .line 692
    const-string v0, "<init>"

    const-string v1, "()V"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 695
    const/16 v3, 0x2a

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 696
    const/16 v4, 0xb7

    invoke-virtual {p0, v4, p2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 699
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 700
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 701
    const-string v2, "factory"

    const-string v5, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v6, 0xb5

    invoke-virtual {p0, v6, p1, v2, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 708
    const/16 v2, 0xbb

    invoke-virtual {p0, v2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 709
    const/16 v2, 0x59

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 710
    invoke-virtual {p0, v4, p3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 713
    const-string v0, "runScript"

    const-string v1, "(Lorg/mozilla/javascript/Script;)Lorg/mozilla/javascript/Scriptable;"

    const/16 v2, 0xb8

    const-string v4, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {p0, v2, v4, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 721
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 722
    const/16 v0, 0x2b

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 723
    const-string v1, "delegee"

    const-string v5, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {p0, v6, p1, v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 725
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 727
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 728
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 729
    const-string v0, "createAdapterWrapper"

    const-string v1, "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {p0, v2, v4, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    const-string v0, "self"

    invoke-virtual {p0, v6, p1, v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 738
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 739
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 740
    return-void
.end method

.method private static generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V
    .locals 16
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "genName"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p5, "convertResult"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;Z)V"
        }
    .end annotation

    .line 907
    .local p3, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p4, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 908
    .local v5, "sb":Ljava/lang/StringBuilder;
    invoke-static {v3, v4, v5}, Lorg/mozilla/javascript/JavaAdapter;->appendMethodSignature([Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/StringBuilder;)I

    move-result v6

    .line 909
    .local v6, "paramsEnd":I
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 910
    .local v7, "methodSignature":Ljava/lang/String;
    const/4 v8, 0x1

    invoke-virtual {v0, v2, v7, v8}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 915
    const/16 v9, 0x2a

    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 916
    const-string v10, "factory"

    const-string v11, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v12, 0xb4

    invoke-virtual {v0, v12, v1, v10, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 920
    const-string v10, "self"

    const-string v11, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v0, v12, v1, v10, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 923
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 924
    const-string v9, "delegee"

    invoke-virtual {v0, v12, v1, v9, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    invoke-virtual {v0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 926
    const-string v9, "getFunction"

    const-string v10, "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;"

    const/16 v11, 0xb8

    const-string v12, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {v0, v11, v12, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 935
    array-length v9, v3

    invoke-static {v0, v3, v9}, Lorg/mozilla/javascript/JavaAdapter;->generatePushWrappedArgs(Lorg/mozilla/classfile/ClassFileWriter;[Ljava/lang/Class;I)V

    .line 938
    array-length v9, v3

    const/16 v10, 0x40

    if-gt v9, v10, :cond_2

    .line 944
    const-wide/16 v9, 0x0

    .line 945
    .local v9, "convertionMask":J
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    array-length v14, v3

    if-eq v13, v14, :cond_1

    .line 946
    aget-object v14, v3, v13

    invoke-virtual {v14}, Ljava/lang/Class;->isPrimitive()Z

    move-result v14

    if-nez v14, :cond_0

    .line 947
    shl-int v14, v8, v13

    int-to-long v14, v14

    or-long/2addr v9, v14

    .line 945
    :cond_0
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 950
    .end local v13    # "i":I
    :cond_1
    invoke-virtual {v0, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(J)V

    .line 954
    const-string v8, "callMethod"

    const-string v13, "(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;"

    invoke-virtual {v0, v11, v12, v8, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 965
    move/from16 v8, p5

    invoke-static {v0, v4, v8}, Lorg/mozilla/javascript/JavaAdapter;->generateReturnResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;Z)V

    .line 967
    int-to-short v11, v6

    invoke-virtual {v0, v11}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 968
    return-void

    .line 941
    .end local v9    # "convertionMask":J
    :cond_2
    move/from16 v8, p5

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    const-string v10, "JavaAdapter can not subclass methods with more then 64 arguments."

    invoke-static {v10, v9}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v9

    throw v9
.end method

.method private static generatePopResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;)V
    .locals 2
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1009
    .local p1, "retType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1010
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1011
    .local v0, "typeName":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    .line 1020
    :sswitch_0
    const/16 v1, 0xad

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1021
    goto :goto_0

    .line 1023
    :sswitch_1
    const/16 v1, 0xae

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1024
    goto :goto_0

    .line 1026
    :sswitch_2
    const/16 v1, 0xaf

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_0

    .line 1017
    :sswitch_3
    const/16 v1, 0xac

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1018
    nop

    .line 1029
    .end local v0    # "typeName":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 1030
    :cond_0
    const/16 v0, 0xb0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1032
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x63 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
        0x7a -> :sswitch_3
    .end sparse-switch
.end method

.method private static generatePushParam(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "paramOffset"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "I",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 975
    .local p2, "paramType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 976
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 977
    return v1

    .line 979
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 980
    .local v0, "typeName":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x2

    sparse-switch v2, :sswitch_data_0

    .line 1001
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 991
    :sswitch_0
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLLoad(I)V

    .line 992
    return v3

    .line 995
    :sswitch_1
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addFLoad(I)V

    .line 996
    return v1

    .line 998
    :sswitch_2
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addDLoad(I)V

    .line 999
    return v3

    .line 987
    :sswitch_3
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 988
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x63 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
        0x7a -> :sswitch_3
    .end sparse-switch
.end method

.method static generatePushWrappedArgs(Lorg/mozilla/classfile/ClassFileWriter;[Ljava/lang/Class;I)V
    .locals 3
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "arrayLength"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "[",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 748
    .local p1, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 749
    const/16 v0, 0xbd

    const-string v1, "java/lang/Object"

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 750
    const/4 v0, 0x1

    .line 751
    .local v0, "paramOffset":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-eq v1, v2, :cond_0

    .line 752
    const/16 v2, 0x59

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 753
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 754
    aget-object v2, p1, v1

    invoke-static {p0, v0, v2}, Lorg/mozilla/javascript/JavaAdapter;->generateWrapArg(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I

    move-result v2

    add-int/2addr v0, v2

    .line 755
    const/16 v2, 0x53

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 751
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 757
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method static generateReturnResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;Z)V
    .locals 5
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "callConvertResult"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/Class<",
            "*>;Z)V"
        }
    .end annotation

    .line 824
    .local p1, "retType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    .line 825
    const/16 v0, 0x57

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 826
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto/16 :goto_1

    .line 828
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v1, 0xac

    const-string v2, "org/mozilla/javascript/Context"

    const/16 v3, 0xb8

    if-ne p1, v0, :cond_1

    .line 829
    const-string v0, "toBoolean"

    const-string v4, "(Ljava/lang/Object;)Z"

    invoke-virtual {p0, v3, v2, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 834
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto/16 :goto_1

    .line 836
    :cond_1
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_2

    .line 840
    const-string v0, "toString"

    const-string v4, "(Ljava/lang/Object;)Ljava/lang/String;"

    invoke-virtual {p0, v3, v2, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 845
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 846
    const-string v0, "charAt"

    const-string v2, "(I)C"

    const/16 v3, 0xb6

    const-string v4, "java/lang/String"

    invoke-virtual {p0, v3, v4, v0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto/16 :goto_1

    .line 849
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 850
    const-string v0, "toNumber"

    const-string v4, "(Ljava/lang/Object;)D"

    invoke-virtual {p0, v3, v2, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 855
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 856
    .local v0, "typeName":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sparse-switch v2, :sswitch_data_0

    .line 875
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected return type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 864
    :sswitch_0
    const/16 v1, 0x8f

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 865
    const/16 v1, 0xad

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 866
    goto :goto_0

    .line 868
    :sswitch_1
    const/16 v1, 0x90

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 869
    const/16 v1, 0xae

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 870
    goto :goto_0

    .line 872
    :sswitch_2
    const/16 v1, 0xaf

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 873
    goto :goto_0

    .line 860
    :sswitch_3
    const/16 v2, 0x8e

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 861
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 862
    nop

    .line 878
    .end local v0    # "typeName":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 879
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 880
    .local v0, "retTypeStr":Ljava/lang/String;
    if-eqz p2, :cond_4

    .line 881
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(Ljava/lang/String;)V

    .line 882
    const-string v1, "forName"

    const-string v2, "(Ljava/lang/String;)Ljava/lang/Class;"

    const-string v4, "java/lang/Class"

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    const-string v1, "convertResult"

    const-string v2, "(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;"

    const-string v4, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 895
    :cond_4
    const/16 v1, 0xc0

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 896
    const/16 v1, 0xb0

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 898
    .end local v0    # "retTypeStr":Ljava/lang/String;
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
    .end sparse-switch
.end method

.method private static generateSerialCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;

    .line 656
    const-string v0, "(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V"

    const/4 v1, 0x1

    const-string v2, "<init>"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 665
    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 666
    const/16 v1, 0xb7

    const-string v3, "()V"

    invoke-virtual {p0, v1, p2, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 670
    const/16 v1, 0x2b

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 671
    const-string v1, "factory"

    const-string v2, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v3, 0xb5

    invoke-virtual {p0, v3, p1, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 678
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 679
    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 680
    const-string v1, "delegee"

    const-string v2, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {p0, v3, p1, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 682
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 683
    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 684
    const-string v0, "self"

    invoke-virtual {p0, v3, p1, v0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 687
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 688
    return-void
.end method

.method private static generateSuper(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 5
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "genName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "methodSignature"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1047
    .local p5, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p6, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "super$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p4, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1050
    const/16 v0, 0x19

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 1053
    const/4 v0, 0x1

    .line 1054
    .local v0, "paramOffset":I
    array-length v2, p5

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, p5, v1

    .line 1055
    .local v3, "parm":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0, v0, v3}, Lorg/mozilla/javascript/JavaAdapter;->generatePushParam(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I

    move-result v4

    add-int/2addr v0, v4

    .line 1054
    .end local v3    # "parm":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1059
    :cond_0
    const/16 v1, 0xb7

    invoke-virtual {p0, v1, p2, p3, p4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1062
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {p6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1063
    invoke-static {p0, p6}, Lorg/mozilla/javascript/JavaAdapter;->generatePopResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;)V

    goto :goto_1

    .line 1065
    :cond_1
    const/16 v1, 0xb1

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1067
    :goto_1
    add-int/lit8 v1, v0, 0x1

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 1068
    return-void
.end method

.method private static generateWrapArg(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I
    .locals 7
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "paramOffset"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "I",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 765
    .local p2, "argType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x1

    .line 766
    .local v0, "size":I
    invoke-virtual {p2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 767
    const/16 v1, 0x19

    invoke-virtual {p0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    goto/16 :goto_1

    .line 769
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v2, "<init>"

    const/16 v3, 0xb7

    const/16 v4, 0x59

    const/16 v5, 0xbb

    const/16 v6, 0x15

    if-ne p2, v1, :cond_1

    .line 771
    const-string v1, "java/lang/Boolean"

    invoke-virtual {p0, v5, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 772
    invoke-virtual {p0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 773
    invoke-virtual {p0, v6, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 774
    const-string v4, "(Z)V"

    invoke-virtual {p0, v3, v1, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 776
    :cond_1
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p2, v1, :cond_2

    .line 778
    invoke-virtual {p0, v6, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 779
    const-string v1, "valueOf"

    const-string v2, "(C)Ljava/lang/String;"

    const/16 v3, 0xb8

    const-string v4, "java/lang/String"

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 784
    :cond_2
    const-string v1, "java/lang/Double"

    invoke-virtual {p0, v5, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 785
    invoke-virtual {p0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 786
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 787
    .local v4, "typeName":Ljava/lang/String;
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto :goto_0

    .line 797
    :sswitch_0
    const/16 v5, 0x16

    invoke-virtual {p0, v5, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 798
    const/16 v5, 0x8a

    invoke-virtual {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 799
    const/4 v0, 0x2

    .line 800
    goto :goto_0

    .line 803
    :sswitch_1
    const/16 v5, 0x17

    invoke-virtual {p0, v5, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 804
    const/16 v5, 0x8d

    invoke-virtual {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 805
    goto :goto_0

    .line 807
    :sswitch_2
    const/16 v5, 0x18

    invoke-virtual {p0, v5, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 808
    const/4 v0, 0x2

    goto :goto_0

    .line 792
    :sswitch_3
    invoke-virtual {p0, v6, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 793
    const/16 v5, 0x87

    invoke-virtual {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 794
    nop

    .line 811
    :goto_0
    const-string v5, "(D)V"

    invoke-virtual {p0, v3, v1, v2, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    .end local v4    # "typeName":Ljava/lang/String;
    :goto_1
    return v0

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
    .end sparse-switch
.end method

.method private static getAdapterClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Class;
    .locals 8
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/mozilla/javascript/Scriptable;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 300
    .local p1, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {p0}, Lorg/mozilla/javascript/ClassCache;->get(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ClassCache;

    move-result-object v0

    .line 301
    .local v0, "cache":Lorg/mozilla/javascript/ClassCache;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->getInterfaceAdapterCacheMap()Ljava/util/Map;

    move-result-object v1

    .line 303
    .local v1, "generated":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;Ljava/lang/Class<*>;>;"
    invoke-static {p3}, Lorg/mozilla/javascript/JavaAdapter;->getObjectFunctionNames(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ObjToIntMap;

    move-result-object v2

    .line 305
    .local v2, "names":Lorg/mozilla/javascript/ObjToIntMap;
    new-instance v3, Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;

    invoke-direct {v3, p1, p2, v2}, Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;-><init>(Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/ObjToIntMap;)V

    .line 306
    .local v3, "sig":Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    .line 307
    .local v4, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v4, :cond_0

    .line 308
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "adapter"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->newClassSerialNumber()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 309
    .local v5, "adapterName":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-static {v2, v5, p1, p2, v6}, Lorg/mozilla/javascript/JavaAdapter;->createAdapterCode(Lorg/mozilla/javascript/ObjToIntMap;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/String;)[B

    move-result-object v6

    .line 311
    .local v6, "code":[B
    invoke-static {v5, v6}, Lorg/mozilla/javascript/JavaAdapter;->loadAdapterClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v4

    .line 312
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->isCachingEnabled()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 313
    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    .end local v5    # "adapterName":Ljava/lang/String;
    .end local v6    # "code":[B
    :cond_0
    return-object v4
.end method

.method public static getAdapterSelf(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "adapter"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 108
    .local p0, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v0, "self"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 109
    .local v0, "self":Ljava/lang/reflect/Field;
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static getArgsToConvert([Ljava/lang/Class;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)[I"
        }
    .end annotation

    .line 1117
    .local p0, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 1118
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-eq v1, v2, :cond_1

    .line 1119
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1118
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1121
    .end local v1    # "i":I
    :cond_1
    if-nez v0, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 1122
    :cond_2
    new-array v1, v0, [I

    .line 1123
    .local v1, "array":[I
    const/4 v0, 0x0

    .line 1124
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    array-length v3, p0

    if-eq v2, v3, :cond_4

    .line 1125
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-nez v3, :cond_3

    add-int/lit8 v3, v0, 0x1

    .end local v0    # "count":I
    .local v3, "count":I
    aput v2, v1, v0

    move v0, v3

    .line 1124
    .end local v3    # "count":I
    .restart local v0    # "count":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1127
    .end local v2    # "i":I
    :cond_4
    return-object v1
.end method

.method public static getFunction(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "functionName"    # Ljava/lang/String;

    .line 510
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 511
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    .line 517
    const/4 v1, 0x0

    return-object v1

    .line 519
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_1

    .line 521
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Function;

    return-object v1

    .line 519
    :cond_1
    invoke-static {v0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private static getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;
    .locals 2
    .param p0, "method"    # Ljava/lang/reflect/Method;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1072
    .local p1, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1073
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lorg/mozilla/javascript/JavaAdapter;->appendMethodSignature([Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/StringBuilder;)I

    .line 1074
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static getObjectFunctionNames(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ObjToIntMap;
    .locals 7
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 280
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getPropertyIds(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v0

    .line 281
    .local v0, "ids":[Ljava/lang/Object;
    new-instance v1, Lorg/mozilla/javascript/ObjToIntMap;

    array-length v2, v0

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    .line 282
    .local v1, "map":Lorg/mozilla/javascript/ObjToIntMap;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-eq v2, v3, :cond_3

    .line 283
    aget-object v3, v0, v2

    instance-of v3, v3, Ljava/lang/String;

    if-nez v3, :cond_0

    goto :goto_1

    .line 284
    :cond_0
    aget-object v3, v0, v2

    check-cast v3, Ljava/lang/String;

    .line 285
    .local v3, "id":Ljava/lang/String;
    invoke-static {p0, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 286
    .local v4, "value":Ljava/lang/Object;
    instance-of v5, v4, Lorg/mozilla/javascript/Function;

    if-eqz v5, :cond_2

    .line 287
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/Function;

    .line 288
    .local v5, "f":Lorg/mozilla/javascript/Function;
    const-string v6, "length"

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v6

    .line 289
    .local v6, "length":I
    if-gez v6, :cond_1

    .line 290
    const/4 v6, 0x0

    .line 292
    :cond_1
    invoke-virtual {v1, v3, v6}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 282
    .end local v3    # "id":Ljava/lang/String;
    .end local v4    # "value":Ljava/lang/Object;
    .end local v5    # "f":Lorg/mozilla/javascript/Function;
    .end local v6    # "length":I
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 295
    .end local v2    # "i":I
    :cond_3
    return-object v1
.end method

.method static getOverridableMethods(Ljava/lang/Class;)[Ljava/lang/reflect/Method;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)[",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 448
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 449
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/reflect/Method;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 454
    .local v1, "skip":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    move-object v2, p0

    .local v2, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v2, :cond_0

    .line 455
    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/JavaAdapter;->appendOverridableMethods(Ljava/lang/Class;Ljava/util/ArrayList;Ljava/util/HashSet;)V

    .line 454
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_0

    .line 457
    .end local v2    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_0
    move-object v2, p0

    .restart local v2    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_1
    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 458
    invoke-virtual {v2}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v4

    array-length v5, v4

    :goto_2
    if-ge v3, v5, :cond_1

    aget-object v6, v4, v3

    .local v6, "intf":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v6, v0, v1}, Lorg/mozilla/javascript/JavaAdapter;->appendOverridableMethods(Ljava/lang/Class;Ljava/util/ArrayList;Ljava/util/HashSet;)V

    .end local v6    # "intf":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 457
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_1

    .line 460
    .end local v2    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2
    new-array v2, v3, [Ljava/lang/reflect/Method;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/reflect/Method;

    return-object v2
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 69
    new-instance v1, Lorg/mozilla/javascript/JavaAdapter;

    invoke-direct {v1}, Lorg/mozilla/javascript/JavaAdapter;-><init>()V

    .line 70
    .local v1, "obj":Lorg/mozilla/javascript/JavaAdapter;
    new-instance v7, Lorg/mozilla/javascript/IdFunctionObject;

    sget-object v2, Lorg/mozilla/javascript/JavaAdapter;->FTAG:Ljava/lang/Object;

    const-string v4, "JavaAdapter"

    const/4 v5, 0x1

    const/4 v3, 0x1

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/IdFunctionObject;-><init>(Lorg/mozilla/javascript/IdFunctionCall;Ljava/lang/Object;ILjava/lang/String;ILorg/mozilla/javascript/Scriptable;)V

    .line 72
    .local v0, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/IdFunctionObject;->markAsConstructor(Lorg/mozilla/javascript/Scriptable;)V

    .line 73
    if-eqz p2, :cond_0

    .line 74
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->sealObject()V

    .line 76
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->exportAsScopeProperty()V

    .line 77
    return-void
.end method

.method static js_createAdapter(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 113
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    array-length v3, v2

    .line 114
    .local v3, "N":I
    const/4 v0, 0x0

    if-eqz v3, :cond_b

    .line 125
    const/4 v4, 0x0

    .local v4, "classCount":I
    :goto_0
    add-int/lit8 v5, v3, -0x1

    if-ge v4, v5, :cond_2

    .line 126
    aget-object v5, v2, v4

    .line 131
    .local v5, "arg":Ljava/lang/Object;
    instance-of v6, v5, Lorg/mozilla/javascript/NativeObject;

    if-eqz v6, :cond_0

    .line 132
    goto :goto_1

    .line 134
    :cond_0
    instance-of v6, v5, Lorg/mozilla/javascript/NativeJavaClass;

    if-eqz v6, :cond_1

    .line 125
    .end local v5    # "arg":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 135
    .restart local v5    # "arg":Ljava/lang/Object;
    :cond_1
    nop

    .line 137
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 138
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 135
    const-string v6, "msg.not.java.class.arg"

    invoke-static {v6, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 141
    .end local v5    # "arg":Ljava/lang/Object;
    :cond_2
    :goto_1
    const/4 v5, 0x0

    .line 142
    .local v5, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v6, v4, [Ljava/lang/Class;

    .line 143
    .local v6, "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v7, 0x0

    .line 144
    .local v7, "interfaceCount":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    if-ge v8, v4, :cond_5

    .line 145
    aget-object v9, v2, v8

    check-cast v9, Lorg/mozilla/javascript/NativeJavaClass;

    invoke-virtual {v9}, Lorg/mozilla/javascript/NativeJavaClass;->getClassObject()Ljava/lang/Class;

    move-result-object v9

    .line 146
    .local v9, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v9}, Ljava/lang/Class;->isInterface()Z

    move-result v10

    if-nez v10, :cond_4

    .line 147
    if-nez v5, :cond_3

    .line 151
    move-object v5, v9

    goto :goto_3

    .line 148
    :cond_3
    nop

    .line 149
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    filled-new-array {v0, v10}, [Ljava/lang/Object;

    move-result-object v0

    .line 148
    const-string v10, "msg.only.one.super"

    invoke-static {v10, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 153
    :cond_4
    add-int/lit8 v10, v7, 0x1

    .end local v7    # "interfaceCount":I
    .local v10, "interfaceCount":I
    aput-object v9, v6, v7

    move v7, v10

    .line 144
    .end local v9    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v10    # "interfaceCount":I
    .restart local v7    # "interfaceCount":I
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 157
    .end local v8    # "i":I
    :cond_5
    if-nez v5, :cond_6

    .line 158
    sget-object v5, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    .line 161
    :cond_6
    new-array v8, v7, [Ljava/lang/Class;

    .line 162
    .local v8, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {v6, v0, v8, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 164
    aget-object v9, v2, v4

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    .line 166
    .local v9, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v1, v5, v8, v9}, Lorg/mozilla/javascript/JavaAdapter;->getAdapterClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Class;

    move-result-object v10

    .line 169
    .local v10, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sub-int v11, v3, v4

    const/4 v12, 0x1

    sub-int/2addr v11, v12

    .line 171
    .local v11, "argsCount":I
    const/4 v13, 0x2

    if-lez v11, :cond_8

    .line 175
    add-int/lit8 v14, v11, 0x2

    :try_start_0
    new-array v14, v14, [Ljava/lang/Object;

    .line 176
    .local v14, "ctorArgs":[Ljava/lang/Object;
    aput-object v9, v14, v0

    .line 177
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v0

    aput-object v0, v14, v12

    .line 178
    add-int/lit8 v0, v4, 0x1

    invoke-static {v2, v0, v14, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    new-instance v0, Lorg/mozilla/javascript/NativeJavaClass;

    invoke-direct {v0, v1, v10, v12}, Lorg/mozilla/javascript/NativeJavaClass;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V

    .line 181
    .local v0, "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    iget-object v12, v0, Lorg/mozilla/javascript/NativeJavaClass;->members:Lorg/mozilla/javascript/JavaMembers;

    iget-object v12, v12, Lorg/mozilla/javascript/JavaMembers;->ctors:Lorg/mozilla/javascript/NativeJavaMethod;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 182
    .local v12, "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    move-object/from16 v15, p0

    :try_start_1
    invoke-virtual {v12, v15, v14}, Lorg/mozilla/javascript/NativeJavaMethod;->findCachedFunction(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)I

    move-result v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 183
    .local v13, "index":I
    if-ltz v13, :cond_7

    .line 190
    move-object/from16 v16, v0

    .end local v0    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .local v16, "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    :try_start_2
    iget-object v0, v12, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v0, v0, v13

    invoke-static {v14, v0}, Lorg/mozilla/javascript/NativeJavaClass;->constructInternal([Ljava/lang/Object;Lorg/mozilla/javascript/MemberBox;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 191
    .end local v12    # "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v13    # "index":I
    .end local v14    # "ctorArgs":[Ljava/lang/Object;
    .end local v16    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .local v0, "adapter":Ljava/lang/Object;
    move/from16 v17, v3

    goto :goto_5

    .line 211
    .end local v0    # "adapter":Ljava/lang/Object;
    :catch_0
    move-exception v0

    move/from16 v17, v3

    goto :goto_6

    .line 184
    .local v0, "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .restart local v12    # "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    .restart local v13    # "index":I
    .restart local v14    # "ctorArgs":[Ljava/lang/Object;
    :cond_7
    move-object/from16 v16, v0

    .end local v0    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .restart local v16    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    :try_start_3
    invoke-static/range {p2 .. p2}, Lorg/mozilla/javascript/NativeJavaMethod;->scriptSignature([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 185
    .local v0, "sig":Ljava/lang/String;
    const-string v2, "msg.no.java.ctor"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 186
    move/from16 v17, v3

    .end local v3    # "N":I
    .local v17, "N":I
    :try_start_4
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v3

    .line 185
    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    .end local v4    # "classCount":I
    .end local v5    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v6    # "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v7    # "interfaceCount":I
    .end local v8    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v9    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v11    # "argsCount":I
    .end local v17    # "N":I
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "args":[Ljava/lang/Object;
    throw v2

    .line 211
    .end local v0    # "sig":Ljava/lang/String;
    .end local v12    # "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v13    # "index":I
    .end local v14    # "ctorArgs":[Ljava/lang/Object;
    .end local v16    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .restart local v3    # "N":I
    .restart local v4    # "classCount":I
    .restart local v5    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v6    # "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v7    # "interfaceCount":I
    .restart local v8    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v9    # "obj":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v11    # "argsCount":I
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "args":[Ljava/lang/Object;
    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    move-object/from16 v15, p0

    :goto_4
    move/from16 v17, v3

    .end local v3    # "N":I
    .restart local v17    # "N":I
    goto :goto_6

    .line 192
    .end local v17    # "N":I
    .restart local v3    # "N":I
    :cond_8
    move-object/from16 v15, p0

    move/from16 v17, v3

    .end local v3    # "N":I
    .restart local v17    # "N":I
    new-array v2, v13, [Ljava/lang/Class;

    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    aput-object v3, v2, v0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ContextFactoryClass:Ljava/lang/Class;

    aput-object v0, v2, v12

    move-object v0, v2

    .line 195
    .local v0, "ctorParms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v2

    filled-new-array {v9, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 196
    .local v2, "ctorArgs":[Ljava/lang/Object;
    invoke-virtual {v10, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    .line 199
    .end local v2    # "ctorArgs":[Ljava/lang/Object;
    .local v0, "adapter":Ljava/lang/Object;
    :goto_5
    invoke-static {v10, v0}, Lorg/mozilla/javascript/JavaAdapter;->getAdapterSelf(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 201
    .local v2, "self":Ljava/lang/Object;
    instance-of v3, v2, Lorg/mozilla/javascript/Wrapper;

    if-eqz v3, :cond_a

    .line 202
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v3}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v3

    .line 203
    .local v3, "unwrapped":Ljava/lang/Object;
    instance-of v12, v3, Lorg/mozilla/javascript/Scriptable;

    if-eqz v12, :cond_a

    .line 204
    instance-of v12, v3, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v12, :cond_9

    .line 205
    move-object v12, v3

    check-cast v12, Lorg/mozilla/javascript/ScriptableObject;

    invoke-static {v12, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 207
    :cond_9
    return-object v3

    .line 210
    .end local v3    # "unwrapped":Ljava/lang/Object;
    :cond_a
    return-object v2

    .line 211
    .end local v0    # "adapter":Ljava/lang/Object;
    .end local v2    # "self":Ljava/lang/Object;
    :catch_3
    move-exception v0

    .line 212
    .local v0, "ex":Ljava/lang/Exception;
    :goto_6
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 115
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v4    # "classCount":I
    .end local v5    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v6    # "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v7    # "interfaceCount":I
    .end local v8    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v9    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v11    # "argsCount":I
    .end local v17    # "N":I
    .local v3, "N":I
    :cond_b
    const-string v2, "msg.adapter.zero.args"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method static synthetic lambda$callMethod$0(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;JLorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 7
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/Function;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "argsToWrap"    # J
    .param p6, "cx2"    # Lorg/mozilla/javascript/Context;

    .line 551
    move-object v0, p6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/JavaAdapter;->doCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$runScript$1(Lorg/mozilla/javascript/Script;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 1
    .param p0, "script"    # Lorg/mozilla/javascript/Script;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 577
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->getGlobal(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 578
    .local v0, "global":Lorg/mozilla/javascript/ScriptableObject;
    invoke-interface {p0, p1, v0}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    .line 579
    return-object v0
.end method

.method static loadAdapterClass(Ljava/lang/String;[B)Ljava/lang/Class;
    .locals 4
    .param p0, "className"    # Ljava/lang/String;
    .param p1, "classBytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 488
    invoke-static {}, Lorg/mozilla/javascript/SecurityController;->getStaticSecurityDomainClass()Ljava/lang/Class;

    move-result-object v0

    .line 489
    .local v0, "domainClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v1, Ljava/security/CodeSource;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const-class v1, Ljava/security/ProtectionDomain;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 501
    :cond_0
    const/4 v1, 0x0

    .local v1, "staticDomain":Ljava/lang/Object;
    goto :goto_3

    .line 491
    .end local v1    # "staticDomain":Ljava/lang/Object;
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/javascript/SecurityUtilities;->getScriptProtectionDomain()Ljava/security/ProtectionDomain;

    move-result-object v1

    .line 492
    .local v1, "protectionDomain":Ljava/security/ProtectionDomain;
    if-nez v1, :cond_2

    .line 493
    const-class v3, Lorg/mozilla/javascript/JavaAdapter;

    invoke-virtual {v3}, Ljava/lang/Class;->getProtectionDomain()Ljava/security/ProtectionDomain;

    move-result-object v1

    .line 495
    :cond_2
    const-class v3, Ljava/security/CodeSource;

    if-ne v0, v3, :cond_4

    .line 496
    if-nez v1, :cond_3

    move-object v3, v2

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljava/security/ProtectionDomain;->getCodeSource()Ljava/security/CodeSource;

    move-result-object v3

    :goto_1
    move-object v1, v3

    .local v3, "staticDomain":Ljava/lang/Object;
    goto :goto_2

    .line 498
    .end local v3    # "staticDomain":Ljava/lang/Object;
    :cond_4
    move-object v3, v1

    .line 500
    .local v1, "staticDomain":Ljava/lang/Object;
    :goto_2
    nop

    .line 503
    :goto_3
    invoke-static {v2, v1}, Lorg/mozilla/javascript/SecurityController;->createLoader(Ljava/lang/ClassLoader;Ljava/lang/Object;)Lorg/mozilla/javascript/GeneratedClassLoader;

    move-result-object v2

    .line 504
    .local v2, "loader":Lorg/mozilla/javascript/GeneratedClassLoader;
    invoke-interface {v2, p0, p1}, Lorg/mozilla/javascript/GeneratedClassLoader;->defineClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v3

    .line 505
    .local v3, "result":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {v2, v3}, Lorg/mozilla/javascript/GeneratedClassLoader;->linkClass(Ljava/lang/Class;)V

    .line 506
    return-object v3
.end method

.method public static readAdapterObject(Lorg/mozilla/javascript/Scriptable;Ljava/io/ObjectInputStream;)Ljava/lang/Object;
    .locals 11
    .param p0, "self"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 243
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 244
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_0

    .line 245
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v1

    .local v1, "factory":Lorg/mozilla/javascript/ContextFactory;
    goto :goto_0

    .line 247
    .end local v1    # "factory":Lorg/mozilla/javascript/ContextFactory;
    :cond_0
    const/4 v1, 0x0

    .line 250
    .restart local v1    # "factory":Lorg/mozilla/javascript/ContextFactory;
    :goto_0
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 252
    .local v2, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    check-cast v3, [Ljava/lang/String;

    .line 253
    .local v3, "interfaceNames":[Ljava/lang/String;
    array-length v4, v3

    new-array v4, v4, [Ljava/lang/Class;

    .line 255
    .local v4, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    array-length v6, v3

    if-ge v5, v6, :cond_1

    .line 256
    aget-object v6, v3, v5

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v4, v5

    .line 255
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 258
    .end local v5    # "i":I
    :cond_1
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/Scriptable;

    .line 260
    .local v5, "delegee":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v2, v4, v5}, Lorg/mozilla/javascript/JavaAdapter;->getAdapterClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Class;

    move-result-object v6

    .line 262
    .local v6, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    sget-object v9, Lorg/mozilla/javascript/ScriptRuntime;->ContextFactoryClass:Ljava/lang/Class;

    aput-object v9, v7, v8

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    const/4 v9, 0x1

    aput-object v8, v7, v9

    const/4 v8, 0x2

    sget-object v9, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    aput-object v9, v7, v8

    .line 267
    .local v7, "ctorParms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    filled-new-array {v1, v5, p0}, [Ljava/lang/Object;

    move-result-object v8

    .line 269
    .local v8, "ctorArgs":[Ljava/lang/Object;
    :try_start_0
    invoke-virtual {v6, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v9

    .line 273
    :catch_0
    move-exception v9

    goto :goto_3

    .line 272
    :catch_1
    move-exception v9

    goto :goto_2

    .line 271
    :catch_2
    move-exception v9

    goto :goto_2

    .line 270
    :catch_3
    move-exception v9

    .line 274
    :goto_2
    nop

    .line 276
    :goto_3
    new-instance v9, Ljava/lang/ClassNotFoundException;

    const-string v10, "adapter"

    invoke-direct {v9, v10}, Ljava/lang/ClassNotFoundException;-><init>(Ljava/lang/String;)V

    throw v9
.end method

.method public static runScript(Lorg/mozilla/javascript/Script;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "script"    # Lorg/mozilla/javascript/Script;

    .line 574
    invoke-static {}, Lorg/mozilla/javascript/ContextFactory;->getGlobal()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v0

    new-instance v1, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/javascript/Script;)V

    .line 575
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 574
    return-object v0
.end method

.method public static writeAdapterObject(Ljava/lang/Object;Ljava/io/ObjectOutputStream;)V
    .locals 5
    .param p0, "javaObject"    # Ljava/lang/Object;
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 220
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 222
    invoke-virtual {v0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v1

    .line 223
    .local v1, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v2, v1

    new-array v2, v2, [Ljava/lang/String;

    .line 225
    .local v2, "interfaceNames":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 227
    .end local v3    # "i":I
    :cond_0
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 230
    :try_start_0
    const-string v3, "delegee"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 231
    .local v3, "delegee":Ljava/lang/Object;
    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 232
    return-void

    .line 234
    .end local v3    # "delegee":Ljava/lang/Object;
    :catch_0
    move-exception v3

    goto :goto_1

    .line 233
    :catch_1
    move-exception v3

    .line 235
    nop

    .line 236
    :goto_1
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3}, Ljava/io/IOException;-><init>()V

    throw v3
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 82
    sget-object v0, Lorg/mozilla/javascript/JavaAdapter;->FTAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 84
    invoke-static {p2, p3, p5}, Lorg/mozilla/javascript/JavaAdapter;->js_createAdapter(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 87
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->unknown()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method
