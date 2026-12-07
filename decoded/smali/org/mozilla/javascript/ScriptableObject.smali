.class public abstract Lorg/mozilla/javascript/ScriptableObject;
.super Ljava/lang/Object;
.source "ScriptableObject.java"

# interfaces
.implements Lorg/mozilla/javascript/Scriptable;
.implements Lorg/mozilla/javascript/SymbolScriptable;
.implements Ljava/io/Serializable;
.implements Lorg/mozilla/javascript/debug/DebuggableObject;
.implements Lorg/mozilla/javascript/ConstProperties;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/ScriptableObject$KeyComparator;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final CONST:I = 0xd

.field public static final DONTENUM:I = 0x2

.field public static final EMPTY:I = 0x0

.field private static final GET_ARRAY_LENGTH:Ljava/lang/reflect/Method;

.field private static final KEY_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final PERMANENT:I = 0x4

.field public static final READONLY:I = 0x1

.field public static final UNINITIALIZED_CONST:I = 0x8

.field private static final serialVersionUID:J = 0x2745afa870ac78baL


# instance fields
.field private volatile associatedValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private transient externalData:Lorg/mozilla/javascript/ExternalArrayData;

.field private isExtensible:Z

.field private isSealed:Z

.field private parentScopeObject:Lorg/mozilla/javascript/Scriptable;

.field private prototypeObject:Lorg/mozilla/javascript/Scriptable;

.field private transient slotMap:Lorg/mozilla/javascript/SlotMapContainer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 49
    nop

    .line 124
    :try_start_0
    const-class v0, Lorg/mozilla/javascript/ScriptableObject;

    const-string v1, "getExternalArrayLength"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/ScriptableObject;->GET_ARRAY_LENGTH:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    nop

    .line 2714
    new-instance v0, Lorg/mozilla/javascript/ScriptableObject$KeyComparator;

    invoke-direct {v0}, Lorg/mozilla/javascript/ScriptableObject$KeyComparator;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/ScriptableObject;->KEY_COMPARATOR:Ljava/util/Comparator;

    return-void

    .line 125
    :catch_0
    move-exception v0

    .line 126
    .local v0, "nsm":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>()V
    .locals 1

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    .line 118
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    .line 163
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    .line 164
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "prototype"    # Lorg/mozilla/javascript/Scriptable;

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    .line 118
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    .line 167
    if-eqz p1, :cond_0

    .line 169
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->parentScopeObject:Lorg/mozilla/javascript/Scriptable;

    .line 170
    iput-object p2, p0, Lorg/mozilla/javascript/ScriptableObject;->prototypeObject:Lorg/mozilla/javascript/Scriptable;

    .line 171
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    .line 172
    return-void

    .line 167
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method static buildClassCtor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Lorg/mozilla/javascript/BaseFunction;
    .locals 39
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z
    .param p3, "mapInheritance"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;ZZ)",
            "Lorg/mozilla/javascript/BaseFunction;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 1006
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/FunctionObject;->getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1007
    .local v3, "methods":[Ljava/lang/reflect/Method;
    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ge v6, v4, :cond_4

    aget-object v11, v3, v6

    .line 1008
    .local v11, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "init"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_0

    goto :goto_2

    .line 1009
    :cond_0
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    .line 1010
    .local v12, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v13, v12

    if-ne v13, v7, :cond_2

    aget-object v7, v12, v5

    sget-object v13, Lorg/mozilla/javascript/ScriptRuntime;->ContextClass:Ljava/lang/Class;

    if-ne v7, v13, :cond_2

    aget-object v7, v12, v10

    sget-object v13, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v7, v13, :cond_2

    aget-object v7, v12, v8

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_2

    .line 1014
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1015
    nop

    .line 1016
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v4

    if-eqz v1, :cond_1

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    filled-new-array {v4, v0, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 1018
    .local v4, "args":[Ljava/lang/Object;
    invoke-virtual {v11, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1019
    return-object v9

    .line 1021
    .end local v4    # "args":[Ljava/lang/Object;
    :cond_2
    array-length v7, v12

    if-ne v7, v10, :cond_3

    aget-object v7, v12, v5

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v7, v8, :cond_3

    .line 1023
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1024
    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v4

    .line 1025
    .restart local v4    # "args":[Ljava/lang/Object;
    invoke-virtual {v11, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1026
    return-object v9

    .line 1007
    .end local v4    # "args":[Ljava/lang/Object;
    .end local v11    # "method":Ljava/lang/reflect/Method;
    .end local v12    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1033
    :cond_4
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 1034
    .local v4, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    const/4 v6, 0x0

    .line 1035
    .local v6, "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    array-length v11, v4

    move v12, v5

    :goto_3
    if-ge v12, v11, :cond_6

    aget-object v13, v4, v12

    .line 1036
    .local v13, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {v13}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v14

    array-length v14, v14

    if-nez v14, :cond_5

    .line 1037
    move-object v6, v13

    .line 1038
    goto :goto_4

    .line 1035
    .end local v13    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    :cond_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 1041
    :cond_6
    :goto_4
    if-eqz v6, :cond_31

    .line 1045
    sget-object v11, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-virtual {v6, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/javascript/Scriptable;

    .line 1046
    .local v11, "proto":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v11}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v12

    .line 1049
    .local v12, "className":Ljava/lang/String;
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v13

    invoke-static {v13, v12}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 1050
    .local v13, "existing":Ljava/lang/Object;
    instance-of v14, v13, Lorg/mozilla/javascript/BaseFunction;

    if-eqz v14, :cond_8

    .line 1051
    move-object v14, v13

    check-cast v14, Lorg/mozilla/javascript/BaseFunction;

    invoke-virtual {v14}, Lorg/mozilla/javascript/BaseFunction;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v14

    .line 1052
    .local v14, "existingProto":Ljava/lang/Object;
    if-eqz v14, :cond_7

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    move-object/from16 v9, p1

    invoke-virtual {v9, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 1053
    move-object v5, v13

    check-cast v5, Lorg/mozilla/javascript/BaseFunction;

    return-object v5

    .line 1052
    :cond_7
    move-object/from16 v9, p1

    goto :goto_5

    .line 1050
    .end local v14    # "existingProto":Ljava/lang/Object;
    :cond_8
    move-object/from16 v9, p1

    .line 1059
    :cond_9
    :goto_5
    const/4 v14, 0x0

    .line 1060
    .local v14, "superProto":Lorg/mozilla/javascript/Scriptable;
    if-eqz v2, :cond_a

    .line 1061
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v15

    .line 1062
    .local v15, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<-TT;>;"
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    invoke-virtual {v7, v15}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 1063
    invoke-virtual {v15}, Ljava/lang/Class;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v7

    if-nez v7, :cond_a

    .line 1064
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptableObject;->extendsScriptable(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v7

    .line 1065
    .local v7, "superScriptable":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/javascript/Scriptable;>;"
    nop

    .line 1066
    invoke-static {v0, v7, v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;

    move-result-object v8

    .line 1068
    .local v8, "name":Ljava/lang/String;
    if-eqz v8, :cond_a

    .line 1069
    invoke-static {v0, v8}, Lorg/mozilla/javascript/ScriptableObject;->getClassPrototype(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 1073
    .end local v7    # "superScriptable":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/javascript/Scriptable;>;"
    .end local v8    # "name":Ljava/lang/String;
    .end local v15    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<-TT;>;"
    :cond_a
    if-nez v14, :cond_b

    .line 1074
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptableObject;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 1076
    :cond_b
    invoke-interface {v11, v14}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 1081
    const-string v7, "jsFunction_"

    .line 1082
    .local v7, "functionPrefix":Ljava/lang/String;
    const-string v8, "jsStaticFunction_"

    .line 1083
    .local v8, "staticFunctionPrefix":Ljava/lang/String;
    const-string v15, "jsGet_"

    .line 1084
    .local v15, "getterPrefix":Ljava/lang/String;
    const-string v16, "jsSet_"

    .line 1085
    .local v16, "setterPrefix":Ljava/lang/String;
    const-string v17, "jsConstructor"

    .line 1087
    .local v17, "ctorName":Ljava/lang/String;
    const-class v5, Lorg/mozilla/javascript/annotations/JSConstructor;

    invoke-static {v3, v5}, Lorg/mozilla/javascript/ScriptableObject;->findAnnotatedMember([Ljava/lang/reflect/AccessibleObject;Ljava/lang/Class;)Ljava/lang/reflect/Member;

    move-result-object v5

    .line 1088
    .local v5, "ctorMember":Ljava/lang/reflect/Member;
    if-nez v5, :cond_c

    .line 1089
    const-class v10, Lorg/mozilla/javascript/annotations/JSConstructor;

    invoke-static {v4, v10}, Lorg/mozilla/javascript/ScriptableObject;->findAnnotatedMember([Ljava/lang/reflect/AccessibleObject;Ljava/lang/Class;)Ljava/lang/reflect/Member;

    move-result-object v5

    .line 1091
    :cond_c
    const-string v10, "jsConstructor"

    if-nez v5, :cond_d

    .line 1092
    invoke-static {v3, v10}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 1094
    :cond_d
    if-nez v5, :cond_12

    .line 1095
    array-length v2, v4

    move-object/from16 v18, v5

    const/4 v5, 0x1

    .end local v5    # "ctorMember":Ljava/lang/reflect/Member;
    .local v18, "ctorMember":Ljava/lang/reflect/Member;
    if-ne v2, v5, :cond_e

    .line 1096
    const/4 v2, 0x0

    aget-object v5, v4, v2

    .end local v18    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v5    # "ctorMember":Ljava/lang/reflect/Member;
    goto :goto_6

    .line 1097
    .end local v5    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v18    # "ctorMember":Ljava/lang/reflect/Member;
    :cond_e
    const/4 v2, 0x0

    array-length v5, v4

    const/4 v2, 0x2

    if-ne v5, v2, :cond_10

    .line 1098
    const/4 v2, 0x0

    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v2

    array-length v2, v2

    if-nez v2, :cond_f

    const/4 v2, 0x1

    aget-object v5, v4, v2

    .end local v18    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v5    # "ctorMember":Ljava/lang/reflect/Member;
    goto :goto_6

    .line 1099
    .end local v5    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v18    # "ctorMember":Ljava/lang/reflect/Member;
    :cond_f
    const/4 v2, 0x1

    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v2

    array-length v2, v2

    if-nez v2, :cond_10

    const/4 v2, 0x0

    aget-object v5, v4, v2

    .end local v18    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v5    # "ctorMember":Ljava/lang/reflect/Member;
    goto :goto_6

    .line 1101
    .end local v5    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v18    # "ctorMember":Ljava/lang/reflect/Member;
    :cond_10
    move-object/from16 v5, v18

    .end local v18    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v5    # "ctorMember":Ljava/lang/reflect/Member;
    :goto_6
    if-eqz v5, :cond_11

    goto :goto_7

    .line 1102
    :cond_11
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v10, "msg.ctor.multiple.parms"

    invoke-static {v10, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 1094
    :cond_12
    move-object/from16 v18, v5

    .line 1106
    :goto_7
    new-instance v2, Lorg/mozilla/javascript/FunctionObject;

    invoke-direct {v2, v12, v5, v0}, Lorg/mozilla/javascript/FunctionObject;-><init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V

    .line 1107
    .local v2, "ctor":Lorg/mozilla/javascript/FunctionObject;
    invoke-virtual {v2}, Lorg/mozilla/javascript/FunctionObject;->isVarArgsMethod()Z

    move-result v18

    if-nez v18, :cond_30

    .line 1110
    move-object/from16 v18, v4

    .end local v4    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .local v18, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x7

    invoke-virtual {v2, v0, v11, v4}, Lorg/mozilla/javascript/FunctionObject;->initAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)V

    .line 1115
    const/4 v4, 0x0

    .line 1116
    .local v4, "finishInit":Ljava/lang/reflect/Method;
    new-instance v19, Ljava/util/HashSet;

    invoke-direct/range {v19 .. v19}, Ljava/util/HashSet;-><init>()V

    .local v19, "staticNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    new-instance v20, Ljava/util/HashSet;

    invoke-direct/range {v20 .. v20}, Ljava/util/HashSet;-><init>()V

    .line 1117
    .local v20, "instanceNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    move-object/from16 v21, v4

    .end local v4    # "finishInit":Ljava/lang/reflect/Method;
    .local v21, "finishInit":Ljava/lang/reflect/Method;
    array-length v4, v3

    move-object/from16 v22, v6

    const/4 v6, 0x0

    move-object/from16 v38, v21

    move-object/from16 v21, v7

    move-object/from16 v7, v38

    .end local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .local v7, "finishInit":Ljava/lang/reflect/Method;
    .local v21, "functionPrefix":Ljava/lang/String;
    .local v22, "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    :goto_8
    if-ge v6, v4, :cond_2d

    move/from16 v29, v4

    aget-object v4, v3, v6

    .line 1118
    .local v4, "method":Ljava/lang/reflect/Method;
    if-ne v4, v5, :cond_13

    .line 1119
    move-object/from16 v30, v8

    move-object/from16 v33, v10

    move-object/from16 v31, v12

    move-object/from16 v32, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 1121
    :cond_13
    move-object/from16 v30, v8

    .end local v8    # "staticFunctionPrefix":Ljava/lang/String;
    .local v30, "staticFunctionPrefix":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 1122
    .local v8, "name":Ljava/lang/String;
    const-string v9, "finishInit"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_14

    .line 1123
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 1124
    .local v9, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object/from16 v31, v12

    .end local v12    # "className":Ljava/lang/String;
    .local v31, "className":Ljava/lang/String;
    array-length v12, v9

    move-object/from16 v32, v13

    const/4 v13, 0x3

    .end local v13    # "existing":Ljava/lang/Object;
    .local v32, "existing":Ljava/lang/Object;
    if-ne v12, v13, :cond_15

    const/4 v12, 0x0

    aget-object v13, v9, v12

    sget-object v12, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v13, v12, :cond_15

    const/4 v12, 0x1

    aget-object v13, v9, v12

    const-class v12, Lorg/mozilla/javascript/FunctionObject;

    if-ne v13, v12, :cond_15

    const/4 v12, 0x2

    aget-object v13, v9, v12

    sget-object v12, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v13, v12, :cond_15

    .line 1128
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v12

    invoke-static {v12}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v12

    if-eqz v12, :cond_15

    .line 1129
    move-object v7, v4

    .line 1130
    move-object/from16 v33, v10

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 1122
    .end local v9    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v31    # "className":Ljava/lang/String;
    .end local v32    # "existing":Ljava/lang/Object;
    .restart local v12    # "className":Ljava/lang/String;
    .restart local v13    # "existing":Ljava/lang/Object;
    :cond_14
    move-object/from16 v31, v12

    move-object/from16 v32, v13

    .line 1134
    .end local v12    # "className":Ljava/lang/String;
    .end local v13    # "existing":Ljava/lang/Object;
    .restart local v31    # "className":Ljava/lang/String;
    .restart local v32    # "existing":Ljava/lang/Object;
    :cond_15
    const/16 v9, 0x24

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    const/4 v12, -0x1

    if-eq v9, v12, :cond_16

    move-object/from16 v33, v10

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 1135
    :cond_16
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    move-object/from16 v33, v10

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 1137
    :cond_17
    const/4 v9, 0x0

    .line 1138
    .local v9, "annotation":Ljava/lang/annotation/Annotation;
    const/4 v12, 0x0

    .line 1139
    .local v12, "prefix":Ljava/lang/String;
    const-class v13, Lorg/mozilla/javascript/annotations/JSFunction;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_18

    .line 1140
    const-class v13, Lorg/mozilla/javascript/annotations/JSFunction;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    goto :goto_9

    .line 1141
    :cond_18
    const-class v13, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_19

    .line 1142
    const-class v13, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    goto :goto_9

    .line 1143
    :cond_19
    const-class v13, Lorg/mozilla/javascript/annotations/JSGetter;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_1a

    .line 1144
    const-class v13, Lorg/mozilla/javascript/annotations/JSGetter;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    goto :goto_9

    .line 1145
    :cond_1a
    const-class v13, Lorg/mozilla/javascript/annotations/JSSetter;

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_1b

    .line 1146
    move-object/from16 v33, v10

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 1149
    :cond_1b
    :goto_9
    const-string v13, "jsGet_"

    move-object/from16 v33, v10

    const-string v10, "jsStaticFunction_"

    if-nez v9, :cond_1f

    .line 1150
    move-object/from16 v23, v12

    .end local v12    # "prefix":Ljava/lang/String;
    .local v23, "prefix":Ljava/lang/String;
    const-string v12, "jsFunction_"

    invoke-virtual {v8, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1c

    .line 1151
    const-string v12, "jsFunction_"

    .end local v23    # "prefix":Ljava/lang/String;
    .restart local v12    # "prefix":Ljava/lang/String;
    goto :goto_a

    .line 1152
    .end local v12    # "prefix":Ljava/lang/String;
    .restart local v23    # "prefix":Ljava/lang/String;
    :cond_1c
    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1d

    .line 1153
    const-string v12, "jsStaticFunction_"

    .end local v23    # "prefix":Ljava/lang/String;
    .restart local v12    # "prefix":Ljava/lang/String;
    goto :goto_a

    .line 1154
    .end local v12    # "prefix":Ljava/lang/String;
    .restart local v23    # "prefix":Ljava/lang/String;
    :cond_1d
    invoke-virtual {v8, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1e

    .line 1155
    const-string v12, "jsGet_"

    .end local v23    # "prefix":Ljava/lang/String;
    .restart local v12    # "prefix":Ljava/lang/String;
    goto :goto_a

    .line 1154
    .end local v12    # "prefix":Ljava/lang/String;
    .restart local v23    # "prefix":Ljava/lang/String;
    :cond_1e
    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/4 v9, 0x2

    goto/16 :goto_12

    .line 1149
    .end local v23    # "prefix":Ljava/lang/String;
    .restart local v12    # "prefix":Ljava/lang/String;
    :cond_1f
    move-object/from16 v23, v12

    .line 1163
    :goto_a
    move-object/from16 v34, v14

    .end local v14    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .local v34, "superProto":Lorg/mozilla/javascript/Scriptable;
    instance-of v14, v9, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    if-nez v14, :cond_21

    if-ne v12, v10, :cond_20

    goto :goto_b

    :cond_20
    const/4 v10, 0x0

    goto :goto_c

    :cond_21
    :goto_b
    const/4 v10, 0x1

    .line 1165
    .local v10, "isStatic":Z
    :goto_c
    if-eqz v10, :cond_22

    move-object/from16 v14, v19

    goto :goto_d

    :cond_22
    move-object/from16 v14, v20

    .line 1166
    .local v14, "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :goto_d
    move-object/from16 v35, v15

    .end local v15    # "getterPrefix":Ljava/lang/String;
    .local v35, "getterPrefix":Ljava/lang/String;
    invoke-static {v8, v12, v9}, Lorg/mozilla/javascript/ScriptableObject;->getPropertyName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/annotation/Annotation;)Ljava/lang/String;

    move-result-object v15

    .line 1167
    .local v15, "propName":Ljava/lang/String;
    invoke-virtual {v14, v15}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v23

    if-nez v23, :cond_2c

    .line 1170
    invoke-virtual {v14, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1171
    move-object v8, v15

    .line 1173
    move-object/from16 v36, v14

    .end local v14    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .local v36, "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    instance-of v14, v9, Lorg/mozilla/javascript/annotations/JSGetter;

    if-nez v14, :cond_28

    if-ne v12, v13, :cond_23

    move-object/from16 v37, v9

    const/4 v9, 0x2

    goto :goto_10

    .line 1187
    :cond_23
    if-eqz v10, :cond_25

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v13

    invoke-static {v13}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v13

    if-eqz v13, :cond_24

    goto :goto_e

    .line 1188
    :cond_24
    const-string v6, "jsStaticFunction must be used with static method."

    invoke-static {v6}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    throw v6

    .line 1192
    :cond_25
    :goto_e
    new-instance v13, Lorg/mozilla/javascript/FunctionObject;

    invoke-direct {v13, v8, v4, v11}, Lorg/mozilla/javascript/FunctionObject;-><init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V

    .line 1193
    .local v13, "f":Lorg/mozilla/javascript/FunctionObject;
    invoke-virtual {v13}, Lorg/mozilla/javascript/FunctionObject;->isVarArgsConstructor()Z

    move-result v14

    if-nez v14, :cond_27

    .line 1196
    if-eqz v10, :cond_26

    move-object v14, v2

    goto :goto_f

    :cond_26
    move-object v14, v11

    :goto_f
    move-object/from16 v37, v9

    const/4 v9, 0x2

    .end local v9    # "annotation":Ljava/lang/annotation/Annotation;
    .local v37, "annotation":Ljava/lang/annotation/Annotation;
    invoke-static {v14, v8, v13, v9}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1197
    if-eqz v1, :cond_2a

    .line 1198
    invoke-virtual {v13}, Lorg/mozilla/javascript/FunctionObject;->sealObject()V

    goto :goto_12

    .line 1194
    .end local v37    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v9    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_27
    move-object/from16 v37, v9

    .end local v9    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v37    # "annotation":Ljava/lang/annotation/Annotation;
    invoke-interface {v5}, Ljava/lang/reflect/Member;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v9, "msg.varargs.fun"

    invoke-static {v9, v6}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    throw v6

    .line 1173
    .end local v13    # "f":Lorg/mozilla/javascript/FunctionObject;
    .end local v37    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v9    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_28
    move-object/from16 v37, v9

    const/4 v9, 0x2

    .line 1174
    .end local v9    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v37    # "annotation":Ljava/lang/annotation/Annotation;
    :goto_10
    instance-of v13, v11, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v13, :cond_2b

    .line 1178
    const-string v13, "jsSet_"

    invoke-static {v3, v8, v13}, Lorg/mozilla/javascript/ScriptableObject;->findSetterMethod([Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v13

    .line 1179
    .local v13, "setter":Ljava/lang/reflect/Method;
    if-eqz v13, :cond_29

    const/4 v14, 0x0

    goto :goto_11

    :cond_29
    const/4 v14, 0x1

    :goto_11
    or-int/lit8 v14, v14, 0x6

    .line 1183
    .local v14, "attr":I
    move-object/from16 v23, v11

    check-cast v23, Lorg/mozilla/javascript/ScriptableObject;

    const/16 v25, 0x0

    move-object/from16 v24, v8

    move-object/from16 v26, v4

    move-object/from16 v27, v13

    move/from16 v28, v14

    invoke-virtual/range {v23 .. v28}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V

    .line 1184
    nop

    .line 1117
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v8    # "name":Ljava/lang/String;
    .end local v10    # "isStatic":Z
    .end local v12    # "prefix":Ljava/lang/String;
    .end local v13    # "setter":Ljava/lang/reflect/Method;
    .end local v14    # "attr":I
    .end local v15    # "propName":Ljava/lang/String;
    .end local v36    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v37    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_2a
    :goto_12
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v9, p1

    move/from16 v4, v29

    move-object/from16 v8, v30

    move-object/from16 v12, v31

    move-object/from16 v13, v32

    move-object/from16 v10, v33

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    goto/16 :goto_8

    .line 1175
    .restart local v4    # "method":Ljava/lang/reflect/Method;
    .restart local v8    # "name":Ljava/lang/String;
    .restart local v10    # "isStatic":Z
    .restart local v12    # "prefix":Ljava/lang/String;
    .restart local v15    # "propName":Ljava/lang/String;
    .restart local v36    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .restart local v37    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_2b
    nop

    .line 1176
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6, v8}, [Ljava/lang/Object;

    move-result-object v6

    .line 1175
    const-string v9, "msg.extend.scriptable"

    invoke-static {v9, v6}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    throw v6

    .line 1168
    .end local v36    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v37    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v9    # "annotation":Ljava/lang/annotation/Annotation;
    .local v14, "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :cond_2c
    move-object/from16 v37, v9

    .end local v9    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v37    # "annotation":Ljava/lang/annotation/Annotation;
    const-string v6, "duplicate.defineClass.name"

    filled-new-array {v8, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v6, v9}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    throw v6

    .line 1203
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v10    # "isStatic":Z
    .end local v30    # "staticFunctionPrefix":Ljava/lang/String;
    .end local v31    # "className":Ljava/lang/String;
    .end local v32    # "existing":Ljava/lang/Object;
    .end local v34    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .end local v35    # "getterPrefix":Ljava/lang/String;
    .end local v37    # "annotation":Ljava/lang/annotation/Annotation;
    .local v8, "staticFunctionPrefix":Ljava/lang/String;
    .local v12, "className":Ljava/lang/String;
    .local v13, "existing":Ljava/lang/Object;
    .local v14, "superProto":Lorg/mozilla/javascript/Scriptable;
    .local v15, "getterPrefix":Ljava/lang/String;
    :cond_2d
    move-object/from16 v30, v8

    move-object/from16 v31, v12

    move-object/from16 v32, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    .end local v8    # "staticFunctionPrefix":Ljava/lang/String;
    .end local v12    # "className":Ljava/lang/String;
    .end local v13    # "existing":Ljava/lang/Object;
    .end local v14    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .end local v15    # "getterPrefix":Ljava/lang/String;
    .restart local v30    # "staticFunctionPrefix":Ljava/lang/String;
    .restart local v31    # "className":Ljava/lang/String;
    .restart local v32    # "existing":Ljava/lang/Object;
    .restart local v34    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .restart local v35    # "getterPrefix":Ljava/lang/String;
    if-eqz v7, :cond_2e

    .line 1204
    filled-new-array {v0, v2, v11}, [Ljava/lang/Object;

    move-result-object v4

    .line 1205
    .local v4, "finishArgs":[Ljava/lang/Object;
    const/4 v6, 0x0

    invoke-virtual {v7, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1209
    .end local v4    # "finishArgs":[Ljava/lang/Object;
    :cond_2e
    if-eqz v1, :cond_2f

    .line 1210
    invoke-virtual {v2}, Lorg/mozilla/javascript/FunctionObject;->sealObject()V

    .line 1211
    instance-of v4, v11, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v4, :cond_2f

    .line 1212
    move-object v4, v11

    check-cast v4, Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v4}, Lorg/mozilla/javascript/ScriptableObject;->sealObject()V

    .line 1216
    :cond_2f
    return-object v2

    .line 1108
    .end local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v19    # "staticNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v20    # "instanceNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v21    # "functionPrefix":Ljava/lang/String;
    .end local v22    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v30    # "staticFunctionPrefix":Ljava/lang/String;
    .end local v31    # "className":Ljava/lang/String;
    .end local v32    # "existing":Ljava/lang/Object;
    .end local v34    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .end local v35    # "getterPrefix":Ljava/lang/String;
    .local v4, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .local v7, "functionPrefix":Ljava/lang/String;
    .restart local v8    # "staticFunctionPrefix":Ljava/lang/String;
    .restart local v12    # "className":Ljava/lang/String;
    .restart local v13    # "existing":Ljava/lang/Object;
    .restart local v14    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .restart local v15    # "getterPrefix":Ljava/lang/String;
    :cond_30
    move-object/from16 v18, v4

    move-object/from16 v22, v6

    .end local v4    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .restart local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v22    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-interface {v5}, Ljava/lang/reflect/Member;->getName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "msg.varargs.ctor"

    invoke-static {v6, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4

    .line 1042
    .end local v2    # "ctor":Lorg/mozilla/javascript/FunctionObject;
    .end local v5    # "ctorMember":Ljava/lang/reflect/Member;
    .end local v7    # "functionPrefix":Ljava/lang/String;
    .end local v8    # "staticFunctionPrefix":Ljava/lang/String;
    .end local v11    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v12    # "className":Ljava/lang/String;
    .end local v13    # "existing":Ljava/lang/Object;
    .end local v14    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .end local v15    # "getterPrefix":Ljava/lang/String;
    .end local v16    # "setterPrefix":Ljava/lang/String;
    .end local v17    # "ctorName":Ljava/lang/String;
    .end local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v22    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .restart local v4    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    :cond_31
    move-object/from16 v18, v4

    .end local v4    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v18    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "msg.zero.arg.ctor"

    invoke-static {v4, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2
.end method

.method protected static buildDataDescriptor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Lorg/mozilla/javascript/ScriptableObject;
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "attributes"    # I

    .line 132
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 133
    .local v0, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, p0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 134
    const-string v1, "value"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 135
    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Lorg/mozilla/javascript/ScriptableObject;->setCommonDescriptorProperties(IZ)V

    .line 136
    return-object v0
.end method

.method public static callMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2363
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2364
    .local v0, "funObj":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_1

    .line 2367
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Function;

    .line 2375
    .local v1, "fun":Lorg/mozilla/javascript/Function;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 2376
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    if-eqz p0, :cond_0

    .line 2377
    invoke-interface {v1, p0, v2, p1, p3}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 2379
    :cond_0
    const/4 v3, 0x0

    invoke-static {v3, v1, v2, p1, p3}, Lorg/mozilla/javascript/Context;->call(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 2365
    .end local v1    # "fun":Lorg/mozilla/javascript/Function;
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static callMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 2351
    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->callMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private checkNotSealed(Ljava/lang/Object;I)V
    .locals 3
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 2014
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isSealed()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2016
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 2017
    .local v0, "str":Ljava/lang/String;
    :goto_0
    const-string v1, "msg.modify.sealed"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method static checkValidAttributes(I)V
    .locals 3
    .param p0, "attributes"    # I

    .line 148
    const/16 v0, 0xf

    .line 149
    .local v0, "mask":I
    and-int/lit8 v1, p0, -0x10

    if-nez v1, :cond_0

    .line 152
    return-void

    .line 150
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;
    .locals 2
    .param p0, "initialSize"    # I

    .line 155
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 156
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 157
    new-instance v1, Lorg/mozilla/javascript/ThreadSafeSlotMapContainer;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/ThreadSafeSlotMapContainer;-><init>(I)V

    return-object v1

    .line 159
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/SlotMapContainer;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/SlotMapContainer;-><init>(I)V

    return-object v1
.end method

.method public static defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z
    .param p3, "mapInheritance"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;ZZ)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 996
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->buildClassCtor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Lorg/mozilla/javascript/BaseFunction;

    move-result-object v0

    .line 997
    .local v0, "ctor":Lorg/mozilla/javascript/BaseFunction;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 998
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/BaseFunction;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v1}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 999
    .local v1, "name":Ljava/lang/String;
    const/4 v2, 0x2

    invoke-static {p0, v1, v0, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1000
    return-object v1
.end method

.method public static defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)V
    .locals 1
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 944
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;

    .line 945
    return-void
.end method

.method public static defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V
    .locals 1
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 968
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;

    .line 969
    return-void
.end method

.method public static defineConstProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    .locals 2
    .param p0, "destination"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "propertyName"    # Ljava/lang/String;

    .line 1359
    instance-of v0, p0, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v0, :cond_0

    .line 1360
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ConstProperties;

    .line 1361
    .local v0, "cp":Lorg/mozilla/javascript/ConstProperties;
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/ConstProperties;->defineConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V

    .line 1362
    .end local v0    # "cp":Lorg/mozilla/javascript/ConstProperties;
    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/16 v1, 0xd

    invoke-static {p0, p1, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1363
    :goto_0
    return-void
.end method

.method public static defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V
    .locals 1
    .param p0, "destination"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 1329
    instance-of v0, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_0

    .line 1330
    invoke-interface {p0, p1, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1331
    return-void

    .line 1333
    :cond_0
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 1334
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1335
    return-void
.end method

.method public static deleteProperty(Lorg/mozilla/javascript/Scriptable;I)Z
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2290
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2291
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2292
    :cond_0
    invoke-interface {v0, p1}, Lorg/mozilla/javascript/Scriptable;->delete(I)V

    .line 2293
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    xor-int/2addr v1, v2

    return v1
.end method

.method public static deleteProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2272
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2273
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2274
    :cond_0
    invoke-interface {v0, p1}, Lorg/mozilla/javascript/Scriptable;->delete(Ljava/lang/String;)V

    .line 2275
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    xor-int/2addr v1, v2

    return v1
.end method

.method protected static ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 1841
    instance-of v0, p0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_0

    .line 1843
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    return-object v0

    .line 1842
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method protected static ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 1854
    instance-of v0, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v0, :cond_0

    .line 1855
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    return-object v0

    .line 1857
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/Delegator;

    if-eqz v0, :cond_1

    .line 1858
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/Delegator;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Delegator;->getDelegee()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    return-object v0

    .line 1860
    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method protected static ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 1847
    instance-of v0, p0, Lorg/mozilla/javascript/SymbolScriptable;

    if-eqz v0, :cond_0

    .line 1850
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/SymbolScriptable;

    return-object v0

    .line 1848
    :cond_0
    nop

    .line 1849
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1848
    const-string v1, "msg.object.not.symbolscriptable"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static extendsScriptable(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 1284
    .local p0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 1285
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static findAnnotatedMember([Ljava/lang/reflect/AccessibleObject;Ljava/lang/Class;)Ljava/lang/reflect/Member;
    .locals 4
    .param p0, "members"    # [Ljava/lang/reflect/AccessibleObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/reflect/AccessibleObject;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/annotation/Annotation;",
            ">;)",
            "Ljava/lang/reflect/Member;"
        }
    .end annotation

    .line 1221
    .local p1, "annotation":Ljava/lang/Class;, "Ljava/lang/Class<+Ljava/lang/annotation/Annotation;>;"
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 1222
    .local v2, "member":Ljava/lang/reflect/AccessibleObject;
    invoke-virtual {v2, p1}, Ljava/lang/reflect/AccessibleObject;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1223
    move-object v0, v2

    check-cast v0, Ljava/lang/reflect/Member;

    return-object v0

    .line 1221
    .end local v2    # "member":Ljava/lang/reflect/AccessibleObject;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1226
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static findSetterMethod([Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 8
    .param p0, "methods"    # [Ljava/lang/reflect/Method;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1231
    .local v0, "newStyleName":Ljava/lang/String;
    array-length v2, p0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 1232
    .local v4, "method":Ljava/lang/reflect/Method;
    const-class v5, Lorg/mozilla/javascript/annotations/JSSetter;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/annotations/JSSetter;

    .line 1233
    .local v5, "annotation":Lorg/mozilla/javascript/annotations/JSSetter;
    if-eqz v5, :cond_1

    .line 1234
    invoke-interface {v5}, Lorg/mozilla/javascript/annotations/JSSetter;->value()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 1235
    invoke-interface {v5}, Lorg/mozilla/javascript/annotations/JSSetter;->value()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1236
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1237
    :cond_0
    return-object v4

    .line 1231
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v5    # "annotation":Lorg/mozilla/javascript/annotations/JSSetter;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1241
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1242
    .local v2, "oldStyleName":Ljava/lang/String;
    array-length v3, p0

    :goto_1
    if-ge v1, v3, :cond_4

    aget-object v4, p0, v1

    .line 1243
    .restart local v4    # "method":Ljava/lang/reflect/Method;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1244
    return-object v4

    .line 1242
    .end local v4    # "method":Ljava/lang/reflect/Method;
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1247
    :cond_4
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getArrayPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 1911
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Array:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private getAttributeSlot(Ljava/lang/String;I)Lorg/mozilla/javascript/Slot;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I

    .line 2569
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2570
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_1

    .line 2571
    if-eqz p1, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 2572
    .local v1, "str":Ljava/lang/String;
    :goto_0
    const-string v2, "msg.prop.not.found"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 2574
    .end local v1    # "str":Ljava/lang/String;
    :cond_1
    return-object v0
.end method

.method private getAttributeSlot(Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Slot;
    .locals 3
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2578
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2579
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-eqz v0, :cond_0

    .line 2582
    return-object v0

    .line 2580
    :cond_0
    const-string v1, "msg.prop.not.found"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method static getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2392
    move-object v0, p0

    .line 2394
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2395
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2396
    if-nez v0, :cond_0

    .line 2397
    :goto_0
    return-object v0
.end method

.method static getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2383
    move-object v0, p0

    .line 2385
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2386
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2387
    if-nez v0, :cond_0

    .line 2388
    :goto_0
    return-object v0
.end method

.method private static getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2401
    move-object v0, p0

    .line 2403
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v1

    invoke-interface {v1, p1, p0}, Lorg/mozilla/javascript/SymbolScriptable;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2404
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2405
    if-nez v0, :cond_0

    .line 2406
    :goto_0
    return-object v0
.end method

.method public static getClassPrototype(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "className"    # Ljava/lang/String;

    .line 1927
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 1928
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1930
    .local v0, "ctor":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/BaseFunction;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1931
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/BaseFunction;

    invoke-virtual {v1}, Lorg/mozilla/javascript/BaseFunction;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v1

    .local v1, "proto":Ljava/lang/Object;
    goto :goto_0

    .line 1932
    .end local v1    # "proto":Ljava/lang/Object;
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_2

    .line 1933
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 1934
    .local v1, "ctorObj":Lorg/mozilla/javascript/Scriptable;
    const-string v3, "prototype"

    invoke-interface {v1, v3, v1}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 1935
    .local v1, "proto":Ljava/lang/Object;
    nop

    .line 1938
    :goto_0
    instance-of v3, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v3, :cond_1

    .line 1939
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    return-object v2

    .line 1941
    :cond_1
    return-object v2

    .line 1936
    .end local v1    # "proto":Ljava/lang/Object;
    :cond_2
    return-object v2
.end method

.method public static getDefaultValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 8
    .param p0, "object"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 770
    .local p1, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 771
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_a

    .line 773
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p1, v2, :cond_1

    .line 774
    if-nez v1, :cond_0

    move v3, v4

    :cond_0
    move v2, v3

    .local v2, "tryToString":Z
    goto :goto_1

    .line 776
    .end local v2    # "tryToString":Z
    :cond_1
    if-ne v1, v4, :cond_2

    move v3, v4

    :cond_2
    move v2, v3

    .line 780
    .restart local v2    # "tryToString":Z
    :goto_1
    if-eqz v2, :cond_3

    .line 781
    const-string v3, "toString"

    .local v3, "methodName":Ljava/lang/String;
    goto :goto_2

    .line 783
    .end local v3    # "methodName":Ljava/lang/String;
    :cond_3
    const-string v3, "valueOf"

    .line 785
    .restart local v3    # "methodName":Ljava/lang/String;
    :goto_2
    invoke-static {p0, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 786
    .local v4, "v":Ljava/lang/Object;
    instance-of v5, v4, Lorg/mozilla/javascript/Function;

    if-nez v5, :cond_4

    goto :goto_4

    .line 787
    :cond_4
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/Function;

    .line 788
    .local v5, "fun":Lorg/mozilla/javascript/Function;
    if-nez v0, :cond_5

    .line 789
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 791
    :cond_5
    invoke-interface {v5}, Lorg/mozilla/javascript/Function;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v5, v0, v6, p0, v7}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 792
    if-eqz v4, :cond_9

    .line 793
    instance-of v6, v4, Lorg/mozilla/javascript/Scriptable;

    if-nez v6, :cond_6

    .line 794
    return-object v4

    .line 796
    :cond_6
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-eq p1, v6, :cond_8

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->FunctionClass:Ljava/lang/Class;

    if-ne p1, v6, :cond_7

    goto :goto_3

    .line 800
    :cond_7
    if-eqz v2, :cond_9

    instance-of v6, v4, Lorg/mozilla/javascript/Wrapper;

    if-eqz v6, :cond_9

    .line 803
    move-object v6, v4

    check-cast v6, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v6}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v6

    .line 804
    .local v6, "u":Ljava/lang/Object;
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_9

    return-object v6

    .line 798
    .end local v6    # "u":Ljava/lang/Object;
    :cond_8
    :goto_3
    return-object v4

    .line 771
    .end local v2    # "tryToString":Z
    .end local v3    # "methodName":Ljava/lang/String;
    .end local v4    # "v":Ljava/lang/Object;
    .end local v5    # "fun":Lorg/mozilla/javascript/Function;
    :cond_9
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 809
    .end local v1    # "i":I
    :cond_a
    if-nez p1, :cond_b

    const-string v1, "undefined"

    goto :goto_5

    :cond_b
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 810
    .local v1, "arg":Ljava/lang/String;
    :goto_5
    const-string v2, "msg.default.value"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2
.end method

.method public static getFunctionPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 1902
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Function:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public static getGeneratorFunctionPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 1906
    nop

    .line 1907
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->GeneratorFunction:Lorg/mozilla/javascript/TopLevel$Builtins;

    .line 1906
    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public static getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 1893
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public static getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2098
    move-object v0, p0

    .line 2101
    .local v0, "start":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-interface {p0, p1, v0}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 2102
    .local v1, "result":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 2103
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2104
    if-nez p0, :cond_0

    .line 2105
    :goto_0
    return-object v1
.end method

.method public static getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2034
    move-object v0, p0

    .line 2037
    .local v0, "start":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-interface {p0, p1, v0}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 2038
    .local v1, "result":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 2039
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2040
    if-nez p0, :cond_0

    .line 2041
    :goto_0
    return-object v1
.end method

.method public static getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2046
    move-object v0, p0

    .line 2049
    .local v0, "start":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v1

    invoke-interface {v1, p1, v0}, Lorg/mozilla/javascript/SymbolScriptable;->get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 2050
    .local v1, "result":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 2051
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2052
    if-nez p0, :cond_0

    .line 2053
    :goto_0
    return-object v1
.end method

.method public static getPropertyIds(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;
    .locals 6
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 2307
    if-nez p0, :cond_0

    .line 2308
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    return-object v0

    .line 2310
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v0

    .line 2311
    .local v0, "result":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 2313
    .local v1, "map":Lorg/mozilla/javascript/ObjToIntMap;
    :goto_0
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2314
    if-nez p0, :cond_2

    .line 2315
    nop

    .line 2336
    if-eqz v1, :cond_1

    .line 2337
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjToIntMap;->getKeys()[Ljava/lang/Object;

    move-result-object v0

    .line 2339
    :cond_1
    return-object v0

    .line 2317
    :cond_2
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v2

    .line 2318
    .local v2, "ids":[Ljava/lang/Object;
    array-length v3, v2

    if-nez v3, :cond_3

    .line 2319
    goto :goto_0

    .line 2321
    :cond_3
    if-nez v1, :cond_6

    .line 2322
    array-length v3, v0

    if-nez v3, :cond_4

    .line 2323
    move-object v0, v2

    .line 2324
    goto :goto_0

    .line 2326
    :cond_4
    new-instance v3, Lorg/mozilla/javascript/ObjToIntMap;

    array-length v4, v0

    array-length v5, v2

    add-int/2addr v4, v5

    invoke-direct {v3, v4}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    move-object v1, v3

    .line 2327
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    array-length v4, v0

    if-eq v3, v4, :cond_5

    .line 2328
    aget-object v4, v0, v3

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ObjToIntMap;->intern(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2327
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2330
    .end local v3    # "i":I
    :cond_5
    const/4 v0, 0x0

    .line 2332
    :cond_6
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_2
    array-length v4, v2

    if-eq v3, v4, :cond_7

    .line 2333
    aget-object v4, v2, v3

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ObjToIntMap;->intern(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2332
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2335
    .end local v2    # "ids":[Ljava/lang/Object;
    .end local v3    # "i":I
    :cond_7
    goto :goto_0
.end method

.method private static getPropertyName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/annotation/Annotation;)Ljava/lang/String;
    .locals 4
    .param p0, "methodName"    # Ljava/lang/String;
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "annotation"    # Ljava/lang/annotation/Annotation;

    .line 1251
    if-eqz p1, :cond_0

    .line 1252
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1254
    :cond_0
    const/4 v0, 0x0

    .line 1255
    .local v0, "propName":Ljava/lang/String;
    instance-of v1, p2, Lorg/mozilla/javascript/annotations/JSGetter;

    if-eqz v1, :cond_3

    .line 1256
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/annotations/JSGetter;

    invoke-interface {v1}, Lorg/mozilla/javascript/annotations/JSGetter;->value()Ljava/lang/String;

    move-result-object v0

    .line 1257
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_5

    .line 1258
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_5

    const-string v1, "get"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1259
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1260
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1261
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 1262
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1263
    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1264
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1265
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1266
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1271
    :cond_3
    instance-of v1, p2, Lorg/mozilla/javascript/annotations/JSFunction;

    if-eqz v1, :cond_4

    .line 1272
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/annotations/JSFunction;

    invoke-interface {v1}, Lorg/mozilla/javascript/annotations/JSFunction;->value()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1273
    :cond_4
    instance-of v1, p2, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    if-eqz v1, :cond_5

    .line 1274
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    invoke-interface {v1}, Lorg/mozilla/javascript/annotations/JSStaticFunction;->value()Ljava/lang/String;

    move-result-object v0

    .line 1276
    :cond_5
    :goto_0
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7

    .line 1277
    :cond_6
    move-object v0, p0

    .line 1279
    :cond_7
    return-object v0
.end method

.method public static getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 1955
    nop

    :goto_0
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1956
    .local v0, "parent":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    .line 1957
    return-object p0

    .line 1959
    :cond_0
    move-object p0, v0

    .line 1960
    .end local v0    # "parent":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0
.end method

.method public static getTopScopeValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Ljava/lang/Object;

    .line 2432
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2434
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v0, :cond_1

    .line 2435
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 2436
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAssociatedValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2437
    .local v1, "value":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 2438
    return-object v1

    .line 2441
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v1    # "value":Ljava/lang/Object;
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2442
    if-nez p0, :cond_0

    .line 2443
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getTypedProperty(Lorg/mozilla/javascript/Scriptable;ILjava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p0, "s"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 2075
    .local p2, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v0

    .line 2076
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    .line 2077
    const/4 v0, 0x0

    .line 2079
    :cond_0
    invoke-static {v0, p2}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static getTypedProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p0, "s"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 2125
    .local p2, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2126
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    .line 2127
    const/4 v0, 0x0

    .line 2129
    :cond_0
    invoke-static {v0, p2}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static hasProperty(Lorg/mozilla/javascript/Scriptable;I)Z
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2182
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2146
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hasProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Z
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2187
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected static isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p0, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1827
    const-string v0, "get"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "set"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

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

.method protected static isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p0, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1817
    const-string v0, "value"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "writable"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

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

.method protected static isFalse(Ljava/lang/Object;)Z
    .locals 1
    .param p0, "value"    # Ljava/lang/Object;

    .line 1750
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected static isTrue(Ljava/lang/Object;)Z
    .locals 1
    .param p0, "value"    # Ljava/lang/Object;

    .line 1746
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private putConstImpl(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Z
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "value"    # Ljava/lang/Object;
    .param p5, "constFlag"    # I

    .line 2532
    if-eqz p5, :cond_7

    .line 2533
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2534
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 2535
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->isStrictMode()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 2536
    :cond_0
    const-string v2, "msg.not.extensible"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 2540
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    :cond_1
    :goto_0
    if-eq p0, p3, :cond_2

    .line 2541
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2542
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_3

    .line 2543
    return v1

    .line 2545
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4

    .line 2546
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2547
    .restart local v0    # "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_3

    .line 2548
    return v1

    .line 2565
    :cond_3
    invoke-virtual {v0, p4, p0, p3}, Lorg/mozilla/javascript/Slot;->setValue(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    return v1

    .line 2551
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_4
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 2553
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/16 v2, 0xd

    invoke-virtual {v0, p1, p2, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2554
    .restart local v0    # "slot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v2

    .line 2555
    .local v2, "attr":I
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_6

    .line 2557
    and-int/lit8 v3, v2, 0x8

    if-eqz v3, :cond_5

    .line 2558
    iput-object p4, v0, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 2560
    const/16 v3, 0x8

    if-eq p5, v3, :cond_5

    .line 2561
    and-int/lit8 v3, v2, -0x9

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 2563
    :cond_5
    return v1

    .line 2556
    :cond_6
    const-string v1, "msg.var.redecl"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 2532
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v2    # "attr":I
    :cond_7
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static putConstProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 2234
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2235
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2236
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ConstProperties;

    invoke-interface {v1, p1, p0, p2}, Lorg/mozilla/javascript/ConstProperties;->putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2237
    :cond_1
    return-void
.end method

.method private putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z
    .locals 6
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "value"    # Ljava/lang/Object;

    .line 2472
    invoke-static {}, Lorg/mozilla/javascript/Context;->isCurrentContextStrict()Z

    move-result v5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public static putProperty(Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)V
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 2255
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2256
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2257
    :cond_0
    invoke-interface {v0, p1, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2258
    return-void
.end method

.method public static putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 2206
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2207
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2208
    :cond_0
    invoke-interface {v0, p1, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2209
    return-void
.end method

.method public static putProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)V
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "value"    # Ljava/lang/Object;

    .line 2213
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2214
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2215
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v1

    invoke-interface {v1, p1, p0, p2}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2216
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 4
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2658
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2660
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    .line 2661
    .local v0, "tableSize":I
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    .line 2662
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 2663
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Slot;

    .line 2664
    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/SlotMapContainer;->add(Lorg/mozilla/javascript/Slot;)V

    .line 2662
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2666
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method public static redefineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Z)V
    .locals 4
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isConst"    # Z

    .line 2158
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2159
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    return-void

    .line 2160
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v1, :cond_2

    .line 2161
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ConstProperties;

    .line 2163
    .local v1, "cp":Lorg/mozilla/javascript/ConstProperties;
    invoke-interface {v1, p1}, Lorg/mozilla/javascript/ConstProperties;->isConst(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "msg.const.redecl"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 2165
    .end local v1    # "cp":Lorg/mozilla/javascript/ConstProperties;
    :cond_2
    :goto_0
    if-nez p2, :cond_3

    .line 2166
    return-void

    .line 2165
    :cond_3
    const-string v1, "msg.var.redecl"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 5
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2640
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 2641
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->readLock()J

    move-result-wide v0

    .line 2643
    .local v0, "stamp":J
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2}, Lorg/mozilla/javascript/SlotMapContainer;->dirtySize()I

    move-result v2

    .line 2644
    .local v2, "objectsCount":I
    if-nez v2, :cond_0

    .line 2645
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    goto :goto_1

    .line 2647
    :cond_0
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2648
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3}, Lorg/mozilla/javascript/SlotMapContainer;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/Slot;

    .line 2649
    .local v4, "slot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {p1, v4}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2650
    .end local v4    # "slot":Lorg/mozilla/javascript/Slot;
    goto :goto_0

    .line 2653
    .end local v2    # "objectsCount":I
    :cond_1
    :goto_1
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2654
    nop

    .line 2655
    return-void

    .line 2653
    :catchall_0
    move-exception v2

    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2654
    throw v2
.end method


# virtual methods
.method addLazilyInitializedValue(Ljava/lang/String;ILorg/mozilla/javascript/LazilyLoadedCtor;I)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "init"    # Lorg/mozilla/javascript/LazilyLoadedCtor;
    .param p4, "attributes"    # I

    .line 643
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 644
    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 645
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 647
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    instance-of v1, v0, Lorg/mozilla/javascript/LazyLoadSlot;

    if-eqz v1, :cond_2

    .line 648
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/LazyLoadSlot;

    .local v1, "lslot":Lorg/mozilla/javascript/LazyLoadSlot;
    goto :goto_1

    .line 650
    .end local v1    # "lslot":Lorg/mozilla/javascript/LazyLoadSlot;
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/LazyLoadSlot;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/LazyLoadSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 651
    .restart local v1    # "lslot":Lorg/mozilla/javascript/LazyLoadSlot;
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 654
    :goto_1
    invoke-virtual {v1, p4}, Lorg/mozilla/javascript/LazyLoadSlot;->setAttributes(I)V

    .line 655
    iput-object p3, v1, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 656
    return-void
.end method

.method protected applyDescriptorToAttributeBitset(ILorg/mozilla/javascript/ScriptableObject;)I
    .locals 4
    .param p1, "attributes"    # I
    .param p2, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1783
    const-string v0, "enumerable"

    invoke-static {p2, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1784
    .local v0, "enumerable":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    .line 1785
    nop

    .line 1786
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    and-int/lit8 v1, p1, -0x3

    goto :goto_0

    :cond_0
    or-int/lit8 v1, p1, 0x2

    :goto_0
    move p1, v1

    .line 1791
    :cond_1
    const-string v1, "writable"

    invoke-static {p2, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1792
    .local v1, "writable":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    .line 1793
    nop

    .line 1794
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    and-int/lit8 v2, p1, -0x2

    goto :goto_1

    :cond_2
    or-int/lit8 v2, p1, 0x1

    :goto_1
    move p1, v2

    .line 1799
    :cond_3
    const-string v2, "configurable"

    invoke-static {p2, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1800
    .local v2, "configurable":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v2, v3, :cond_5

    .line 1801
    nop

    .line 1802
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    and-int/lit8 v3, p1, -0x5

    goto :goto_2

    :cond_4
    or-int/lit8 v3, p1, 0x4

    :goto_2
    move p1, v3

    .line 1807
    :cond_5
    return p1
.end method

.method public final declared-synchronized associateValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    monitor-enter p0

    .line 2462
    if-eqz p2, :cond_1

    .line 2463
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->associatedValues:Ljava/util/Map;

    .line 2464
    .local v0, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    if-nez v0, :cond_0

    .line 2465
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    move-object v0, v1

    .line 2466
    iput-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->associatedValues:Ljava/util/Map;

    .line 2468
    .end local p0    # "this":Lorg/mozilla/javascript/ScriptableObject;
    :cond_0
    invoke-static {v0, p1, p2}, Lorg/mozilla/javascript/Kit;->initHash(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 2461
    .end local v0    # "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    .end local p1    # "key":Ljava/lang/Object;
    .end local p2    # "value":Ljava/lang/Object;
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 2462
    .restart local p1    # "key":Ljava/lang/Object;
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 2461
    .end local p1    # "key":Ljava/lang/Object;
    .end local p2    # "value":Ljava/lang/Object;
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public avoidObjectDetection()Z
    .locals 1

    .line 841
    const/4 v0, 0x0

    return v0
.end method

.method protected checkPropertyChange(Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 4
    .param p1, "id"    # Ljava/lang/Object;
    .param p2, "current"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1701
    if-nez p2, :cond_1

    .line 1702
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.not.extensible"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1704
    :cond_1
    const-string v0, "configurable"

    invoke-virtual {p2, v0, p2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptableObject;->isFalse(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1705
    invoke-static {p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1707
    const-string v0, "enumerable"

    invoke-virtual {p2, v0, p2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v1

    .line 1708
    invoke-static {p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v0

    if-ne v1, v0, :cond_a

    .line 1711
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    .line 1712
    .local v0, "isData":Z
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v1

    .line 1713
    .local v1, "isAccessor":Z
    if-nez v0, :cond_2

    if-nez v1, :cond_2

    goto/16 :goto_0

    .line 1715
    :cond_2
    if-eqz v0, :cond_5

    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1716
    const-string v2, "writable"

    invoke-virtual {p2, v2, p2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptableObject;->isFalse(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1717
    invoke-static {p3, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1722
    const-string v2, "value"

    invoke-static {p3, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v2, p2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/javascript/ScriptableObject;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_0

    .line 1723
    :cond_3
    const-string v2, "msg.change.value.with.writable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1718
    :cond_4
    const-string v2, "msg.change.writable.false.to.true.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1726
    :cond_5
    if-eqz v1, :cond_8

    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1727
    const-string v2, "set"

    invoke-static {p3, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v2, p2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/javascript/ScriptableObject;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1731
    const-string v2, "get"

    invoke-static {p3, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v2, p2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/javascript/ScriptableObject;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_0

    .line 1732
    :cond_6
    const-string v2, "msg.change.getter.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1728
    :cond_7
    const-string v2, "msg.change.setter.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1735
    :cond_8
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1736
    const-string v2, "msg.change.property.data.to.accessor.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1738
    :cond_9
    const-string v2, "msg.change.property.accessor.to.data.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1709
    .end local v0    # "isData":Z
    .end local v1    # "isAccessor":Z
    :cond_a
    const-string v0, "msg.change.enumerable.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1706
    :cond_b
    const-string v0, "msg.change.configurable.false.to.true"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1743
    :cond_c
    :goto_0
    return-void
.end method

.method protected checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 4
    .param p1, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1687
    const-string v0, "get"

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1688
    .local v0, "getter":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    instance-of v1, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1689
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1691
    :cond_1
    :goto_0
    const-string v1, "set"

    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1692
    .local v1, "setter":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    instance-of v2, v1, Lorg/mozilla/javascript/Callable;

    if-eqz v2, :cond_2

    goto :goto_1

    .line 1693
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1695
    :cond_3
    :goto_1
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    .line 1696
    :cond_4
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "msg.both.data.and.accessor.desc"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1698
    :cond_5
    :goto_2
    return-void
.end method

.method public defineConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 394
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/16 v5, 0x8

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putConstImpl(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 396
    :cond_0
    if-eq p2, p0, :cond_2

    .line 397
    instance-of v0, p2, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v0, :cond_1

    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ConstProperties;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/javascript/ConstProperties;->defineConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V

    .line 398
    :cond_1
    return-void

    .line 396
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public defineFunctionProperties([Ljava/lang/String;Ljava/lang/Class;I)V
    .locals 6
    .param p1, "names"    # [Ljava/lang/String;
    .param p3, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 1876
    .local p2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p2}, Lorg/mozilla/javascript/FunctionObject;->getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1877
    .local v0, "methods":[Ljava/lang/reflect/Method;
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 1878
    .local v3, "name":Ljava/lang/String;
    invoke-static {v0, v3}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 1879
    .local v4, "m":Ljava/lang/reflect/Method;
    if-eqz v4, :cond_0

    .line 1882
    new-instance v5, Lorg/mozilla/javascript/FunctionObject;

    invoke-direct {v5, v3, v4, p0}, Lorg/mozilla/javascript/FunctionObject;-><init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V

    .line 1883
    .local v5, "f":Lorg/mozilla/javascript/FunctionObject;
    invoke-virtual {p0, v3, v5, p3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1877
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "m":Ljava/lang/reflect/Method;
    .end local v5    # "f":Lorg/mozilla/javascript/FunctionObject;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1880
    .restart local v3    # "name":Ljava/lang/String;
    .restart local v4    # "m":Ljava/lang/reflect/Method;
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.method.not.found"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1885
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "m":Ljava/lang/reflect/Method;
    :cond_1
    return-void
.end method

.method public defineOwnProperties(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "props"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1549
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    .line 1550
    .local v0, "ids":[Ljava/lang/Object;
    array-length v1, v0

    new-array v1, v1, [Lorg/mozilla/javascript/ScriptableObject;

    .line 1551
    .local v1, "descs":[Lorg/mozilla/javascript/ScriptableObject;
    const/4 v2, 0x0

    .local v2, "i":I
    array-length v3, v0

    .local v3, "len":I
    :goto_0
    if-ge v2, v3, :cond_0

    .line 1552
    aget-object v4, v0, v2

    invoke-static {p2, v4, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectElem(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v4

    .line 1553
    .local v4, "descObj":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 1554
    .local v5, "desc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1555
    aput-object v5, v1, v2

    .line 1551
    .end local v4    # "descObj":Ljava/lang/Object;
    .end local v5    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1557
    .end local v2    # "i":I
    .end local v3    # "len":I
    :cond_0
    const/4 v2, 0x0

    .restart local v2    # "i":I
    array-length v3, v0

    .restart local v3    # "len":I
    :goto_1
    if-ge v2, v3, :cond_1

    .line 1558
    aget-object v4, v0, v2

    aget-object v5, v1, v2

    invoke-virtual {p0, p1, v4, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1557
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1560
    .end local v2    # "i":I
    .end local v3    # "len":I
    :cond_1
    return-void
.end method

.method public defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1570
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1571
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)V

    .line 1572
    return-void
.end method

.method protected defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)V
    .locals 10
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p4, "checkValid"    # Z

    .line 1587
    const/4 v0, 0x0

    .line 1588
    .local v0, "key":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1589
    .local v1, "index":I
    instance-of v2, p2, Lorg/mozilla/javascript/Symbol;

    if-eqz v2, :cond_0

    .line 1590
    move-object v0, p2

    goto :goto_0

    .line 1592
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v2

    .line 1593
    .local v2, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v3, v2, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v3, :cond_1

    .line 1594
    iget v1, v2, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    goto :goto_0

    .line 1596
    :cond_1
    iget-object v0, v2, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    .line 1600
    .end local v2    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v2

    .line 1601
    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    const/4 v3, 0x0

    if-nez v2, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    move v4, v3

    .line 1603
    .local v4, "isNew":Z
    :goto_1
    if-eqz p4, :cond_4

    .line 1604
    if-nez v2, :cond_3

    const/4 v5, 0x0

    goto :goto_2

    :cond_3
    invoke-virtual {v2, p1, p0}, Lorg/mozilla/javascript/Slot;->getPropertyDescriptor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 1605
    .local v5, "current":Lorg/mozilla/javascript/ScriptableObject;
    :goto_2
    invoke-virtual {p0, p2, v5, p3}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyChange(Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1608
    .end local v5    # "current":Lorg/mozilla/javascript/ScriptableObject;
    :cond_4
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v5

    .line 1611
    .local v5, "isAccessor":Z
    if-nez v2, :cond_5

    .line 1612
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6, v0, v1, v3}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v2

    .line 1613
    const/4 v3, 0x7

    invoke-virtual {p0, v3, p3}, Lorg/mozilla/javascript/ScriptableObject;->applyDescriptorToAttributeBitset(ILorg/mozilla/javascript/ScriptableObject;)I

    move-result v3

    .local v3, "attributes":I
    goto :goto_3

    .line 1615
    .end local v3    # "attributes":I
    :cond_5
    invoke-virtual {v2}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v3

    invoke-virtual {p0, v3, p3}, Lorg/mozilla/javascript/ScriptableObject;->applyDescriptorToAttributeBitset(ILorg/mozilla/javascript/ScriptableObject;)I

    move-result v3

    .line 1618
    .restart local v3    # "attributes":I
    :goto_3
    if-eqz v5, :cond_9

    .line 1621
    instance-of v6, v2, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v6, :cond_6

    .line 1622
    move-object v6, v2

    check-cast v6, Lorg/mozilla/javascript/AccessorSlot;

    .local v6, "fslot":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_4

    .line 1624
    .end local v6    # "fslot":Lorg/mozilla/javascript/AccessorSlot;
    :cond_6
    new-instance v6, Lorg/mozilla/javascript/AccessorSlot;

    invoke-direct {v6, v2}, Lorg/mozilla/javascript/AccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 1625
    .restart local v6    # "fslot":Lorg/mozilla/javascript/AccessorSlot;
    iget-object v7, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v7, v2, v6}, Lorg/mozilla/javascript/SlotMapContainer;->replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 1628
    :goto_4
    const-string v7, "get"

    invoke-static {p3, v7}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 1629
    .local v7, "getter":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v7, v8, :cond_7

    .line 1630
    new-instance v8, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;

    invoke-direct {v8, v7}, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;-><init>(Ljava/lang/Object;)V

    iput-object v8, v6, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    .line 1632
    :cond_7
    const-string v8, "set"

    invoke-static {p3, v8}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 1633
    .local v8, "setter":Ljava/lang/Object;
    sget-object v9, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_8

    .line 1634
    new-instance v9, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;

    invoke-direct {v9, v8}, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;-><init>(Ljava/lang/Object;)V

    iput-object v9, v6, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    .line 1637
    :cond_8
    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v9, v6, Lorg/mozilla/javascript/AccessorSlot;->value:Ljava/lang/Object;

    .line 1638
    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/AccessorSlot;->setAttributes(I)V

    .line 1639
    .end local v6    # "fslot":Lorg/mozilla/javascript/AccessorSlot;
    .end local v7    # "getter":Ljava/lang/Object;
    .end local v8    # "setter":Ljava/lang/Object;
    goto :goto_6

    .line 1640
    :cond_9
    invoke-virtual {v2}, Lorg/mozilla/javascript/Slot;->isValueSlot()Z

    move-result v6

    if-nez v6, :cond_a

    invoke-static {p3}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 1641
    new-instance v6, Lorg/mozilla/javascript/Slot;

    invoke-direct {v6, v2}, Lorg/mozilla/javascript/Slot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 1642
    .local v6, "newSlot":Lorg/mozilla/javascript/Slot;
    iget-object v7, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v7, v2, v6}, Lorg/mozilla/javascript/SlotMapContainer;->replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 1643
    move-object v2, v6

    .line 1645
    .end local v6    # "newSlot":Lorg/mozilla/javascript/Slot;
    :cond_a
    const-string v6, "value"

    invoke-static {p3, v6}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1646
    .local v6, "value":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v6, v7, :cond_b

    .line 1647
    iput-object v6, v2, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    goto :goto_5

    .line 1648
    :cond_b
    if-eqz v4, :cond_c

    .line 1649
    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v7, v2, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 1651
    :cond_c
    :goto_5
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 1653
    .end local v6    # "value":Ljava/lang/Object;
    :goto_6
    return-void
.end method

.method public defineProperty(Ljava/lang/String;Ljava/lang/Class;I)V
    .locals 15
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p3, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 1383
    .local p2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 1384
    .local v0, "length":I
    if-eqz v0, :cond_2

    .line 1385
    add-int/lit8 v1, v0, 0x3

    new-array v1, v1, [C

    .line 1386
    .local v1, "buf":[C
    const/4 v2, 0x0

    const/4 v3, 0x3

    move-object/from16 v10, p1

    invoke-virtual {v10, v2, v0, v1, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 1387
    aget-char v4, v1, v3

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    aput-char v4, v1, v3

    .line 1388
    const/16 v3, 0x67

    aput-char v3, v1, v2

    .line 1389
    const/16 v3, 0x65

    const/4 v4, 0x1

    aput-char v3, v1, v4

    .line 1390
    const/4 v3, 0x2

    const/16 v4, 0x74

    aput-char v4, v1, v3

    .line 1391
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    .line 1392
    .local v3, "getterName":Ljava/lang/String;
    const/16 v4, 0x73

    aput-char v4, v1, v2

    .line 1393
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([C)V

    .line 1395
    .local v2, "setterName":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Lorg/mozilla/javascript/FunctionObject;->getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v11

    .line 1396
    .local v11, "methods":[Ljava/lang/reflect/Method;
    invoke-static {v11, v3}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 1397
    .local v12, "getter":Ljava/lang/reflect/Method;
    invoke-static {v11, v2}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v13

    .line 1398
    .local v13, "setter":Ljava/lang/reflect/Method;
    if-nez v13, :cond_0

    or-int/lit8 v4, p3, 0x1

    move v14, v4

    .end local p3    # "attributes":I
    .local v4, "attributes":I
    goto :goto_0

    .end local v4    # "attributes":I
    .restart local p3    # "attributes":I
    :cond_0
    move/from16 v14, p3

    .line 1399
    .end local p3    # "attributes":I
    .local v14, "attributes":I
    :goto_0
    if-nez v13, :cond_1

    const/4 v4, 0x0

    move-object v8, v4

    goto :goto_1

    :cond_1
    move-object v8, v13

    :goto_1
    const/4 v6, 0x0

    move-object v4, p0

    move-object/from16 v5, p1

    move-object v7, v12

    move v9, v14

    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V

    .line 1400
    return-void

    .line 1384
    .end local v1    # "buf":[C
    .end local v2    # "setterName":Ljava/lang/String;
    .end local v3    # "getterName":Ljava/lang/String;
    .end local v11    # "methods":[Ljava/lang/reflect/Method;
    .end local v12    # "getter":Ljava/lang/reflect/Method;
    .end local v13    # "setter":Ljava/lang/reflect/Method;
    .end local v14    # "attributes":I
    .restart local p3    # "attributes":I
    :cond_2
    move-object/from16 v10, p1

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1
.end method

.method public defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 1299
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 1300
    invoke-virtual {p0, p1, p0, p2}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1301
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Ljava/lang/String;I)V

    .line 1302
    return-void
.end method

.method public defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V
    .locals 8
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "delegateTo"    # Ljava/lang/Object;
    .param p3, "getter"    # Ljava/lang/reflect/Method;
    .param p4, "setter"    # Ljava/lang/reflect/Method;
    .param p5, "attributes"    # I

    .line 1445
    const/4 v0, 0x0

    .line 1446
    .local v0, "getterBox":Lorg/mozilla/javascript/MemberBox;
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_8

    .line 1447
    new-instance v3, Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v3, p3}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    move-object v0, v3

    .line 1450
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1451
    if-eqz p2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 1452
    .local v3, "delegatedForm":Z
    :goto_0
    iput-object p2, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    goto :goto_1

    .line 1454
    .end local v3    # "delegatedForm":Z
    :cond_1
    const/4 v3, 0x1

    .line 1457
    .restart local v3    # "delegatedForm":Z
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    iput-object v4, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    .line 1460
    :goto_1
    const/4 v4, 0x0

    .line 1461
    .local v4, "errorId":Ljava/lang/String;
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 1462
    .local v5, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v6, v5

    if-nez v6, :cond_2

    .line 1463
    if-eqz v3, :cond_6

    .line 1464
    const-string v4, "msg.obj.getter.parms"

    goto :goto_3

    .line 1466
    :cond_2
    array-length v6, v5

    if-ne v6, v1, :cond_5

    .line 1467
    aget-object v6, v5, v2

    .line 1469
    .local v6, "argType":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-eq v6, v7, :cond_3

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableObjectClass:Ljava/lang/Class;

    if-eq v6, v7, :cond_3

    .line 1471
    const-string v4, "msg.bad.getter.parms"

    goto :goto_2

    .line 1472
    :cond_3
    if-nez v3, :cond_4

    .line 1473
    const-string v4, "msg.bad.getter.parms"

    .line 1475
    .end local v6    # "argType":Ljava/lang/Object;
    :cond_4
    :goto_2
    goto :goto_3

    .line 1476
    :cond_5
    const-string v4, "msg.bad.getter.parms"

    .line 1478
    :cond_6
    :goto_3
    if-nez v4, :cond_7

    goto :goto_4

    .line 1479
    :cond_7
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1483
    .end local v3    # "delegatedForm":Z
    .end local v4    # "errorId":Ljava/lang/String;
    .end local v5    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_8
    :goto_4
    const/4 v3, 0x0

    .line 1484
    .local v3, "setterBox":Lorg/mozilla/javascript/MemberBox;
    if-eqz p4, :cond_12

    .line 1485
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_11

    .line 1488
    new-instance v4, Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v4, p4}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    move-object v3, v4

    .line 1491
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v4

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v4

    if-nez v4, :cond_a

    .line 1492
    if-eqz p2, :cond_9

    move v4, v1

    goto :goto_5

    :cond_9
    move v4, v2

    .line 1493
    .local v4, "delegatedForm":Z
    :goto_5
    iput-object p2, v3, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    goto :goto_6

    .line 1495
    .end local v4    # "delegatedForm":Z
    :cond_a
    const/4 v4, 0x1

    .line 1498
    .restart local v4    # "delegatedForm":Z
    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    iput-object v5, v3, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    .line 1501
    :goto_6
    const/4 v5, 0x0

    .line 1502
    .local v5, "errorId":Ljava/lang/String;
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 1503
    .local v6, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v7, v6

    if-ne v7, v1, :cond_b

    .line 1504
    if-eqz v4, :cond_f

    .line 1505
    const-string v5, "msg.setter2.expected"

    goto :goto_8

    .line 1507
    :cond_b
    array-length v1, v6

    const/4 v7, 0x2

    if-ne v1, v7, :cond_e

    .line 1508
    aget-object v1, v6, v2

    .line 1510
    .local v1, "argType":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-eq v1, v7, :cond_c

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableObjectClass:Ljava/lang/Class;

    if-eq v1, v7, :cond_c

    .line 1512
    const-string v5, "msg.setter2.parms"

    goto :goto_7

    .line 1513
    :cond_c
    if-nez v4, :cond_d

    .line 1514
    const-string v5, "msg.setter1.parms"

    .line 1516
    .end local v1    # "argType":Ljava/lang/Object;
    :cond_d
    :goto_7
    goto :goto_8

    .line 1517
    :cond_e
    const-string v5, "msg.setter.parms"

    .line 1519
    :cond_f
    :goto_8
    if-nez v5, :cond_10

    goto :goto_9

    .line 1520
    :cond_10
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1486
    .end local v4    # "delegatedForm":Z
    .end local v5    # "errorId":Ljava/lang/String;
    .end local v6    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_11
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.setter.return"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1524
    :cond_12
    :goto_9
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v2, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    .line 1526
    .local v1, "slot":Lorg/mozilla/javascript/Slot;
    instance-of v2, v1, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v2, :cond_13

    .line 1527
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/AccessorSlot;

    .local v2, "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_a

    .line 1529
    .end local v2    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    :cond_13
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot;

    invoke-direct {v2, v1}, Lorg/mozilla/javascript/AccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 1530
    .restart local v2    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    iget-object v4, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v4, v1, v2}, Lorg/mozilla/javascript/SlotMapContainer;->replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 1533
    :goto_a
    invoke-virtual {v2, p5}, Lorg/mozilla/javascript/AccessorSlot;->setAttributes(I)V

    .line 1534
    if-eqz v0, :cond_14

    .line 1535
    new-instance v4, Lorg/mozilla/javascript/AccessorSlot$MemberBoxGetter;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/AccessorSlot$MemberBoxGetter;-><init>(Lorg/mozilla/javascript/MemberBox;)V

    iput-object v4, v2, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    .line 1537
    :cond_14
    if-eqz v3, :cond_15

    .line 1538
    new-instance v4, Lorg/mozilla/javascript/AccessorSlot$MemberBoxSetter;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/AccessorSlot$MemberBoxSetter;-><init>(Lorg/mozilla/javascript/MemberBox;)V

    iput-object v4, v2, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    .line 1540
    :cond_15
    return-void
.end method

.method public defineProperty(Ljava/lang/String;Ljava/util/function/Supplier;Ljava/util/function/Consumer;I)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p4, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .line 1671
    .local p2, "getter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/Object;>;"
    .local p3, "setter":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Object;>;"
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p4}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 1674
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    instance-of v1, v0, Lorg/mozilla/javascript/LambdaSlot;

    if-eqz v1, :cond_0

    .line 1675
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/LambdaSlot;

    .local v1, "lSlot":Lorg/mozilla/javascript/LambdaSlot;
    goto :goto_0

    .line 1677
    .end local v1    # "lSlot":Lorg/mozilla/javascript/LambdaSlot;
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/LambdaSlot;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/LambdaSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 1678
    .restart local v1    # "lSlot":Lorg/mozilla/javascript/LambdaSlot;
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 1681
    :goto_0
    iput-object p2, v1, Lorg/mozilla/javascript/LambdaSlot;->getter:Ljava/util/function/Supplier;

    .line 1682
    iput-object p3, v1, Lorg/mozilla/javascript/LambdaSlot;->setter:Ljava/util/function/Consumer;

    .line 1683
    invoke-virtual {p0, p1, p4}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Ljava/lang/String;I)V

    .line 1684
    return-void
.end method

.method protected defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "attributes"    # I
    .param p6, "propertyAttributes"    # I

    .line 1345
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 1346
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {v0, p6}, Lorg/mozilla/javascript/LambdaFunction;->setStandardPropertyAttributes(I)V

    .line 1347
    invoke-virtual {p0, p2, v0, p5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1348
    return-void
.end method

.method public defineProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 1312
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 1313
    invoke-virtual {p0, p1, p0, p2}, Lorg/mozilla/javascript/ScriptableObject;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1314
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Lorg/mozilla/javascript/Symbol;I)V

    .line 1315
    return-void
.end method

.method public delete(I)V
    .locals 2
    .param p1, "index"    # I

    .line 359
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 360
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, v0, p1}, Lorg/mozilla/javascript/SlotMapContainer;->remove(Ljava/lang/Object;I)V

    .line 361
    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 346
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 347
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/javascript/SlotMapContainer;->remove(Ljava/lang/Object;I)V

    .line 348
    return-void
.end method

.method public delete(Lorg/mozilla/javascript/Symbol;)V
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 366
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 367
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/javascript/SlotMapContainer;->remove(Ljava/lang/Object;I)V

    .line 368
    return-void
.end method

.method protected equivalentValues(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;

    .line 855
    if-ne p0, p1, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    :goto_0
    return-object v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 253
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    if-eqz v0, :cond_1

    .line 254
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 255
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0, p1}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayElement(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 257
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v0

    .line 260
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 261
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_2

    .line 262
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 264
    :cond_2
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 2697
    const/4 v0, 0x0

    .line 2698
    .local v0, "value":Ljava/lang/Object;
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 2699
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1, p0}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 2700
    :cond_0
    instance-of v1, p1, Lorg/mozilla/javascript/Symbol;

    if-eqz v1, :cond_1

    .line 2701
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/Symbol;

    invoke-virtual {p0, v1, p0}, Lorg/mozilla/javascript/ScriptableObject;->get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 2702
    :cond_1
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 2703
    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1, p0}, Lorg/mozilla/javascript/ScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 2705
    :cond_2
    :goto_0
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_5

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_3

    goto :goto_1

    .line 2707
    :cond_3
    instance-of v1, v0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v1, :cond_4

    .line 2708
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v1}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2710
    :cond_4
    return-object v0

    .line 2706
    :cond_5
    :goto_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 237
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 238
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    .line 239
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 241
    :cond_0
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 270
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 271
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    .line 272
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 274
    :cond_0
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getAllIds()[Ljava/lang/Object;
    .locals 2

    .line 749
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getAssociatedValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 2416
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->associatedValues:Ljava/util/Map;

    .line 2417
    .local v0, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 2418
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getAttributes(I)I
    .locals 1
    .param p1, "index"    # I

    .line 484
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributeSlot(Ljava/lang/String;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    return v0
.end method

.method public final getAttributes(ILorg/mozilla/javascript/Scriptable;)I
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 430
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(I)I

    move-result v0

    return v0
.end method

.method public getAttributes(Ljava/lang/String;)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 468
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->getAttributeSlot(Ljava/lang/String;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    return v0
.end method

.method public final getAttributes(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 421
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getAttributes(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "sym"    # Lorg/mozilla/javascript/Symbol;

    .line 488
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributeSlot(Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    return v0
.end method

.method public abstract getClassName()Ljava/lang/String;
.end method

.method public getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 766
    .local p1, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getDefaultValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getExternalArrayData()Lorg/mozilla/javascript/ExternalArrayData;
    .locals 1

    .line 687
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    return-object v0
.end method

.method public getExternalArrayLength()Ljava/lang/Object;
    .locals 1

    .line 695
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "isSetter"    # Z

    .line 601
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 602
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 603
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 604
    :cond_2
    if-eqz p4, :cond_3

    .line 606
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/javascript/Slot;->getSetterFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;

    move-result-object v1

    goto :goto_1

    .line 607
    :cond_3
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/javascript/Slot;->getGetterFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;

    move-result-object v1

    :goto_1
    nop

    .line 608
    .local v1, "getterOrSetter":Lorg/mozilla/javascript/Function;
    if-nez v1, :cond_4

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_2

    :cond_4
    move-object v2, v1

    :goto_2
    return-object v2
.end method

.method public getGetterOrSetter(Ljava/lang/String;IZ)Ljava/lang/Object;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "isSetter"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 626
    invoke-virtual {p0, p1, p2, p0, p3}, Lorg/mozilla/javascript/ScriptableObject;->getGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getIds()[Ljava/lang/Object;
    .locals 1

    .line 735
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getIds(ZZ)[Ljava/lang/Object;
    .locals 10
    .param p1, "getNonEnumerable"    # Z
    .param p2, "getSymbols"    # Z

    .line 2587
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    .line 2589
    .local v0, "externalLen":I
    :goto_0
    if-nez v0, :cond_1

    .line 2590
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .local v2, "a":[Ljava/lang/Object;
    goto :goto_2

    .line 2592
    .end local v2    # "a":[Ljava/lang/Object;
    :cond_1
    new-array v2, v0, [Ljava/lang/Object;

    .line 2593
    .restart local v2    # "a":[Ljava/lang/Object;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v0, :cond_2

    .line 2594
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 2593
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2597
    .end local v3    # "i":I
    :cond_2
    :goto_2
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3}, Lorg/mozilla/javascript/SlotMapContainer;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2598
    return-object v2

    .line 2601
    :cond_3
    move v3, v0

    .line 2602
    .local v3, "c":I
    iget-object v4, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v4}, Lorg/mozilla/javascript/SlotMapContainer;->readLock()J

    move-result-wide v4

    .line 2604
    .local v4, "stamp":J
    :try_start_0
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6}, Lorg/mozilla/javascript/SlotMapContainer;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/Slot;

    .line 2605
    .local v7, "slot":Lorg/mozilla/javascript/Slot;
    if-nez p1, :cond_4

    invoke-virtual {v7}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v8

    and-int/lit8 v8, v8, 0x2

    if-nez v8, :cond_8

    :cond_4
    if-nez p2, :cond_5

    iget-object v8, v7, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    instance-of v8, v8, Lorg/mozilla/javascript/Symbol;

    if-nez v8, :cond_8

    .line 2607
    :cond_5
    if-ne v3, v0, :cond_6

    .line 2609
    move-object v8, v2

    .line 2610
    .local v8, "oldA":[Ljava/lang/Object;
    iget-object v9, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v9}, Lorg/mozilla/javascript/SlotMapContainer;->dirtySize()I

    move-result v9

    add-int/2addr v9, v0

    new-array v9, v9, [Ljava/lang/Object;

    move-object v2, v9

    .line 2611
    if-eqz v8, :cond_6

    .line 2612
    invoke-static {v8, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2615
    .end local v8    # "oldA":[Ljava/lang/Object;
    :cond_6
    add-int/lit8 v8, v3, 0x1

    .end local v3    # "c":I
    .local v8, "c":I
    :try_start_1
    iget-object v9, v7, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    if-eqz v9, :cond_7

    iget-object v9, v7, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    goto :goto_4

    :cond_7
    iget v9, v7, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_4
    aput-object v9, v2, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v3, v8

    .line 2617
    .end local v7    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v8    # "c":I
    .restart local v3    # "c":I
    :cond_8
    goto :goto_3

    .line 2619
    .end local v3    # "c":I
    .restart local v8    # "c":I
    :catchall_0
    move-exception v1

    move v3, v8

    goto :goto_6

    .end local v8    # "c":I
    .restart local v3    # "c":I
    :cond_9
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6, v4, v5}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2620
    nop

    .line 2623
    array-length v6, v2

    add-int/2addr v6, v0

    if-ne v3, v6, :cond_a

    .line 2624
    move-object v1, v2

    .local v1, "result":[Ljava/lang/Object;
    goto :goto_5

    .line 2626
    .end local v1    # "result":[Ljava/lang/Object;
    :cond_a
    new-array v6, v3, [Ljava/lang/Object;

    .line 2627
    .local v6, "result":[Ljava/lang/Object;
    invoke-static {v2, v1, v6, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v6

    .line 2630
    .end local v6    # "result":[Ljava/lang/Object;
    .restart local v1    # "result":[Ljava/lang/Object;
    :goto_5
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v6

    .line 2631
    .local v6, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v6, :cond_b

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 2633
    sget-object v7, Lorg/mozilla/javascript/ScriptableObject;->KEY_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v1, v7}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 2636
    :cond_b
    return-object v1

    .line 2619
    .end local v1    # "result":[Ljava/lang/Object;
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_1
    move-exception v1

    :goto_6
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6, v4, v5}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2620
    throw v1
.end method

.method protected getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 2669
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->querySlot(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2670
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 2671
    :cond_0
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/javascript/Slot;->getPropertyDescriptor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    return-object v1
.end method

.method public getParentScope()Lorg/mozilla/javascript/Scriptable;
    .locals 1

    .line 713
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->parentScopeObject:Lorg/mozilla/javascript/Scriptable;

    return-object v0
.end method

.method public getPrototype()Lorg/mozilla/javascript/Scriptable;
    .locals 1

    .line 701
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->prototypeObject:Lorg/mozilla/javascript/Scriptable;

    return-object v0
.end method

.method public getTypeOf()Ljava/lang/String;
    .locals 1

    .line 181
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->avoidObjectDetection()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "undefined"

    goto :goto_0

    :cond_0
    const-string v0, "object"

    :goto_0
    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 4
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 214
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 215
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 217
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, p1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method public has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 202
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 223
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public hasInstance(Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "instance"    # Lorg/mozilla/javascript/Scriptable;

    .line 827
    invoke-static {p1, p0}, Lorg/mozilla/javascript/ScriptRuntime;->jsDelegatesTo(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method public isConst(Ljava/lang/String;)Z
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .line 408
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 409
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    .line 410
    return v1

    .line 412
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v2

    const/4 v3, 0x5

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public isEmpty()Z
    .locals 1

    .line 2693
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isExtensible()Z
    .locals 1

    .line 1964
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    return v0
.end method

.method protected isGenericDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p1, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1837
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected isGetterOrSetter(Ljava/lang/String;IZ)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "setter"    # Z

    .line 638
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 639
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->isSetterSlot()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isSealed()Z
    .locals 1

    .line 2010
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    return v0
.end method

.method public preventExtensions()V
    .locals 1

    .line 1968
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    .line 1969
    return-void
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 5
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 306
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 307
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 308
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0, p1, p3}, Lorg/mozilla/javascript/ExternalArrayData;->setArrayElement(ILjava/lang/Object;)V

    .line 319
    return-void

    .line 310
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/JavaScriptException;

    .line 312
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v2

    sget-object v3, Lorg/mozilla/javascript/TopLevel$NativeErrors;->RangeError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    const-string v4, "External array index out of bounds "

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 311
    invoke-static {v2, p0, v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->newNativeError(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$NativeErrors;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw v0

    .line 322
    :cond_1
    invoke-direct {p0, v1, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 324
    :cond_2
    if-eq p2, p0, :cond_3

    .line 325
    invoke-interface {p2, p1, p2, p3}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 326
    return-void

    .line 324
    :cond_3
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 291
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 293
    :cond_0
    if-eq p2, p0, :cond_1

    .line 294
    invoke-interface {p2, p1, p2, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 295
    return-void

    .line 293
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 331
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 333
    :cond_0
    if-eq p2, p0, :cond_1

    .line 334
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 335
    return-void

    .line 333
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 384
    const/4 v2, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putConstImpl(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 386
    :cond_0
    if-eq p2, p0, :cond_2

    .line 387
    instance-of v0, p2, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v0, :cond_1

    .line 388
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ConstProperties;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/javascript/ConstProperties;->putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 389
    :cond_1
    invoke-interface {p2, p1, p2, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 390
    :goto_0
    return-void

    .line 386
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z
    .locals 5
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "value"    # Ljava/lang/Object;
    .param p5, "isThrow"    # Z

    .line 2488
    const-string v0, "msg.not.extensible"

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p0, p3, :cond_4

    .line 2489
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v3

    .line 2490
    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    iget-boolean v4, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    if-nez v4, :cond_3

    if-eqz v3, :cond_0

    instance-of v4, v3, Lorg/mozilla/javascript/AccessorSlot;

    if-nez v4, :cond_3

    .line 2493
    invoke-virtual {v3}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v4

    and-int/2addr v1, v4

    if-eqz v1, :cond_1

    :cond_0
    if-nez p5, :cond_2

    :cond_1
    goto :goto_0

    .line 2495
    :cond_2
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 2497
    :cond_3
    :goto_0
    if-nez v3, :cond_a

    .line 2498
    return v2

    .line 2500
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_4
    iget-boolean v3, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    if-nez v3, :cond_8

    .line 2501
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v3

    .line 2502
    .restart local v3    # "slot":Lorg/mozilla/javascript/Slot;
    if-eqz v3, :cond_5

    instance-of v4, v3, Lorg/mozilla/javascript/AccessorSlot;

    if-nez v4, :cond_6

    .line 2504
    invoke-virtual {v3}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v4

    and-int/2addr v4, v1

    if-eqz v4, :cond_6

    :cond_5
    if-nez p5, :cond_7

    .line 2508
    :cond_6
    if-nez v3, :cond_a

    .line 2509
    return v1

    .line 2506
    :cond_7
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 2512
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_8
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    if-eqz v0, :cond_9

    .line 2513
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 2515
    :cond_9
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v3

    .line 2517
    .restart local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_a
    invoke-virtual {v3, p4, p0, p3, p5}, Lorg/mozilla/javascript/Slot;->setValue(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Z)Z

    move-result v0

    return v0
.end method

.method protected querySlot(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Slot;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 2675
    instance-of v0, p2, Lorg/mozilla/javascript/Symbol;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2676
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    return-object v0

    .line 2678
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v0

    .line 2679
    .local v0, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v2, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 2680
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v2, 0x0

    iget v3, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    return-object v1

    .line 2682
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    iget-object v3, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    return-object v1
.end method

.method protected sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 8
    .param p1, "newValue"    # Ljava/lang/Object;
    .param p2, "currentValue"    # Ljava/lang/Object;

    .line 1761
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 1762
    return v1

    .line 1764
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-ne p2, v0, :cond_1

    .line 1765
    sget-object p2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1769
    :cond_1
    instance-of v0, p2, Ljava/lang/Number;

    if-eqz v0, :cond_3

    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_3

    .line 1770
    move-object v0, p2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 1771
    .local v2, "d1":D
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    .line 1772
    .local v4, "d2":D
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1773
    return v1

    .line 1775
    :cond_2
    const-wide/16 v0, 0x0

    cmpl-double v0, v2, v0

    if-nez v0, :cond_3

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v6

    cmp-long v0, v0, v6

    if-eqz v0, :cond_3

    .line 1776
    const/4 v0, 0x0

    return v0

    .line 1779
    .end local v2    # "d1":D
    .end local v4    # "d2":D
    :cond_3
    invoke-static {p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public sealObject()V
    .locals 7

    .line 1981
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    if-nez v0, :cond_2

    .line 1982
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->readLock()J

    move-result-wide v0

    .line 1984
    .local v0, "stamp":J
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2}, Lorg/mozilla/javascript/SlotMapContainer;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/Slot;

    .line 1985
    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 1986
    .local v4, "value":Ljava/lang/Object;
    instance-of v5, v4, Lorg/mozilla/javascript/LazilyLoadedCtor;

    if-eqz v5, :cond_0

    .line 1987
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/LazilyLoadedCtor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1989
    .local v5, "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :try_start_1
    invoke-virtual {v5}, Lorg/mozilla/javascript/LazilyLoadedCtor;->init()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1991
    :try_start_2
    invoke-virtual {v5}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v3, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 1992
    goto :goto_1

    .line 1991
    :catchall_0
    move-exception v2

    invoke-virtual {v5}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v3, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 1992
    nop

    .end local v0    # "stamp":J
    throw v2

    .line 1994
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v4    # "value":Ljava/lang/Object;
    .end local v5    # "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    .restart local v0    # "stamp":J
    :cond_0
    :goto_1
    goto :goto_0

    .line 1995
    :cond_1
    const/4 v2, 0x1

    iput-boolean v2, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1997
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 1998
    goto :goto_2

    .line 1997
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 1998
    throw v2

    .line 2000
    .end local v0    # "stamp":J
    :cond_2
    :goto_2
    return-void
.end method

.method public setAttributes(II)V
    .locals 3
    .param p1, "index"    # I
    .param p2, "attributes"    # I

    .line 528
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 529
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, p1, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 530
    .local v0, "attrSlot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 531
    return-void
.end method

.method public setAttributes(ILorg/mozilla/javascript/Scriptable;I)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "attributes"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 448
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(II)V

    .line 449
    return-void
.end method

.method public setAttributes(Ljava/lang/String;I)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "attributes"    # I

    .line 510
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 511
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v0, v0}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 512
    .local v0, "attrSlot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 513
    return-void
.end method

.method public final setAttributes(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;I)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "attributes"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 439
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Ljava/lang/String;I)V

    .line 440
    return-void
.end method

.method public setAttributes(Lorg/mozilla/javascript/Symbol;I)V
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "attributes"    # I

    .line 535
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 536
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v0, v0}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 537
    .local v0, "attrSlot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 538
    return-void
.end method

.method protected setCommonDescriptorProperties(IZ)V
    .locals 4
    .param p1, "attributes"    # I
    .param p2, "defineWritable"    # Z

    .line 140
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 141
    and-int/lit8 v2, p1, 0x1

    if-nez v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "writable"

    invoke-virtual {p0, v3, v2, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 143
    :cond_1
    and-int/lit8 v2, p1, 0x2

    if-nez v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "enumerable"

    invoke-virtual {p0, v3, v2, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 144
    and-int/lit8 v2, p1, 0x4

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v2, "configurable"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 145
    return-void
.end method

.method public setExternalArrayData(Lorg/mozilla/javascript/ExternalArrayData;)V
    .locals 7
    .param p1, "array"    # Lorg/mozilla/javascript/ExternalArrayData;

    .line 670
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    .line 672
    if-nez p1, :cond_0

    .line 673
    const-string v0, "length"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->delete(Ljava/lang/String;)V

    goto :goto_0

    .line 676
    :cond_0
    sget-object v4, Lorg/mozilla/javascript/ScriptableObject;->GET_ARRAY_LENGTH:Ljava/lang/reflect/Method;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const-string v2, "length"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V

    .line 678
    :goto_0
    return-void
.end method

.method public setGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Callable;Z)V
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "getterOrSetter"    # Lorg/mozilla/javascript/Callable;
    .param p4, "isSetter"    # Z

    .line 543
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 544
    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 547
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 548
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 549
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    instance-of v1, v0, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v1, :cond_2

    .line 550
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/AccessorSlot;

    .local v1, "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_1

    .line 552
    .end local v1    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/AccessorSlot;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/AccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 553
    .restart local v1    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 555
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    goto :goto_2

    .line 556
    .end local v1    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    :cond_3
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 557
    .restart local v0    # "slot":Lorg/mozilla/javascript/Slot;
    instance-of v1, v0, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v1, :cond_8

    .line 558
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/AccessorSlot;

    .line 564
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    .restart local v1    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    :goto_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/AccessorSlot;->getAttributes()I

    move-result v0

    .line 565
    .local v0, "attributes":I
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_7

    .line 570
    const/4 v2, 0x0

    if-eqz p4, :cond_5

    .line 571
    instance-of v3, p3, Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_4

    .line 572
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;

    invoke-direct {v2, p3}, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    goto :goto_3

    .line 574
    :cond_4
    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    goto :goto_3

    .line 577
    :cond_5
    instance-of v3, p3, Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_6

    .line 578
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;

    invoke-direct {v2, p3}, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    goto :goto_3

    .line 580
    :cond_6
    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    .line 584
    :goto_3
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->value:Ljava/lang/Object;

    .line 585
    return-void

    .line 566
    :cond_7
    const-string v2, "msg.modify.readonly"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 560
    .end local v1    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    :cond_8
    return-void
.end method

.method public setParentScope(Lorg/mozilla/javascript/Scriptable;)V
    .locals 0
    .param p1, "m"    # Lorg/mozilla/javascript/Scriptable;

    .line 719
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->parentScopeObject:Lorg/mozilla/javascript/Scriptable;

    .line 720
    return-void
.end method

.method public setPrototype(Lorg/mozilla/javascript/Scriptable;)V
    .locals 0
    .param p1, "m"    # Lorg/mozilla/javascript/Scriptable;

    .line 707
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->prototypeObject:Lorg/mozilla/javascript/Scriptable;

    .line 708
    return-void
.end method

.method public size()I
    .locals 1

    .line 2689
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->size()I

    move-result v0

    return v0
.end method
